import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../../domain/models/user_model.dart';
import '../../domain/repositories/profile_repository.dart';
import '../utils/firestore_utils.dart';
import '../utils/profile_search_utils.dart';
import '../services/user_private_account_service.dart';
import '../../utils/user_name_formatter.dart';

class FirebaseProfileRepository implements ProfileRepository {
  FirebaseProfileRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  UserModel _stripPrivateFields(UserModel user) {
    return user.copyWith(
      email: '',
      bio: null,
      penName: null,
      instagramHandle: null,
      readingHistory: [],
      savedBooks: [],
      bookmarks: [],
      pinnedWorks: [],
    );
  }

  Future<bool> _isFollowing(String followerId, String followingId) async {
    final deterministic = await _firestore
        .collection('follows')
        .doc('${followerId}_$followingId')
        .get();
    if (deterministic.exists) return true;

    final snapshot = await _firestore
        .collection('follows')
        .where('followerId', isEqualTo: followerId)
        .where('followingId', isEqualTo: followingId)
        .limit(1)
        .get();
    return snapshot.docs.isNotEmpty;
  }

  @override
  Future<void> deactivateProfile(String userId) async {
    await _firestore.collection('users').doc(userId).update({
      'isDeactivated': true,
    });
  }

  @override
  Future<UserModel?> getPublicProfile(
    String userId, {
    String? viewerUserId,
  }) async {
    final snapshot = await _firestore.collection('users').doc(userId).get();
    if (!snapshot.exists || snapshot.data() == null) return null;

    final isSelf = viewerUserId != null && viewerUserId == userId;
    var raw = snapshot.data()!;
    if (isSelf) {
      final privateData = await UserPrivateAccountService(
        firestore: _firestore,
      ).getPrivateAccount(userId);
      raw = UserPrivateAccountService.mergeUserWithPrivate(raw, privateData);
    }

    final normalized = normalizeUserMapForModel(raw, snapshot.id);
    final user = UserModel.fromJson(normalized);

    if (user.isDeactivated == true && !isSelf) {
      return null;
    }

    if (isSelf) {
      return user;
    }

    final level = (user.privacyLevel ?? 'public').toLowerCase();
    if (level == 'private') {
      return _stripPrivateFields(user);
    }

    final followersOnly =
        level == 'followers' ||
        level == 'followersonly' ||
        level == 'followers_only';
    if (followersOnly) {
      if (viewerUserId == null) {
        return _stripPrivateFields(user);
      }
      final follows = await _isFollowing(viewerUserId, userId);
      if (!follows) {
        return _stripPrivateFields(user);
      }
    }

    return user;
  }

  @override
  Future<List<UserModel>> searchProfiles(String query, {int limit = 10}) async {
    final term = query.trim();
    if (term.isEmpty) return [];

    final lowerTerm = normalizeProfileSearchText(term);
    final searches = <Query<Map<String, dynamic>>>[
      _firestore
          .collection('users')
          .where('searchTerms', arrayContains: lowerTerm)
          .limit(limit * 2),
    ];
    for (final variant in profileSearchPrefixVariants(term)) {
      for (final field in ['username', 'displayName', 'penName', 'email']) {
        searches.add(
          _firestore
              .collection('users')
              .where(field, isGreaterThanOrEqualTo: variant)
              .where(field, isLessThanOrEqualTo: '$variant\uf8ff')
              .limit(limit),
        );
      }
    }

    final byId = <String, UserModel>{};
    for (final search in searches) {
      try {
        final snapshot = await search.get();
        for (final doc in snapshot.docs) {
          final user = _userFromDoc(doc);
          if (user != null && _isSearchableUser(user)) {
            byId[user.id] = _searchResultUser(user);
          }
        }
      } catch (e) {
        debugPrint(
          '[FirebaseProfileRepository] Profile prefix search failed: $e',
        );
      }
    }

    final results = byId.values.toList()
      ..sort((a, b) {
        final aName = (a.publicName).toLowerCase();
        final bName = (b.publicName).toLowerCase();
        final q = term.toLowerCase();
        final aStarts = aName.startsWith(q);
        final bStarts = bName.startsWith(q);
        if (aStarts != bStarts) return aStarts ? -1 : 1;
        return aName.compareTo(bName);
      });
    return results.take(limit).toList();
  }

  UserModel _searchResultUser(UserModel user) {
    return user.copyWith(
      email: '',
      bio: null,
      instagramHandle: null,
      readingHistory: const [],
      savedBooks: const [],
      bookmarks: const [],
      pinnedWorks: const [],
      readingProgress: null,
      fcmTokens: null,
      notificationSettings: null,
    );
  }

  UserModel? _userFromDoc(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    try {
      final normalized = normalizeUserMapForModel(doc.data(), doc.id);
      return UserModel.fromJson(normalized);
    } catch (e) {
      debugPrint(
        '[FirebaseProfileRepository] Error parsing user ${doc.id}: $e',
      );
      return null;
    }
  }

  bool _isSearchableUser(UserModel user) {
    if (user.isDeactivated == true) return false;
    return (user.privacyLevel ?? 'public').toLowerCase() != 'private';
  }

  @override
  Future<List<UserModel>> getPublicProfilesByIds(
    List<String> userIds, {
    String? viewerUserId,
  }) async {
    final normalizedIds = userIds
        .map((id) => id.trim())
        .where((id) => id.isNotEmpty)
        .toList();
    if (normalizedIds.isEmpty) return [];

    final results = <String, UserModel>{};
    for (var i = 0; i < normalizedIds.length; i += 10) {
      final chunk = normalizedIds.sublist(
        i,
        i + 10 > normalizedIds.length ? normalizedIds.length : i + 10,
      );
      final snapshot = await _firestore
          .collection('users')
          .where(FieldPath.documentId, whereIn: chunk)
          .get();
      for (final doc in snapshot.docs) {
        final normalized = normalizeUserMapForModel(doc.data(), doc.id);
        final user = UserModel.fromJson(normalized);
        final isSelf = viewerUserId != null && viewerUserId == user.id;
        if (user.isDeactivated == true && !isSelf) {
          continue;
        }

        final level = (user.privacyLevel ?? 'public').toLowerCase();
        if (isSelf || level == 'public') {
          results[user.id] = user;
          continue;
        }
        if (level == 'private') {
          results[user.id] = _stripPrivateFields(user);
          continue;
        }

        final followersOnly =
            level == 'followers' ||
            level == 'followersonly' ||
            level == 'followers_only';
        if (!followersOnly || viewerUserId == null) {
          results[user.id] = _stripPrivateFields(user);
          continue;
        }
        final follows = await _isFollowing(viewerUserId, user.id);
        results[user.id] = follows ? user : _stripPrivateFields(user);
      }
    }

    return normalizedIds
        .map((id) => results[id])
        .whereType<UserModel>()
        .toList();
  }

  @override
  Future<void> reactivateProfile(String userId) async {
    await _firestore.collection('users').doc(userId).update({
      'isDeactivated': false,
    });
  }

  @override
  Future<void> updatePrivacyLevel(String userId, String privacyLevel) async {
    await _firestore.collection('users').doc(userId).update({
      'privacyLevel': privacyLevel,
    });
  }

  @override
  Future<void> updateNotificationSettings(
    String userId,
    NotificationSettings settings,
  ) async {
    await UserPrivateAccountService(firestore: _firestore).updatePrivateAccount(
      userId,
      {
        'notificationSettings': _notificationSettingsToFirestore(settings),
      },
    );
  }

  @override
  Future<void> updateCoverPhoto(String userId, String? coverPhotoURL) async {
    await _firestore.collection('users').doc(userId).update({
      'coverPhotoURL': coverPhotoURL,
    });
  }

  @override
  Future<void> updateProfileDetails({
    required String userId,
    String? bio,
    String? penName,
    String? displayName,
    String? instagramHandle,
  }) async {
    final current = await _firestore.collection('users').doc(userId).get();
    final currentData = current.data() ?? const <String, dynamic>{};
    final updates = <String, dynamic>{};
    final currentBio = _normalizedOptional(currentData['bio']);
    final currentPenName = _normalizedOptional(currentData['penName']);
    final currentDisplayName = _normalizedOptional(currentData['displayName']);
    final currentInstagramHandle = _normalizedOptional(
      currentData['instagramHandle'],
    );
    final nextBio = _normalizedOptional(bio);
    final nextPenName = _normalizedOptional(penName);
    final nextDisplayName = _normalizedOptional(displayName);
    final nextInstagramHandle = _normalizedOptional(instagramHandle);

    if (currentBio != nextBio) {
      updates['bio'] = _emptyStringDeletes(bio);
    }
    if (currentPenName != nextPenName) {
      updates['penName'] = _emptyStringDeletes(penName);
    }
    if (currentDisplayName != nextDisplayName) {
      updates['displayName'] = _emptyStringDeletes(displayName);
    }
    if (currentInstagramHandle != nextInstagramHandle) {
      updates['instagramHandle'] = _emptyStringDeletes(instagramHandle);
    }
    if (currentPenName != nextPenName ||
        currentDisplayName != nextDisplayName) {
      updates['searchTerms'] = buildProfileSearchTerms(
        username: currentData['username']?.toString() ?? '',
        email: '',
        displayName: nextDisplayName,
        penName: nextPenName,
      );
    }
    if (updates.isNotEmpty) {
      await _firestore.collection('users').doc(userId).update(updates);
    }
  }

  String? _normalizedOptional(Object? value) {
    final trimmed = value?.toString().trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  Object _emptyStringDeletes(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return FieldValue.delete();
    return trimmed;
  }

  Map<String, dynamic> _notificationSettingsToFirestore(
    NotificationSettings settings,
  ) {
    Map<String, bool> preference(NotificationPreference value) => {
      'app': value.app,
      'browser': value.browser,
    };

    return {
      'messages': preference(settings.messages),
      'groupMessages': preference(settings.groupMessages),
      'comments': preference(settings.comments),
      'replies': preference(settings.replies),
      'followers': preference(settings.followers),
      'testimonials': preference(settings.testimonials),
      'likes': preference(settings.likes),
      'followedAuthorPosts': preference(settings.followedAuthorPosts),
      'newCreations': preference(settings.newCreations),
      'dailyTopics': preference(settings.dailyTopics),
      'recommendedContent': preference(settings.recommendedContent),
      'browserNotifications': settings.browserNotifications,
    };
  }
}
