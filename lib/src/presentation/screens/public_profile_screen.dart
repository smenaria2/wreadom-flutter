import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librebook_flutter/src/localization/generated/app_localizations.dart';
import '../../domain/models/user_model.dart';
import '../widgets/follow_button.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../providers/auth_providers.dart';
import '../providers/book_providers.dart';
import '../providers/collection_providers.dart';
import '../providers/feed_providers.dart';
import '../providers/follow_providers.dart';
import '../providers/message_providers.dart';
import '../providers/profile_providers.dart';
import '../routing/app_router.dart';
import '../routing/app_routes.dart';
import '../components/book_card.dart';
import '../components/feed_post_card.dart';
import '../components/profile/profile_share_card.dart';
import '../components/collections/horizontal_collections_list.dart';
import '../components/profile/premium_ranks_widget.dart';
import '../components/support/support_section.dart';
import 'follow_list_screen.dart';
import '../../utils/app_link_helper.dart';
import '../../utils/image_proxy_utils.dart';
import '../widgets/app_background.dart';
import '../widgets/glass_surface.dart';
import '../widgets/resilient_profile_avatar.dart';
import '../widgets/see_more_content_button.dart';
import '../widgets/instagram_profile_link.dart';
import '../../utils/user_name_formatter.dart';

class PublicProfileScreen extends ConsumerWidget {
  const PublicProfileScreen({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(publicProfileProvider(userId));
    final followingAsync = ref.watch(isFollowingProvider(userId));
    final selfId = ref.watch(currentUserProvider).value?.id;
    final isSelf = selfId == userId;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          const Positioned.fill(child: AppBackground()),
          profileAsync.when(
            data: (user) {
              if (user == null) {
                return Center(child: Text(l10n.userNotFound));
              }
              final theme = Theme.of(context);
              final worksCount = ref
                  .watch(userBooksProvider(user.id))
                  .maybeWhen(
                    data: (books) => books.length,
                    orElse: () => user.pinnedWorks?.length ?? 0,
                  );
              final followersCount = ref
                  .watch(userFollowersListProvider(user.id))
                  .maybeWhen(
                    data: (followers) => followers.length,
                    orElse: () => user.followersCount ?? 0,
                  );
              final followingCount = ref
                  .watch(userFollowingListProvider(user.id))
                  .maybeWhen(
                    data: (following) => following.length,
                    orElse: () => user.followingCount ?? 0,
                  );
              final level = (user.privacyLevel ?? 'public').toLowerCase();
              final followersOnly =
                  level == 'followers' ||
                  level == 'followersonly' ||
                  level == 'followers_only';

              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    expandedHeight: 244,
                    pinned: true,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    scrolledUnderElevation: 0,
                    foregroundColor: theme.colorScheme.onSurface,
                    iconTheme: IconThemeData(
                      color: theme.colorScheme.onSurface,
                    ),
                    actions: [
                      IconButton(
                        tooltip: l10n.shareProfile,
                        icon: const Icon(Icons.share_outlined),
                        onPressed: () =>
                            _shareProfile(context, user, worksCount),
                      ),
                      if (!isSelf) ...[
                        FollowButton(targetUserId: userId, compact: true),
                        followingAsync.when(
                          data: (isFollowing) {
                            if (isFollowing) {
                              return _PublicProfileMessageAction(user: user);
                            }
                            return const SizedBox.shrink();
                          },
                          loading: () => const SizedBox.shrink(),
                          error: (_, _) => const SizedBox.shrink(),
                        ),
                      ],
                    ],
                    flexibleSpace: Stack(
                      fit: StackFit.expand,
                      children: [
                        const GlassSurface(
                          strong: true,
                          borderRadius: BorderRadius.zero,
                          child: SizedBox.expand(),
                        ),
                        FlexibleSpaceBar(
                          centerTitle: false,
                          titlePadding: const EdgeInsetsDirectional.only(
                            start: 56,
                            bottom: 16,
                          ),
                          title: _ProfileAppBarTitle(
                            displayName: _safePublicProfileDisplayName(user),
                            rightPaddingMax: isSelf
                                ? 56.0
                                : ((followingAsync.value ?? false)
                                      ? 152.0
                                      : 104.0),
                          ),
                          background: _PublicProfileHeader(user: user),
                        ),
                      ],
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if ((user.bio ?? '').isNotEmpty) ...[
                            const SizedBox(height: 12),
                            _ExpandableBio(
                              text: user.bio!,
                              instagramHandle: user.instagramHandle,
                            ),
                          ] else if ((user.instagramHandle ?? '').isNotEmpty) ...[
                            const SizedBox(height: 8),
                            InstagramProfileLink(handle: user.instagramHandle!),
                          ],
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: _StatChip(
                                  label: l10n.followers,
                                  value: '$followersCount',
                                  onTap: () => Navigator.of(context).pushNamed(
                                    AppRoutes.followList,
                                    arguments: FollowListArguments(
                                      userId: userId,
                                      mode: FollowListMode.followers,
                                      title: l10n.followers,
                                    ),
                                  ),
                                ),
                              ),
                              const _StatDivider(),
                              Expanded(
                                child: _StatChip(
                                  label: l10n.following,
                                  value: '$followingCount',
                                  onTap: () => Navigator.of(context).pushNamed(
                                    AppRoutes.followList,
                                    arguments: FollowListArguments(
                                      userId: userId,
                                      mode: FollowListMode.following,
                                      title: l10n.following,
                                    ),
                                  ),
                                ),
                              ),
                              const _StatDivider(),
                              Expanded(
                                child: _StatChip(
                                  label: l10n.works,
                                  value: '$worksCount',
                                ),
                              ),
                            ],
                          ),
                          if ((user.authorPoints ?? 0) > 0 ||
                              (user.readerPoints ?? 0) > 0) ...[
                            const SizedBox(height: 12),
                            PremiumRanksWidget(user: user, compact: true),
                          ],
                          if (isSelf ||
                              level == 'public' ||
                              (followersOnly &&
                                  (followingAsync.value ?? false))) ...[
                            SupportSection(
                              authorId: user.id,
                              authorName: _safePublicProfileDisplayName(user),
                              isSelf: isSelf,
                            ),
                          ],
                          if (!isSelf) ...[
                            const SizedBox(height: 16),
                            followingAsync.when(
                              data: (isFollowing) {
                                if (level == 'private') {
                                  return _PrivacyNoticeCard(
                                    message: l10n.privateAccountNotice,
                                    icon: Icons.lock_outline,
                                  );
                                }
                                if (followersOnly && !isFollowing) {
                                  return _PrivacyNoticeCard(
                                    message: l10n.followToSeeFullProfile,
                                    icon: Icons.people_outline,
                                  );
                                }
                                return const SizedBox.shrink();
                              },
                              loading: () => const SizedBox.shrink(),
                              error: (_, _) => const SizedBox.shrink(),
                            ),
                          ],
                          const SizedBox(height: 20),
                          if (isSelf || level == 'public') ...[
                            const SizedBox(height: 28),
                            _PublicProfileContentTabs(userId: userId),
                          ] else if (followersOnly)
                            followingAsync.maybeWhen(
                              data: (isFollowing) => isFollowing
                                  ? const Column(
                                      children: [SizedBox(height: 28)],
                                    )
                                  : const SizedBox.shrink(),
                              orElse: () => const SizedBox.shrink(),
                            ),
                          if (followersOnly)
                            followingAsync.maybeWhen(
                              data: (isFollowing) => isFollowing
                                  ? _PublicProfileContentTabs(userId: userId)
                                  : const SizedBox.shrink(),
                              orElse: () => const SizedBox.shrink(),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => Center(
              child: Text(l10n.failedToLoadWithError(error.toString())),
            ),
          ),
        ],
      ),
    );
  }

  void _shareProfile(BuildContext context, UserModel user, int worksCount) {
    final name = _safePublicProfileDisplayName(user);
    shareUserProfileCard(
      context,
      user: user,
      worksCount: worksCount,
      fallbackText:
          'Follow $name on Wreadom.  Read and listen to thousands of stories on Wreadom.\n\n${AppLinkHelper.user(user.id)}',
    );
  }
}

class _PublicProfileMessageAction extends ConsumerStatefulWidget {
  const _PublicProfileMessageAction({required this.user});

  final UserModel user;

  @override
  ConsumerState<_PublicProfileMessageAction> createState() =>
      _PublicProfileMessageActionState();
}

class _PublicProfileMessageActionState
    extends ConsumerState<_PublicProfileMessageAction> {
  bool _opening = false;

  Future<void> _openConversation() async {
    if (_opening) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _opening = true);
    try {
      final currentUser = await ref.read(currentUserProvider.future);
      if (currentUser == null) {
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.signInToContinueAction)));
        return;
      }
      final conversationId = await ref
          .read(messageRepositoryProvider)
          .getOrCreateDirectConversation(
            currentUser: currentUser,
            otherUser: widget.user,
          );
      if (!mounted) return;
      Navigator.of(context).pushNamed(
        AppRoutes.conversation,
        arguments: ConversationArguments(
          conversationId: conversationId,
          title: _safePublicProfileDisplayName(widget.user),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.failedToLoadChats(error.toString()))),
      );
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppLocalizations.of(context)!.messages,
      icon: _opening
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.chat_bubble_outline),
      onPressed: _opening ? null : _openConversation,
    );
  }
}

String _safePublicProfileDisplayName(UserModel user) {
  return UserNameFormatter.formatAuthorName(
    penName: user.penName,
    displayName: user.displayName,
    username: user.username,
    fallback: 'Reader',
  );
}

String _safePublicProfileInitial(String displayName) {
  final trimmed = displayName.trim();
  return (trimmed.isEmpty ? 'Reader' : trimmed).characters.first.toUpperCase();
}

class _PublicProfileContentTabs extends StatefulWidget {
  const _PublicProfileContentTabs({required this.userId});

  final String userId;

  @override
  State<_PublicProfileContentTabs> createState() =>
      _PublicProfileContentTabsState();
}

class _PublicProfileContentTabsState extends State<_PublicProfileContentTabs>
    with SingleTickerProviderStateMixin {
  late final TabController _controller;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 2, vsync: this)
      ..addListener(() {
        if (_index != _controller.index) {
          setState(() => _index = _controller.index);
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        GlassControlSurface(
          padding: const EdgeInsets.all(4),
          borderRadius: BorderRadius.circular(28),
          child: TabBar(
            controller: _controller,
            dividerColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.primaryContainer.withValues(alpha: 0.86),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.22),
              ),
            ),
            labelColor: Theme.of(context).colorScheme.onPrimaryContainer,
            unselectedLabelColor: Theme.of(
              context,
            ).colorScheme.onSurfaceVariant,
            tabs: [
              Tab(text: l10n.books),
              Tab(text: l10n.posts),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (_index == 0)
          _PublicBooksSection(userId: widget.userId)
        else
          _PublicPostsSection(userId: widget.userId),
      ],
    );
  }
}

class _PrivacyNoticeCard extends StatelessWidget {
  const _PrivacyNoticeCard({required this.message, required this.icon});

  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(icon, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpandableBio extends StatefulWidget {
  const _ExpandableBio({required this.text, this.instagramHandle});

  final String text;

  /// Shown only once the bio is expanded ("Show more").
  final String? instagramHandle;

  @override
  State<_ExpandableBio> createState() => _ExpandableBioState();
}

class _ExpandableBioState extends State<_ExpandableBio> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5);
    final l10n = AppLocalizations.of(context)!;
    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(text: widget.text, style: style),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          maxLines: 3,
        )..layout(maxWidth: constraints.maxWidth);
        final hasInstagram = (widget.instagramHandle ?? '').isNotEmpty;
        final overflows = painter.didExceedMaxLines || hasInstagram;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.text,
              maxLines: _expanded ? null : 3,
              overflow: _expanded ? null : TextOverflow.ellipsis,
              style: style,
            ),
            if (_expanded && hasInstagram) ...[
              const SizedBox(height: 8),
              InstagramProfileLink(handle: widget.instagramHandle!),
            ],
            if (overflows || _expanded)
              TextButton(
                onPressed: () => setState(() => _expanded = !_expanded),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.only(top: 4),
                  minimumSize: const Size(48, 48),
                ),
                child: Text(_expanded ? l10n.showLess : l10n.showMore),
              ),
          ],
        );
      },
    );
  }
}

class _ProfileAppBarTitle extends StatelessWidget {
  const _ProfileAppBarTitle({
    required this.displayName,
    required this.rightPaddingMax,
  });

  final String displayName;
  final double rightPaddingMax;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings = context
        .dependOnInheritedWidgetOfExactType<FlexibleSpaceBarSettings>();

    double opacity = 0.0;
    double rightPadding = 0.0;

    if (settings != null) {
      final delta = settings.maxExtent - settings.minExtent;
      final collapseProgress =
          (settings.maxExtent - settings.currentExtent) / delta;

      // Fade in the title in the last 30% of scroll progress
      opacity = ((collapseProgress - 0.7) / 0.3).clamp(0.0, 1.0);

      // Dynamically calculate right padding to avoid action buttons
      rightPadding = collapseProgress.clamp(0.0, 1.0) * rightPaddingMax;
    }

    return Opacity(
      opacity: opacity,
      child: Padding(
        padding: EdgeInsets.only(right: rightPadding),
        child: Text(
          displayName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: theme.colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _PublicProfileHeader extends StatelessWidget {
  const _PublicProfileHeader({required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final coverUrl = user.coverPhotoURL;
    final hasCover = coverUrl != null && coverUrl.isNotEmpty;
    final displayName = _safePublicProfileDisplayName(user);
    final secondaryName = UserNameFormatter.secondaryName(user);

    final settings = context
        .dependOnInheritedWidgetOfExactType<FlexibleSpaceBarSettings>();
    double opacity = 1.0;
    if (settings != null) {
      final delta = settings.maxExtent - settings.minExtent;
      final collapseProgress =
          (settings.maxExtent - settings.currentExtent) / delta;
      // Fade out the expanded header completely by 60% of scroll progress
      opacity = (1.0 - collapseProgress / 0.6).clamp(0.0, 1.0);
    }
    final collapseProgress = _publicProfileCollapseProgress(settings);
    final blur = 2.5 + collapseProgress * 16;

    return Stack(
      fit: StackFit.expand,
      children: [
        if (hasCover)
          ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
            child: CachedNetworkImage(
              imageUrl: optimizedImageUrl(
                coverUrl,
                width: 1600,
                height: 600,
                quality: 90,
                fit: 'cover',
              ),
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
              placeholder: (context, url) => const SizedBox.shrink(),
              errorWidget: (context, url, error) => const SizedBox.shrink(),
            ),
          )
        else
          ColoredBox(
            color: theme.colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.3,
            ),
          ),
        if (hasCover)
          DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface.withValues(
                alpha: 0.34 + collapseProgress * 0.34,
              ),
            ),
          ),
        Opacity(
          opacity: collapseProgress,
          child: const GlassSurface(
            strong: true,
            borderRadius: BorderRadius.zero,
            child: SizedBox.expand(),
          ),
        ),
        Opacity(
          opacity: opacity,
          child: Transform.scale(
            scale: 1 - collapseProgress * 0.08,
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 44,
                    backgroundColor: theme.colorScheme.surface,
                    child: ResilientProfileAvatar(
                      radius: 42,
                      initial: _safePublicProfileInitial(displayName),
                      backgroundColor: theme.colorScheme.primary.withValues(
                        alpha: 0.1,
                      ),
                      foregroundColor: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                      imageUrl: user.photoURL == null
                          ? null
                          : optimizedAvatarUrl(
                              user.photoURL!,
                              width: 240,
                              height: 240,
                            ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: hasCover
                            ? Colors.white
                            : theme.colorScheme.onSurface,
                        shadows: hasCover
                            ? [
                                const Shadow(
                                  offset: Offset(0, 1),
                                  blurRadius: 4,
                                  color: Colors.black54,
                                ),
                              ]
                            : null,
                      ),
                    ),
                  ),
                  if (secondaryName.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        secondaryName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: hasCover
                              ? Colors.white70
                              : theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

double _publicProfileCollapseProgress(FlexibleSpaceBarSettings? settings) {
  if (settings == null) return 0;
  final delta = settings.maxExtent - settings.minExtent;
  if (delta <= 0) return 1;
  return ((settings.maxExtent - settings.currentExtent) / delta).clamp(
    0.0,
    1.0,
  );
}

class _StatDivider extends StatelessWidget {
  const _StatDivider();

  @override
  Widget build(BuildContext context) => Container(
    width: 1,
    height: 28,
    color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.5),
  );
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value, this.onTap});

  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: onTap != null,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PublicBooksSection extends ConsumerStatefulWidget {
  const _PublicBooksSection({required this.userId});

  final String userId;

  @override
  ConsumerState<_PublicBooksSection> createState() =>
      _PublicBooksSectionState();
}

class _PublicBooksSectionState extends ConsumerState<_PublicBooksSection> {
  bool _showAll = false;
  static const int _pageSize = 9;

  @override
  Widget build(BuildContext context) {
    final booksAsync = ref.watch(userBooksProvider(widget.userId));
    final hasCollections = ref
        .watch(userCollectionsProvider(widget.userId))
        .maybeWhen(data: (items) => items.isNotEmpty, orElse: () => false);
    final l10n = AppLocalizations.of(context)!;
    return booksAsync.when(
      data: (books) {
        final visibleBooks = _showAll ? books : books.take(_pageSize).toList();
        final hasMore = !_showAll && books.length > _pageSize;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HorizontalCollectionsList(userId: widget.userId, canCreate: false),
            if (hasCollections) ...[
              const Padding(
                padding: EdgeInsets.fromLTRB(0, 0, 0, 16),
                child: Divider(),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  l10n.authorsWorks,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
            if (books.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 24, left: 16, right: 16),
                child: Text(
                  l10n.noPublishedBooksYet,
                  textAlign: TextAlign.center,
                ),
              )
            else ...[
              GridView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.only(top: 8),
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.44,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 28,
                ),
                itemCount: visibleBooks.length,
                itemBuilder: (context, index) =>
                    BookCard(book: visibleBooks[index], width: double.infinity),
              ),
              if (hasMore)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: SeeMoreContentButton(
                      onPressed: () => setState(() => _showAll = true),
                    ),
                  ),
                ),
            ],
          ],
        );
      },
      loading: () => Column(
        children: [
          HorizontalCollectionsList(userId: widget.userId, canCreate: false),
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: CircularProgressIndicator(),
            ),
          ),
        ],
      ),
      error: (error, _) => Column(
        children: [
          HorizontalCollectionsList(userId: widget.userId, canCreate: false),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(l10n.failedToLoadBooks(error.toString())),
            ),
          ),
        ],
      ),
    );
  }
}

class _PublicPostsSection extends ConsumerWidget {
  const _PublicPostsSection({required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(pagedUserFeedPostsProvider(userId));
    final controller = ref.read(pagedUserFeedPostsProvider(userId).notifier);
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.posts,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        if (state.isInitialLoading)
          const LinearProgressIndicator()
        else if (state.error != null)
          Text(l10n.failedToLoadPosts(state.error.toString()))
        else if (state.items.isEmpty)
          Text(l10n.noPosts)
        else
          Column(
            children: [
              for (final post in state.items)
                FeedPostCard(key: ValueKey(post.id ?? ''), post: post),
              if (state.hasMore)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: SeeMoreContentButton(
                    onPressed: state.isLoadingMore ? null : controller.loadMore,
                    loading: state.isLoadingMore,
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
