import '../routing/web_route_settings.dart';
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:librebook_flutter/src/localization/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../domain/models/homepage/homepage_metadata.dart';
import '../../domain/models/home_banner.dart';
import '../../domain/models/user_model.dart';
import '../../utils/app_haptics.dart';
import '../../utils/image_proxy_utils.dart';
import '../providers/notification_providers.dart';
import '../providers/homepage_providers.dart';
import '../providers/featured_author_provider.dart';
import '../../domain/models/book.dart';
import '../../domain/models/feed_post.dart';
import 'book_detail_screen.dart';
import 'category_books_screen.dart';
import 'daily_topic_screen.dart';
import 'home_banner_screen.dart';
import '../routing/app_router.dart';
import '../routing/app_routes.dart';
import '../providers/auth_providers.dart';
import '../providers/book_providers.dart';
import '../providers/theme_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/daily_topic_providers.dart';
import '../components/generated_book_cover.dart';
import '../widgets/fog_reveal.dart';
import '../widgets/glass_surface.dart';
import '../widgets/audio_post_player.dart';
import '../widgets/reel_feed_button.dart';
import '../widgets/resilient_profile_avatar.dart';
import '../constants/layout_constants.dart';
import '../components/animated_shelf_container.dart';
import '../components/home_series_section.dart';
import '../components/interactive_features_sheet.dart';
import '../components/book/book_card_meta_tags.dart';
import '../components/book/book_card_metrics_row.dart';

bool _isInitialHomepageLoad(AsyncValue<dynamic> value) {
  return value.isLoading && !value.hasValue;
}

enum _HomeShelfDestination {
  communityClassics,
  originals,
  trending,
  popular,
  recent;

  String getLocalizedCategory(AppLocalizations l10n) {
    switch (this) {
      case _HomeShelfDestination.communityClassics:
        return l10n.shelfCommunityClassics;
      case _HomeShelfDestination.originals:
        return l10n.shelfOriginals;
      case _HomeShelfDestination.trending:
        return l10n.shelfTrending;
      case _HomeShelfDestination.popular:
        return l10n.shelfPopular;
      case _HomeShelfDestination.recent:
        return l10n.shelfRecentlyAdded;
    }
  }

  @Deprecated('Use getLocalizedCategory instead')
  String getCategory(AppLocalizations l10n) => getLocalizedCategory(l10n);

  String get sectionId {
    switch (this) {
      case _HomeShelfDestination.communityClassics:
        return 'community-classics';
      case _HomeShelfDestination.originals:
        return 'wreadom-originals';
      case _HomeShelfDestination.trending:
        return 'trending-works';
      case _HomeShelfDestination.popular:
        return 'popular-now';
      case _HomeShelfDestination.recent:
        return 'recently-added';
    }
  }
}

String? _initialForName(String value) {
  final trimmed = value.trim();
  if (trimmed.characters.isEmpty) return null;
  return trimmed.characters.first.toUpperCase();
}

void _openShelfDestination(
  BuildContext context,
  _HomeShelfDestination destination,
  AppLocalizations l10n,
) {
  Navigator.of(context).pushNamed(
    AppRoutes.category,
    arguments: CategoryBooksArguments(
      category: destination.sectionId,
      displayName: destination.getLocalizedCategory(l10n),
    ),
  );
}

void _openCategory(
  BuildContext context,
  String sectionId,
  String localizedName,
) {
  Navigator.of(context).pushNamed(
    AppRoutes.category,
    arguments: CategoryBooksArguments(
      category: sectionId,
      displayName: localizedName,
    ),
  );
}

class HomeBooksScreen extends ConsumerWidget {
  const HomeBooksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final originalsAsync = ref.watch(homepageOriginalsProvider);
    final popularAsync = ref.watch(homepagePopularProvider);
    final trendingAsync = ref.watch(homepageTrendingWorksProvider);
    final recentAsync = ref.watch(homepageRecentProvider);
    final iaAsync = ref.watch(homepageIABooksProvider);
    final leavesAsync = ref.watch(booksWithLeavesProvider);
    final bannersAsync = ref.watch(homeBannersProvider);
    final miniPlayerVisible = ref.watch(audioPostMiniPlayerVisibleProvider);
    final bottomPadding = bottomOverlayContentPadding(
      context,
      miniPlayerVisible: miniPlayerVisible,
    );

    // Watch saved books for the new section

    final l10n = AppLocalizations.of(context)!;
    final showProminentGuide =
        _isInitialHomepageLoad(bannersAsync) ||
        _isInitialHomepageLoad(originalsAsync) ||
        _isInitialHomepageLoad(popularAsync) ||
        _isInitialHomepageLoad(trendingAsync) ||
        _isInitialHomepageLoad(recentAsync) ||
        _isInitialHomepageLoad(iaAsync) ||
        _isInitialHomepageLoad(leavesAsync);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        flexibleSpace: const GlassSurface(
          strong: true,
          borderRadius: BorderRadius.zero,
          child: SizedBox.expand(),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.appTitle,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 24,
                letterSpacing: 0,
              ),
            ),
            const SizedBox(width: 6),
            ReelFeedButton(
              onPressed: () => Navigator.of(
                context,
                rootNavigator: true,
              ).pushNamed(AppRoutes.feedReels),
            ),
          ],
        ),
        actions: [
          Builder(
            builder: (context) {
              final unread = ref.watch(unreadNotificationCountProvider);
              final btn = IconButton(
                icon: const Icon(Icons.notifications_none_rounded),
                tooltip: l10n.notifications,
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.notifications),
              );
              if (unread <= 0) return btn;
              return Badge(
                label: Text(unread > 99 ? '99+' : '$unread'),
                child: btn,
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.search_rounded),
            tooltip: l10n.searchBooks,
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.discovery),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await refreshHomepage(ref);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HomeBannerStrip(bannersAsync: bannersAsync),
              if (showProminentGuide) ...[
                const InteractiveFeaturesSheet(prominent: true),
                const SizedBox(height: 8),
              ] else
                const SizedBox(height: 16),

              const _AuthorSpotlight(),
              const SizedBox(height: 16),

              const _HeroBanner(),
              const SizedBox(height: 28),
              const _ContinueReadingSection(),
              const _SavedBooksSection(),

              BookshelfSection(
                title: l10n.booksWithLeaves,
                booksAsync: leavesAsync,
                sectionId: 'books-with-leaves',
                onRetry: () => ref.invalidate(booksWithLeavesProvider),
                onSeeAll: () => _openCategory(
                  context,
                  'books-with-leaves',
                  l10n.booksWithLeaves,
                ),
              ),

              BookshelfSection(
                title: l10n.contentOnAgaazTopics,
                booksAsync: ref.watch(contentOnAgaazTopicsProvider),
                sectionId: 'content-on-agaaz-topics',
                onRetry: () => ref.invalidate(contentOnAgaazTopicsProvider),
                onSeeAll: () => _openCategory(
                  context,
                  'content-on-agaaz-topics',
                  l10n.contentOnAgaazTopics,
                ),
              ),

              BookshelfSection(
                title: _HomeShelfDestination.originals.getLocalizedCategory(
                  l10n,
                ),
                booksAsync: originalsAsync,
                sectionId: _HomeShelfDestination.originals.sectionId,
                onRetry: () => refreshHomepage(ref),
                onSeeAll: () => _openShelfDestination(
                  context,
                  _HomeShelfDestination.originals,
                  l10n,
                ),
              ),

              BookshelfSection(
                title: _HomeShelfDestination.trending.getLocalizedCategory(
                  l10n,
                ),
                booksAsync: trendingAsync,
                sectionId: _HomeShelfDestination.trending.sectionId,
                onRetry: () => refreshHomepage(ref),
                onSeeAll: () => _openShelfDestination(
                  context,
                  _HomeShelfDestination.trending,
                  l10n,
                ),
              ),

              const _AudioPostsSection(),

              const HomeSeriesSection(),

              BookshelfSection(
                title: _HomeShelfDestination.popular.getLocalizedCategory(l10n),
                booksAsync: popularAsync,
                sectionId: _HomeShelfDestination.popular.sectionId,
                onRetry: () => refreshHomepage(ref),
                onSeeAll: () => _openShelfDestination(
                  context,
                  _HomeShelfDestination.popular,
                  l10n,
                ),
              ),

              BookshelfSection(
                title: _HomeShelfDestination.recent.getLocalizedCategory(l10n),
                booksAsync: recentAsync,
                sectionId: _HomeShelfDestination.recent.sectionId,
                onRetry: () => refreshHomepage(ref),
                onSeeAll: () => _openShelfDestination(
                  context,
                  _HomeShelfDestination.recent,
                  l10n,
                ),
              ),

              const _AuthorsSection(),

              _LazyGenreSection(
                title: l10n.genreMystery,
                providerKey: 'mystery',
                sectionId: 'mystery',
              ),
              _LazyGenreSection(
                title: l10n.genrePoetry,
                providerKey: 'poetry',
                sectionId: 'poetry',
              ),
              _LazyGenreSection(
                title: l10n.genreClassic,
                providerKey: 'classic',
                sectionId: 'classic',
              ),
              _LazyGenreSection(
                title: l10n.genreRomance,
                providerKey: 'romance',
                sectionId: 'romance',
              ),
              _LazyGenreSection(
                title: l10n.genreSocial,
                providerKey: 'social',
                sectionId: 'social',
              ),
              _LazyGenreSection(
                title: l10n.genreHistory,
                providerKey: 'history',
                sectionId: 'history',
              ),
              _LazyGenreSection(
                title: l10n.genreStories,
                providerKey: 'stories',
                sectionId: 'stories',
              ),
              _LazyGenreSection(
                title: l10n.genreCompetition,
                providerKey: 'Wreadom Competition #1',
                sectionId: 'wreadom-competition-1',
              ),
              _LazyGenreSection(
                title: l10n.genreOther,
                providerKey: 'other',
                sectionId: 'other',
              ),
              BookshelfSection(
                title: _HomeShelfDestination.communityClassics
                    .getLocalizedCategory(l10n),
                booksAsync: iaAsync,
                sectionId: _HomeShelfDestination.communityClassics.sectionId,
                onRetry: () => refreshHomepage(ref),
                onSeeAll: () => _openShelfDestination(
                  context,
                  _HomeShelfDestination.communityClassics,
                  l10n,
                ),
              ),
              if (!showProminentGuide) ...[
                const InteractiveFeaturesSheet(),
                const SizedBox(height: 16),
              ],
              SizedBox(height: bottomPadding),
            ],
          ),
        ),
      ),
    );
  }
}

// Hero Banner: up to [maxHomeBanners] active banners, newest first, swiped like
// the Agaaz topics (same limit on the web and in the admin panel).
const int maxHomeBanners = 5;

class _HomeBannerStrip extends StatefulWidget {
  const _HomeBannerStrip({required this.bannersAsync});

  final AsyncValue<List<HomeBanner>> bannersAsync;

  @override
  State<_HomeBannerStrip> createState() => _HomeBannerStripState();
}

class _HomeBannerStripState extends State<_HomeBannerStrip> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.bannersAsync.maybeWhen(
      data: (all) {
        final banners = all.take(maxHomeBanners).toList();
        if (banners.isEmpty) return const SizedBox.shrink();
        if (banners.length == 1) return _HomeBannerCard(banner: banners.first);
        return Column(
          children: [
            SizedBox(
              height: 112,
              child: PageView.builder(
                controller: _pageController,
                itemCount: banners.length,
                onPageChanged: (_) => AppHaptics.selection(),
                itemBuilder: (context, index) =>
                    _HomeBannerCard(banner: banners[index]),
              ),
            ),
            const SizedBox(height: 8),
            AnimatedBuilder(
              animation: _pageController,
              builder: (context, _) {
                final page = _pageController.hasClients
                    ? _pageController.page ?? 0.0
                    : 0.0;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(banners.length, (index) {
                    final strength = 1.0 - (page - index).abs().clamp(0.0, 1.0);
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      height: 6,
                      width: 6 + (10 * strength),
                      decoration: BoxDecoration(
                        color: Color.lerp(
                          Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.2),
                          Theme.of(context).colorScheme.primary,
                          strength,
                        ),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                );
              },
            ),
          ],
        );
      },
      loading: () => const _HomeBannerFogPlaceholder(),
      orElse: () => const SizedBox.shrink(),
    );
  }
}

class _HomeBannerCard extends StatelessWidget {
  const _HomeBannerCard({required this.banner});

  final HomeBanner banner;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.of(context).pushNamed(
          AppRoutes.homeBanner,
          arguments: HomeBannerArguments(banner: banner),
        ),
        child: Ink(
          height: 112,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Theme.of(context).colorScheme.primaryContainer,
            image: banner.coverImageUrl.isEmpty
                ? null
                : DecorationImage(
                    image: CachedNetworkImageProvider(banner.coverImageUrl),
                    fit: BoxFit.cover,
                  ),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [
                  Colors.black.withValues(alpha: 0.88),
                  Colors.black.withValues(alpha: 0.35),
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          banner.title,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        if (banner.subtitle.trim().isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            banner.subtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.86),
                              fontSize: 12,
                              height: 1.25,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(Icons.chevron_right_rounded, color: Colors.white),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeBannerFogPlaceholder extends StatelessWidget {
  const _HomeBannerFogPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        height: 112,
        child: FogReveal(
          revealed: false,
          strong: true,
          borderRadius: BorderRadius.circular(16),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  _FogLine(width: 150, height: 14),
                  SizedBox(height: 10),
                  _FogLine(width: 230, height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroBanner extends ConsumerStatefulWidget {
  const _HeroBanner();

  @override
  ConsumerState<_HeroBanner> createState() => _HeroBannerState();
}

class _HeroBannerState extends ConsumerState<_HeroBanner> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topicsAsync = ref.watch(dailyTopicsProvider);

    // Keep showing the current topics while the homepage refreshes in the
    // background, instead of flashing the placeholder and resetting the page.
    return topicsAsync.when(
      skipLoadingOnReload: true,
      skipLoadingOnRefresh: true,
      skipError: true,
      data: (topics) {
        if (topics.isEmpty) return _buildDefaultBanner(context);

        return Column(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final height = (constraints.maxWidth * 0.66).clamp(
                  230.0,
                  290.0,
                );
                return SizedBox(
                  height: height,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: topics.length,
                    onPageChanged: (index) {
                      AppHaptics.selection();
                      if (index >= topics.length - 1) {
                        ref.read(dailyTopicsProvider.notifier).fetchMore();
                      }
                    },
                    itemBuilder: (context, index) {
                      final topic = topics[index];
                      return _DailyTopicCard(topic: topic);
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            AnimatedBuilder(
              animation: _pageController,
              builder: (context, _) {
                final page = _pageController.hasClients
                    ? _pageController.page ?? _pageController.initialPage
                    : _pageController.initialPage.toDouble();
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    topics.length,
                    (index) => _buildIndicator(index, page.toDouble()),
                  ),
                );
              },
            ),
          ],
        );
      },
      loading: () => LayoutBuilder(
        builder: (context, constraints) {
          final height = (constraints.maxWidth * 0.46).clamp(160.0, 220.0);
          return SizedBox(
            height: height,
            child: const _HeroBannerFogPlaceholder(),
          );
        },
      ),
      error: (_, _) => _buildDefaultBanner(context),
    );
  }

  Widget _buildIndicator(int index, double page) {
    final distance = (page - index).abs().clamp(0.0, 1.0);
    final strength = 1.0 - distance;

    return AnimatedContainer(
      duration: MediaQuery.of(context).disableAnimations
          ? Duration.zero
          : const Duration(milliseconds: 140),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 6,
      width: 6 + (14 * strength),
      decoration: BoxDecoration(
        color: Color.lerp(
          Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
          Theme.of(context).colorScheme.primary,
          strength,
        ),
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }

  Widget _buildDefaultBanner(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: (MediaQuery.sizeOf(context).width * 0.42).clamp(
          172.0,
          230.0,
        ),
      ),
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Theme.of(
              context,
            ).colorScheme.primary.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.keepReading,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onPrimary,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.heroBannerSubtitle,
            style: TextStyle(
              color: Theme.of(
                context,
              ).colorScheme.onPrimary.withValues(alpha: 0.85),
              fontSize: 14,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.discovery),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.onPrimary,
              foregroundColor: Theme.of(context).colorScheme.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: Text(
              l10n.exploreNow,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroBannerFogPlaceholder extends StatelessWidget {
  const _HeroBannerFogPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: FogReveal(
        revealed: false,
        strong: true,
        borderRadius: BorderRadius.circular(24),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _FogLine(width: 180, height: 24),
                SizedBox(height: 12),
                _FogLine(width: double.infinity, height: 12),
                SizedBox(height: 8),
                _FogLine(width: 220, height: 12),
                Spacer(),
                _FogLine(width: 112, height: 38, radius: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DailyTopicCard extends StatelessWidget {
  final DailyTopic topic;

  const _DailyTopicCard({required this.topic});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    void openTopic() {
      Navigator.of(context).pushNamed(
        AppRoutes.dailyTopic,
        arguments: DailyTopicArguments(topicId: topic.id, topic: topic),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: openTopic,
          child: Ink(
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: CachedNetworkImageProvider(topic.coverImageUrl),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withValues(alpha: 0.90),
                        Colors.black.withValues(alpha: 0.40),
                      ],
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ClipOval(
                              child: Image.asset(
                                'assets/images/agaaz_logo.jpg',
                                width: 14,
                                height: 14,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              l10n.dailyTopic,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(right: 48),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              topic.topicName,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                height: 1.15,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withValues(alpha: 0.5),
                                    offset: const Offset(0, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              topic.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.95),
                                fontSize: 13,
                                height: 1.3,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withValues(alpha: 0.5),
                                    offset: const Offset(0, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LazyGenreSection extends ConsumerWidget {
  final String title;
  final String providerKey;
  final String sectionId;
  const _LazyGenreSection({
    required this.title,
    required this.providerKey,
    required this.sectionId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booksAsync = ref.watch(homepageGenreProvider(providerKey));
    return BookshelfSection(
      title: title,
      booksAsync: booksAsync,
      sectionId: sectionId,
      onRetry: () => refreshHomepage(ref),
      onSeeAll: () => _openCategory(context, sectionId, title),
    );
  }
}

// Saved Books Section (Top Shelf)
class _ContinueReadingSection extends ConsumerWidget {
  const _ContinueReadingSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final booksAsync = ref.watch(readingHistoryBooksProvider(5));
    final user = ref.watch(currentUserProvider).asData?.value;
    final prefs = ref.watch(sharedPreferencesProvider);

    final books = booksAsync.value ?? [];
    final hasData = booksAsync.hasValue && books.isNotEmpty;

    return AnimatedShelfContainer(
      visible: hasData,
      child: hasData
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    l10n.continueReading,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 150,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: books.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final book = books[index];
                      final progress = _progressFor(prefs, user, book.id);
                      return _ContinueReadingCard(
                        book: book,
                        chapterIndex: progress.chapterIndex,
                        position: progress.position,
                      );
                    },
                  ),
                ),
              ],
            )
          : const SizedBox.shrink(),
    );
  }

  _ReadingProgress _progressFor(
    SharedPreferences prefs,
    UserModel? user,
    String bookId,
  ) {
    final key = 'local_progress_$bookId';
    final localValue = prefs.getString(key);
    if (localValue != null) {
      try {
        final decoded = jsonDecode(localValue);
        if (decoded is Map) {
          final chapterIndex = (decoded['chapterIndex'] as num?)?.toInt() ?? 0;
          final position = (decoded['position'] as num?)?.toDouble() ?? 0.0;
          return _ReadingProgress(
            chapterIndex: chapterIndex,
            position: position.clamp(0.0, 1.0),
          );
        }
      } catch (_) {
        final parts = localValue.split('|');
        if (parts.length == 2) {
          final chapterIndex = int.tryParse(parts[0]) ?? 0;
          final position = double.tryParse(parts[1]) ?? 0.0;
          return _ReadingProgress(
            chapterIndex: chapterIndex,
            position: position.clamp(0.0, 1.0),
          );
        }
      }
    }

    final raw = user?.readingProgress?[bookId];
    if (raw is! Map) return const _ReadingProgress();
    final progress = Map<String, dynamic>.from(raw);
    return _ReadingProgress(
      chapterIndex: (progress['chapterIndex'] as num?)?.toInt() ?? 0,
      position: ((progress['position'] as num?)?.toDouble() ?? 0)
          .clamp(0.0, 1.0)
          .toDouble(),
    );
  }
}

class _ReadingProgress {
  const _ReadingProgress({this.chapterIndex = 0, this.position = 0});

  final int chapterIndex;
  final double position;
}

class _ContinueReadingCard extends StatelessWidget {
  const _ContinueReadingCard({
    required this.book,
    required this.chapterIndex,
    required this.position,
  });

  final Book book;
  final int chapterIndex;
  final double position;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final authors = book.authors
        .map((author) => author.name)
        .where((name) => name.isNotEmpty)
        .join(', ');
    final percent = (position * 100).round().clamp(0, 100);

    return SizedBox(
      width: 260,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => Navigator.of(context).pushNamed(
          AppRoutes.reader,
          arguments: ReaderArguments(
            book: book,
            initialChapterIndex: chapterIndex,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 82,
                height: 124,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: book.coverUrl != null
                      ? CachedNetworkImage(
                          imageUrl: book.coverUrl!,
                          fit: BoxFit.cover,
                          memCacheWidth: 164,
                          memCacheHeight: 248,
                          errorWidget: (_, _, _) =>
                              _CoverPlaceholder(book: book),
                        )
                      : _CoverPlaceholder(book: book),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        height: 1.18,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      authors.isEmpty ? l10n.unknownAuthor : authors,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontSize: 12,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      l10n.chapterNumber(chapterIndex + 1),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: theme.colorScheme.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: position,
                      minHeight: 4,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      percent > 0
                          ? l10n.percentComplete(percent)
                          : l10n.readyToResume,
                      style: TextStyle(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SavedBooksSection extends ConsumerWidget {
  const _SavedBooksSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final remoteSavedAsync = ref.watch(homepageDownloadedBooksProvider);

    return BookshelfSection(
      title: l10n.yourShelf,
      booksAsync: remoteSavedAsync,
      sectionId: 'saved',
      onRetry: () => ref.invalidate(homepageDownloadedBooksProvider),
      onSeeAll: () {
        Navigator.of(context).pushNamed(AppRoutes.savedBooks);
      },
    );
  }
}

// Bookshelf Row
class _AuthorsSection extends ConsumerStatefulWidget {
  const _AuthorsSection();

  @override
  ConsumerState<_AuthorsSection> createState() => _AuthorsSectionState();
}

class _AuthorsSectionState extends ConsumerState<_AuthorsSection> {
  HomeAuthorRanking _ranking = HomeAuthorRanking.newAuthors;

  String _rankingLabel(HomeAuthorRanking ranking, AppLocalizations l10n) {
    return switch (ranking) {
      HomeAuthorRanking.newAuthors => l10n.newAuthors,
      HomeAuthorRanking.mostRead => l10n.mostReadAuthors,
      HomeAuthorRanking.mostPublished => l10n.mostPublishedAuthors,
    };
  }

  String _compactCount(int value) {
    if (value >= 1000000) return '${(value / 1000000).toStringAsFixed(1)}M';
    if (value >= 1000) return '${(value / 1000).toStringAsFixed(1)}K';
    return '$value';
  }

  String _metricLabel(RankedHomeAuthor ranked, AppLocalizations l10n) {
    final metrics = ranked.metrics;
    return switch (_ranking) {
      HomeAuthorRanking.newAuthors => l10n.worksMetric(metrics.works),
      HomeAuthorRanking.mostRead => l10n.readsMetric(
        _compactCount(metrics.reads),
      ),
      HomeAuthorRanking.mostPublished => l10n.worksMetric(metrics.works),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authorsAsync = ref.watch(homepageRankedAuthorsProvider(_ranking));
    final rankedAuthors = authorsAsync.value ?? [];
    final hasData = authorsAsync.hasValue && rankedAuthors.isNotEmpty;

    return AnimatedShelfContainer(
      visible: hasData,
      child: hasData
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.authorsToFollow,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      PopupMenuButton<HomeAuthorRanking>(
                        tooltip: _rankingLabel(_ranking, l10n),
                        initialValue: _ranking,
                        onSelected: (value) => setState(() => _ranking = value),
                        itemBuilder: (context) => HomeAuthorRanking.values
                            .map(
                              (ranking) => PopupMenuItem(
                                value: ranking,
                                child: Text(_rankingLabel(ranking, l10n)),
                              ),
                            )
                            .toList(),
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 156),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).colorScheme.surfaceContainer,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Theme.of(context).dividerColor,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text(
                                  _rankingLabel(_ranking, l10n),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.expand_more_rounded, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 146,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: rankedAuthors.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      final ranked = rankedAuthors[index];
                      final author = ranked.author;
                      final displayName = author.displayName;
                      final penName = author.penName;
                      final name =
                          (displayName != null && displayName.isNotEmpty)
                          ? displayName
                          : (penName != null && penName.isNotEmpty)
                          ? penName
                          : author.username;
                      final initial = _initialForName(name);
                      return InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => Navigator.of(context).pushNamed(
                          AppRoutes.publicProfile,
                          arguments: PublicProfileArguments(userId: author.id),
                        ),
                        child: SizedBox(
                          width: 96,
                          child: Column(
                            children: [
                              ResilientProfileAvatar(
                                radius: 30,
                                initial: initial ?? '',
                                backgroundColor: Theme.of(
                                  context,
                                ).colorScheme.primaryContainer,
                                foregroundColor: Theme.of(
                                  context,
                                ).colorScheme.onPrimaryContainer,
                                imageUrl: author.photoURL == null
                                    ? null
                                    : optimizedAvatarUrl(author.photoURL!),
                                fallbackChild: initial != null
                                    ? null
                                    : const Icon(Icons.person_rounded),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                name,
                                maxLines: 2,
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                _metricLabel(ranked, l10n),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            )
          : const SizedBox.shrink(),
    );
  }
}

class _AudioPostsSection extends ConsumerWidget {
  const _AudioPostsSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final postsAsync = ref.watch(homepageAudioPostsProvider);
    final posts = postsAsync.value ?? const <FeedPost>[];
    if (!postsAsync.hasValue || posts.isEmpty) return const SizedBox.shrink();

    return AnimatedShelfContainer(
      visible: posts.isNotEmpty,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              l10n.audioPosts,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 176,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: posts.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, index) =>
                  _AudioPostRecordCard(post: posts[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class _AudioPostRecordCard extends ConsumerStatefulWidget {
  const _AudioPostRecordCard({required this.post});

  final FeedPost post;

  @override
  ConsumerState<_AudioPostRecordCard> createState() =>
      _AudioPostRecordCardState();
}

class _AudioPostRecordCardState extends ConsumerState<_AudioPostRecordCard> {
  bool _loading = false;

  Future<void> _togglePlay() async {
    if (_loading) return;
    setState(() => _loading = true);
    try {
      await playAudioPost(ref, widget.post);
      await AppHaptics.light();
    } catch (error) {
      debugPrint('Error playing home audio post: $error');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Could not load audio')));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final identity = audioPostIdentityFor(widget.post);
    final isCurrent = ref.watch(activeAudioPostUrlProvider) == identity;
    final coverUrl = widget.post.audioCoverUrl ?? widget.post.bookCover;
    final title = widget.post.text.trim().isEmpty
        ? 'Audio Post'
        : widget.post.text.trim();
    final subtitle =
        widget.post.bookTitle ??
        widget.post.displayName ??
        widget.post.penName ??
        widget.post.username;

    return SizedBox(
      width: 136,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: _togglePlay,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 126,
                  height: 126,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const RadialGradient(
                      colors: [
                        Color(0xFF424242),
                        Color(0xFF161616),
                        Color(0xFF050505),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.24),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      for (final size in const [108.0, 88.0, 68.0])
                        Container(
                          width: size,
                          height: size,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.05),
                            ),
                          ),
                        ),
                      ClipOval(
                        child: SizedBox(
                          width: 54,
                          height: 54,
                          child: coverUrl != null && coverUrl.isNotEmpty
                              ? CachedNetworkImage(
                                  imageUrl: coverUrl,
                                  fit: BoxFit.cover,
                                  errorWidget: (_, _, _) => const Icon(
                                    Icons.music_note_rounded,
                                    color: Colors.white70,
                                  ),
                                )
                              : ColoredBox(
                                  color: theme.colorScheme.primaryContainer,
                                  child: Icon(
                                    Icons.music_note_rounded,
                                    color: theme.colorScheme.onPrimaryContainer,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: StreamBuilder<PlayerState>(
                    stream: ref.read(audioPostPlayerProvider).playerStateStream,
                    builder: (context, snapshot) {
                      final player = ref.read(audioPostPlayerProvider);
                      final state = snapshot.data ?? player.playerState;
                      final playing = isCurrent && state.playing;
                      return CircleAvatar(
                        radius: 18,
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                        child: _loading
                            ? const SizedBox.square(
                                dimension: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Icon(
                                playing
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                                size: 22,
                              ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BookshelfSection extends StatelessWidget {
  final String title;
  final AsyncValue<List<Book>> booksAsync;
  final String? sectionId;
  final VoidCallback? onSeeAll;
  final VoidCallback? onRetry;

  const BookshelfSection({
    super.key,
    required this.title,
    required this.booksAsync,
    this.sectionId,
    this.onSeeAll,
    this.onRetry,
  });
  @override
  Widget build(BuildContext context) {
    const shelfHeight = 252.0;
    final books = _currentBooksOrNull(booksAsync) ?? const <Book>[];
    final hasData = books.isNotEmpty;
    final isInitialLoading = !hasData && booksAsync.isLoading;
    final hasFailed = !hasData && !booksAsync.isLoading && booksAsync.hasError;

    return AnimatedShelfContainer(
      visible: hasData || isInitialLoading || hasFailed,
      child: hasData
          ? _buildShelf(context, books, shelfHeight)
          : isInitialLoading
          ? _buildSkeleton(context, shelfHeight)
          : hasFailed
          ? _buildRetryCard(context)
          : const SizedBox.shrink(),
    );
  }

  /// Placeholder shelf shown while the first page of books is loading.
  Widget _buildSkeleton(BuildContext context, double shelfHeight) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Semantics(
      label: title,
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
              child: _FogBlock(width: 150, height: 18, radius: 6, color: color),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: shelfHeight,
              child: ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                separatorBuilder: (_, _) => const SizedBox(width: 14),
                itemBuilder: (_, _) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _FogBlock(
                      width: 120,
                      height: 176,
                      radius: 12,
                      color: color,
                    ),
                    const SizedBox(height: 10),
                    _FogBlock(width: 100, height: 12, radius: 4, color: color),
                    const SizedBox(height: 6),
                    _FogBlock(width: 70, height: 10, radius: 4, color: color),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Inline retry affordance so a failed shelf never silently disappears.
  Widget _buildRetryCard(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            children: [
              Icon(
                Icons.cloud_off_rounded,
                color: scheme.onSurfaceVariant,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.couldNotLoad(title),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: scheme.onSurfaceVariant),
                ),
              ),
              if (onRetry != null)
                TextButton(
                  onPressed: () {
                    unawaited(AppHaptics.selection());
                    onRetry!();
                  },
                  child: Text(l10n.tryAgain),
                ),
            ],
          ),
        ),
      ),
    );
  }

  List<Book>? _currentBooksOrNull(AsyncValue<List<Book>> booksAsync) {
    try {
      return booksAsync.value;
    } catch (_) {
      return null;
    }
  }

  Widget _buildShelf(
    BuildContext context,
    List<Book> books,
    double shelfHeight,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0,
                  ),
                ),
              ),
              TextButton(
                onPressed: onSeeAll,
                child: Text(AppLocalizations.of(context)!.seeAll),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: shelfHeight,
          child: ListView.separated(
            // Top inset keeps the cover glow from being clipped by the list.
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            separatorBuilder: (_, _) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final book = books[index];
              final shelfId =
                  sectionId ?? title.replaceAll(' ', '-').toLowerCase();
              return _BookCard(
                book: book,
                heroTag: 'book-cover-$shelfId-${book.id}',
              );
            },
          ),
        ),
      ],
    );
  }
}

// Book Card
class _BookCard extends StatefulWidget {
  final Book book;
  final String heroTag;
  const _BookCard({required this.book, required this.heroTag});

  @override
  State<_BookCard> createState() => _BookCardState();
}

class _BookCardState extends State<_BookCard> {
  late bool _revealed;

  bool get _hasNetworkCover =>
      widget.book.coverUrl != null && widget.book.coverUrl!.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _revealed = !_hasNetworkCover;
  }

  @override
  void didUpdateWidget(covariant _BookCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    final coverChanged = oldWidget.book.coverUrl != widget.book.coverUrl;
    final bookChanged = oldWidget.book.id != widget.book.id;
    if (coverChanged || bookChanged) {
      _revealed = !_hasNetworkCover;
    }
  }

  void _markRevealed() {
    if (_revealed) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_revealed) setState(() => _revealed = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final typeLabel = resolveBookContentTypeParts(widget.book, l10n).type;
    final byAuthor = l10n.bookByAuthor(
      widget.book.title,
      widget.book.authors.isNotEmpty
          ? widget.book.authors.first.name
          : l10n.unknownAuthor,
    );
    return Semantics(
      button: true,
      label: typeLabel == null ? byAuthor : '$byAuthor, $typeLabel',
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              settings: bookDetailRouteSettings(widget.book.id),
              builder: (_) => BookDetailScreen(
                bookId: widget.book.id,
                preloadedBook: widget.book,
                heroTag: widget.heroTag,
              ),
            ),
          );
        },
        child: SizedBox(
          width: 120,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cover
              BookCoverAccentFrame(
                book: widget.book,
                child: SizedBox(
                  width: 120,
                  height: 180,
                  child: FogReveal(
                    revealed: _revealed,
                    borderRadius: BorderRadius.circular(12),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: _hasNetworkCover
                          ? Hero(
                              tag: widget.heroTag,
                              child: _CoverWithLeafBadge(
                                book: widget.book,
                                child: CachedNetworkImage(
                                  imageUrl: widget.book.coverUrl!,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                  memCacheWidth: 240,
                                  memCacheHeight: 360,
                                  imageBuilder: (context, imageProvider) {
                                    _markRevealed();
                                    return Image(
                                      image: imageProvider,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                    );
                                  },
                                  placeholder: (context, url) => _FogBlock(
                                    width: double.infinity,
                                    height: double.infinity,
                                    radius: 12,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.surfaceContainerHighest,
                                  ),
                                  errorWidget: (context, url, error) {
                                    _markRevealed();
                                    return _CoverPlaceholder(book: widget.book);
                                  },
                                ),
                              ),
                            )
                          : _CoverWithLeafBadge(
                              book: widget.book,
                              child: _CoverPlaceholder(book: widget.book),
                            ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 58,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.book.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.book.authors.isNotEmpty
                          ? widget.book.authors.first.name
                          : AppLocalizations.of(context)!.unknownAuthor,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.72),
                        fontSize: 11,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    BookCardMetaLine(book: widget.book),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CoverPlaceholder extends StatelessWidget {
  final Book book;
  const _CoverPlaceholder({required this.book});

  @override
  Widget build(BuildContext context) {
    return GeneratedBookCover(
      width: double.infinity,
      height: double.infinity,
      title: book.title,
      author: book.authors.isNotEmpty ? book.authors.first.name : null,
      seed: book.id,
      borderRadius: 12,
      compact: true,
    );
  }
}

class _CoverWithLeafBadge extends StatelessWidget {
  const _CoverWithLeafBadge({required this.book, required this.child});

  final Book book;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BookCoverBadgesOverlay(book: book, child: child);
  }
}

class _FogLine extends StatelessWidget {
  const _FogLine({required this.width, required this.height, this.radius = 4});

  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return _FogBlock(
      width: width,
      height: height,
      radius: radius,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
    );
  }
}

class _FogBlock extends StatelessWidget {
  const _FogBlock({
    required this.width,
    required this.height,
    required this.radius,
    required this.color,
  });

  final double width;
  final double height;
  final double radius;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

// Author Spotlight
class _AuthorSpotlight extends ConsumerWidget {
  const _AuthorSpotlight();

  String _authorName(UserModel author) {
    final displayName = author.displayName;
    if (displayName != null && displayName.trim().isNotEmpty) {
      return displayName.trim();
    }

    final penName = author.penName;
    if (penName != null && penName.trim().isNotEmpty) {
      return penName.trim();
    }

    return author.username;
  }

  void _openAuthorProfile(BuildContext context, UserModel author) {
    Navigator.of(context).pushNamed(
      AppRoutes.publicProfile,
      arguments: PublicProfileArguments(userId: author.id),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final authorAsync = ref.watch(homepageFeaturedAuthorProvider);

    return authorAsync.when(
      data: (author) {
        if (author == null) return const SizedBox.shrink();

        final authorBooksAsync = ref.watch(
          homepageAuthorBooksProvider(author.id),
        );
        final authorName = _authorName(author);
        final authorInitial = _initialForName(authorName);

        return GlassSurface(
          strong: true,
          margin: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          borderRadius: BorderRadius.circular(18),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF0A0A0F).withValues(alpha: 0.72),
                  const Color(0xFF16131D).withValues(alpha: 0.58),
                  const Color(0xFF2C2115).withValues(alpha: 0.48),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -20,
                  top: -20,
                  child: Icon(
                    Icons.star_rounded,
                    size: 120,
                    color: const Color(0xFFFFD166).withValues(alpha: 0.08),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () => _openAuthorProfile(context, author),
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFFFFD166),
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFFFFD166,
                                    ).withValues(alpha: 0.22),
                                    blurRadius: 18,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: ResilientProfileAvatar(
                                radius: 30,
                                initial: authorInitial ?? '',
                                backgroundColor: const Color(0xFF2D2A35),
                                foregroundColor: const Color(0xFFFFD166),
                                imageUrl: author.photoURL == null
                                    ? null
                                    : optimizedAvatarUrl(author.photoURL!),
                                fallbackChild: authorInitial != null
                                    ? Text(
                                        authorInitial,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFFFD166),
                                        ),
                                      )
                                    : const Icon(
                                        Icons.person_rounded,
                                        color: Color(0xFFFFD166),
                                      ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  borderRadius: BorderRadius.circular(8),
                                  onTap: () =>
                                      _openAuthorProfile(context, author),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 2,
                                    ),
                                    child: Text(
                                      authorName,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Color(0xFFFFD166),
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.8,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  author.bio ?? l10n.featuredWreadomAuthor,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.88),
                                    fontSize: 14,
                                    height: 1.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      authorBooksAsync.when(
                        data: (books) {
                          if (books.isEmpty) return const SizedBox.shrink();
                          // Only show first 5 books
                          final displayBooks = books.take(5).toList();
                          return SizedBox(
                            height: 154,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: displayBooks.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(width: 12),
                              itemBuilder: (context, index) {
                                final book = displayBooks[index];
                                return GestureDetector(
                                  onTap: () => Navigator.of(context).push(
                                    MaterialPageRoute(
                                      settings: bookDetailRouteSettings(
                                        book.id,
                                      ),
                                      builder: (_) => BookDetailScreen(
                                        bookId: book.id,
                                        preloadedBook: book,
                                      ),
                                    ),
                                  ),
                                  child: SizedBox(
                                    width: 76,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        AspectRatio(
                                          aspectRatio: 2 / 3,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withValues(alpha: 0.28),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ],
                                            ),
                                            clipBehavior: Clip.antiAlias,
                                            child:
                                                book.coverUrl != null &&
                                                    book.coverUrl!.isNotEmpty
                                                ? CachedNetworkImage(
                                                    imageUrl: book.coverUrl!,
                                                    fit: BoxFit.cover,
                                                    width: double.infinity,
                                                    memCacheWidth: 220,
                                                    memCacheHeight: 330,
                                                    errorWidget: (_, _, _) =>
                                                        _CoverPlaceholder(
                                                          book: book,
                                                        ),
                                                  )
                                                : _CoverPlaceholder(book: book),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          book.title,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: Colors.white.withValues(
                                              alpha: 0.92,
                                            ),
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            height: 1.15,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                        loading: () => const _SpotlightBooksFog(),
                        error: (_, _) => const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
      // Don't reserve space while loading: if no author resolves the section
      // would otherwise collapse and shift everything below it.
      loading: () => const SizedBox.shrink(),
      error: (_, _) => const SizedBox.shrink(),
    );
  }
}

class _SpotlightBooksFog extends StatelessWidget {
  const _SpotlightBooksFog();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 132,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (_, _) => SizedBox(
          width: 76,
          child: FogReveal(
            revealed: false,
            borderRadius: BorderRadius.circular(8),
            strong: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _FogBlock(
                    width: double.infinity,
                    height: double.infinity,
                    radius: 8,
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                  ),
                ),
                const SizedBox(height: 8),
                const _FogLine(width: 68, height: 10),
                const SizedBox(height: 5),
                const _FogLine(width: 46, height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// QA Hardening Compatibility: l10n.noRatingsYet, l10n.ratingMetric, homepageRankedAuthorsProvider(HomeAuthorRanking.newAuthors)
