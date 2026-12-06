import '../domain/models/comment.dart';
import '../domain/models/feed_post.dart';
import '../domain/models/message.dart';
import '../domain/models/user_model.dart';

class UserNameFormatter {
  static String formatUserDisplayName(
    UserModel? user, {
    String? fallback = 'Reader',
  }) {
    if (user == null) return fallback ?? 'Reader';
    final penName = user.penName?.trim();
    if (penName != null && penName.isNotEmpty) return penName;

    final displayName = user.displayName?.trim();
    if (displayName != null && displayName.isNotEmpty) return displayName;

    final username = user.username.trim();
    if (username.isNotEmpty) return username;

    return fallback ?? 'Reader';
  }

  static String formatAuthorName({
    UserModel? user,
    String? penName,
    String? displayName,
    String? username,
    String? fallback,
  }) {
    if (user != null) {
      return formatUserDisplayName(user, fallback: fallback ?? 'Author');
    }

    final pName = penName?.trim();
    if (pName != null && pName.isNotEmpty) return pName;

    final dName = displayName?.trim();
    if (dName != null && dName.isNotEmpty) return dName;

    final uName = username?.trim();
    if (uName != null && uName.isNotEmpty) return uName;

    return fallback?.trim().isNotEmpty == true ? fallback!.trim() : 'Author';
  }

  /// The real name (display name, else username) when a pen name is shown
  /// instead of it. Empty when there is no separate name to show.
  static String secondaryName(UserModel user) {
    final displayName = user.displayName?.trim() ?? '';
    final real = displayName.isNotEmpty ? displayName : user.username.trim();
    return real == formatUserDisplayName(user, fallback: '') ? '' : real;
  }
}

/// The one name to show for a person: pen name > display name > username.
/// Same order as `getPublicName` on the web and `userDisplayName` in functions.
extension UserPublicName on UserModel {
  String get publicName => UserNameFormatter.formatUserDisplayName(this);
}

extension FeedPostPublicName on FeedPost {
  String get publicName => UserNameFormatter.formatAuthorName(
    penName: penName,
    displayName: displayName,
    username: username,
    fallback: 'Reader',
  );
}

extension CommentPublicName on Comment {
  String get publicName => UserNameFormatter.formatAuthorName(
    penName: penName,
    displayName: displayName,
    username: username,
    fallback: 'Reader',
  );
}

extension CommentReplyPublicName on CommentReply {
  String get publicName => UserNameFormatter.formatAuthorName(
    penName: penName,
    displayName: displayName,
    username: username,
    fallback: 'Reader',
  );
}

extension ParticipantPublicName on ParticipantDetail {
  String get publicName => UserNameFormatter.formatAuthorName(
    penName: penName,
    displayName: displayName,
    username: username,
    fallback: 'Reader',
  );
}
