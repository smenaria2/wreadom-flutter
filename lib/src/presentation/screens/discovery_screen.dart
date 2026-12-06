import '../routing/web_route_settings.dart';
import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librebook_flutter/src/localization/generated/app_localizations.dart';
import '../../utils/category_utils.dart';

import '../../domain/models/book.dart';
import '../../domain/models/user_model.dart';
import '../../data/services/analytics_service.dart';
import '../providers/book_providers.dart';
import '../providers/discovery_providers.dart';
import '../components/generated_book_cover.dart';
import '../routing/app_router.dart';
import '../routing/app_routes.dart';
import '../widgets/glass_scaffold.dart';
import '../widgets/glass_surface.dart';
import '../widgets/hindi_input_wrapper.dart';
import 'book_detail_screen.dart';
import '../../utils/map_utils.dart';
import '../../utils/image_proxy_utils.dart';
import '../../utils/user_name_formatter.dart';

class DiscoveryScreen extends ConsumerStatefulWidget {
  const DiscoveryScreen({super.key});

  @override
  ConsumerState<DiscoveryScreen> createState() => _DiscoveryScreenState();
}

class _DiscoveryScreenState extends ConsumerState<DiscoveryScreen> {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  Timer? _debounce;
  String _query = '';
  String? _activeGenre;
  String? _searchLanguage;
  bool _initialized = false;

  static const _genres = [
    'Fantasy',
    'Romance',
    'Science Fiction',
    'Mystery',
    'Horror',
    'Historical',
    'Adventure',
    'Poetry',
    'Biography',
    'Philosophy',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final args = asStringMap(ModalRoute.of(context)?.settings.arguments);
    final query = args['query']?.toString();
    _searchLanguage = args['language']?.toString();
    if (query == null || query == 'archive:') return;
    if (query.startsWith('book_') ||
        query.startsWith('post_') ||
        query.startsWith('doc_')) {
      return;
    }
    if (query.startsWith('subject:')) {
      _activeGenre = query.split(':').last;
    } else {
      _query = query;
      _searchController.text = query.startsWith('topic:')
          ? query.split(':').last
          : query;
    }
  }

  String get effectiveQuery {
    if (_activeGenre != null && _query.isEmpty) return 'subject:$_activeGenre';
    return _query;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasGenre = _activeGenre != null && _query.isEmpty;
    final genreAsync = hasGenre
        ? ref.watch(booksByGenreProvider(_activeGenre!))
        : null;
    final String queryForProvider =
        _searchLanguage != null && _searchLanguage!.isNotEmpty
        ? '$_query|lang:$_searchLanguage'
        : _query;
    final searchAsync = ref.watch(discoverySearchProvider(queryForProvider));
    final defaultAsync = ref.watch(discoveryDefaultBooksProvider);

    Future<void> refresh() async {
      try {
        if (_query.isEmpty && !hasGenre) {
          ref.invalidate(discoveryDefaultBooksProvider);
          await ref.read(discoveryDefaultBooksProvider.future);
        } else if (hasGenre) {
          ref.invalidate(booksByGenreProvider(_activeGenre!));
          await ref.read(booksByGenreProvider(_activeGenre!).future);
        } else {
          ref.invalidate(discoverySearchProvider(queryForProvider));
          await ref.read(discoverySearchProvider(queryForProvider).future);
        }
      } catch (_) {
        // Failure is surfaced by the section's own error state.
      }
    }

    return GlassScaffold(
      body: RefreshIndicator(
        onRefresh: refresh,
        edgeOffset: 80,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            glassSliverAppBar(
              floating: true,
              snap: true,
              title: Text(
                AppLocalizations.of(context)!.discover,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0,
                ),
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(60),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: HindiInputWrapper(
                    controller: _searchController,
                    focusNode: _searchFocusNode,
                    centerVertically: true,
                    rightOffset: _query.isNotEmpty ? 48.0 : 12.0,
                    child: TextField(
                      controller: _searchController,
                      focusNode: _searchFocusNode,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (value) {
                        // Run the search immediately and dismiss the keyboard.
                        _debounce?.cancel();
                        final nextQuery = value.trim();
                        setState(() {
                          _query = nextQuery;
                          _searchLanguage = null;
                          if (_query.isNotEmpty) _activeGenre = null;
                        });
                        AnalyticsService.logSearch(nextQuery);
                        _searchFocusNode.unfocus();
                      },
                      onChanged: (value) {
                        _debounce?.cancel();
                        _debounce = Timer(const Duration(milliseconds: 500), () {
                          if (!mounted) return;
                          final nextQuery = value.trim();
                          setState(() {
                            _query = nextQuery;
                            _searchLanguage =
                                null; // Clear tag source language on typing new query
                            if (_query.isNotEmpty) _activeGenre = null;
                          });
                          AnalyticsService.logSearch(nextQuery);
                        });
                      },
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(
                          context,
                        )!.searchBooksAuthors,
                        hintText: AppLocalizations.of(context)!.searchHint,
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: _query.isNotEmpty
                            ? IconButton(
                                tooltip: AppLocalizations.of(context)!.close,
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  _debounce?.cancel();
                                  _searchController.clear();
                                  setState(() => _query = '');
                                },
                              )
                            : null,
                        filled: true,
                        fillColor: theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.34),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (_query.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final genre in _genres)
                        FilterChip(
                          label: Text(_getLocalizedGenre(context, genre)),
                          selected: _activeGenre == genre,
                          showCheckmark: false,
                          onSelected: (_) {
                            final nextGenre = _activeGenre == genre
                                ? null
                                : genre;
                            setState(() {
                              _activeGenre = nextGenre;
                              _query = '';
                              _searchController.clear();
                            });
                            if (nextGenre != null) {
                              AnalyticsService.logGenreSelect(nextGenre);
                            }
                          },
                        ),
                    ],
                  ),
                ),
              ),
            if (_query.isEmpty && !hasGenre)
              defaultAsync.when(
                data: (books) => _BookListSliver(
                  title: AppLocalizations.of(context)!.suggestedBooks,
                  books: books,
                  emptyText: AppLocalizations.of(context)!.noSuggestedBooks,
                ),
                loading: () => const _ResultsSkeletonSliver(),
                error: (_, _) => SliverFillRemaining(
                  hasScrollBody: false,
                  child: _SearchFailureView(
                    onRetry: () =>
                        ref.invalidate(discoveryDefaultBooksProvider),
                  ),
                ),
              )
            else if (hasGenre)
              genreAsync!.when(
                data: (books) => _BookListSliver(
                  title: _getLocalizedGenre(context, _activeGenre!),
                  books: books,
                  emptyText: AppLocalizations.of(
                    context,
                  )!.noBooksFoundIn(_getLocalizedGenre(context, _activeGenre!)),
                ),
                loading: () => const _ResultsSkeletonSliver(),
                error: (error, _) => SliverFillRemaining(
                  hasScrollBody: false,
                  child: _SearchFailureView(
                    onRetry: () =>
                        ref.invalidate(booksByGenreProvider(_activeGenre!)),
                  ),
                ),
              )
            else
              searchAsync.when(
                data: (results) {
                  if (results.allFailed) {
                    return SliverFillRemaining(
                      hasScrollBody: false,
                      child: _SearchFailureView(
                        onRetry: () => ref.invalidate(
                          discoverySearchProvider(queryForProvider),
                        ),
                      ),
                    );
                  }
                  if (results.isEmpty) {
                    return SliverFillRemaining(
                      hasScrollBody: false,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (results.hasPartialFailure)
                            _SearchPartialWarning(
                              onRetry: () => ref.invalidate(
                                discoverySearchProvider(queryForProvider),
                              ),
                            ),
                          Text(
                            AppLocalizations.of(
                              context,
                            )!.noResultsFor(effectiveQuery),
                          ),
                        ],
                      ),
                    );
                  }
                  return SliverList(
                    delegate: SliverChildListDelegate([
                      if (results.hasPartialFailure)
                        _SearchPartialWarning(
                          onRetry: () => ref.invalidate(
                            discoverySearchProvider(queryForProvider),
                          ),
                        ),
                      if (results.authors.isNotEmpty)
                        _AuthorResultSection(authors: results.authors),
                      if (results.originals.isNotEmpty)
                        _ResultSection(
                          title: AppLocalizations.of(context)!.originalBooks,
                          books: results.originals,
                        ),
                      if (results.archiveBooks.isNotEmpty)
                        _ResultSection(
                          title: AppLocalizations.of(context)!.moreBooks,
                          books: results.archiveBooks,
                        ),
                      const SizedBox(height: 32),
                    ]),
                  );
                },
                loading: () => const _ResultsSkeletonSliver(),
                error: (error, _) => SliverFillRemaining(
                  hasScrollBody: false,
                  child: _SearchFailureView(
                    onRetry: () => ref.invalidate(
                      discoverySearchProvider(queryForProvider),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Skeleton rows shown while search/genre/suggested results load.
class _ResultsSkeletonSliver extends StatelessWidget {
  const _ResultsSkeletonSliver();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    Widget block(double w, double h, double r) => DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(r),
      ),
      child: SizedBox(width: w, height: h),
    );
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      sliver: SliverList.separated(
        itemCount: 6,
        separatorBuilder: (_, _) => const SizedBox(height: 16),
        itemBuilder: (_, _) => ExcludeSemantics(
          child: Row(
            children: [
              block(56, 80, 8),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    block(double.infinity, 14, 4),
                    const SizedBox(height: 8),
                    block(120, 12, 4),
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

class _SearchFailureView extends StatelessWidget {
  const _SearchFailureView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.search_off_rounded, size: 48),
          const SizedBox(height: 12),
          Text(l10n.searchUnavailable),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded),
            label: Text(l10n.tryAgain),
          ),
        ],
      ),
    );
  }
}

class _SearchPartialWarning extends StatelessWidget {
  const _SearchPartialWarning({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Material(
        color: colorScheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(14),
        child: ListTile(
          dense: true,
          leading: Icon(
            Icons.info_outline_rounded,
            color: colorScheme.onTertiaryContainer,
          ),
          title: Text(
            l10n.searchPartialResults,
            style: TextStyle(color: colorScheme.onTertiaryContainer),
          ),
          trailing: TextButton(onPressed: onRetry, child: Text(l10n.tryAgain)),
        ),
      ),
    );
  }
}

class _BookListSliver extends StatelessWidget {
  const _BookListSliver({
    required this.title,
    required this.books,
    required this.emptyText,
  });

  final String title;
  final List<Book> books;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(child: Text(emptyText)),
      );
    }
    return SliverList(
      delegate: SliverChildListDelegate([
        _ResultSection(title: title, books: books),
        const SizedBox(height: 32),
      ]),
    );
  }
}

class _ResultSection extends StatelessWidget {
  const _ResultSection({required this.title, required this.books});

  final String title;
  final List<Book> books;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 10),
          for (final book in books) _SearchResultTile(book: book),
        ],
      ),
    );
  }
}

class _AuthorResultSection extends StatelessWidget {
  const _AuthorResultSection({required this.authors});

  final List<UserModel> authors;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 0, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.profiles,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 132,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(right: 16),
              itemCount: authors.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, index) =>
                  _AuthorProfileCard(author: authors[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class _AuthorProfileCard extends StatelessWidget {
  const _AuthorProfileCard({required this.author});

  final UserModel author;

  @override
  Widget build(BuildContext context) {
    final displayName = author.publicName;
    final initial = displayName.trim().isNotEmpty
        ? displayName.trim().characters.first.toUpperCase()
        : '?';

    return SizedBox(
      width: 128,
      child: GlassSurface(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.of(context).pushNamed(
          AppRoutes.publicProfile,
          arguments: PublicProfileArguments(userId: author.id),
        ),
        semanticButton: true,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage:
                    author.photoURL != null && author.photoURL!.isNotEmpty
                    ? CachedNetworkImageProvider(
                        optimizedAvatarUrl(author.photoURL!)!,
                      )
                    : null,
                child: author.photoURL == null || author.photoURL!.isEmpty
                    ? Text(initial)
                    : null,
              ),
              const SizedBox(height: 10),
              Text(
                displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchResultTile extends StatelessWidget {
  const _SearchResultTile({required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      margin: const EdgeInsets.only(bottom: 10),
      borderRadius: BorderRadius.circular(16),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          settings: bookDetailRouteSettings(book.id),
          builder: (_) =>
              BookDetailScreen(bookId: book.id, preloadedBook: book),
        ),
      ),
      semanticButton: true,
      child: Semantics(
        button: true,
        label:
            '${book.title} ${AppLocalizations.of(context)!.about} ${book.authors.isNotEmpty ? book.authors.map((a) => a.name).join(', ') : AppLocalizations.of(context)!.unknownAuthor}',
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: book.coverUrl != null
                    ? CachedNetworkImage(
                        imageUrl: book.coverUrl!,
                        memCacheWidth: 168,
                        width: 56,
                        height: 80,
                        fit: BoxFit.cover,
                        errorWidget: (_, _, _) => _MiniPlaceholder(book: book),
                      )
                    : _MiniPlaceholder(book: book),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      book.authors.isNotEmpty
                          ? book.authors.map((a) => a.name).join(', ')
                          : AppLocalizations.of(context)!.unknownAuthor,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: 12,
                      ),
                    ),
                    if (book.source == 'archive') ...[
                      const SizedBox(height: 6),
                      Text(
                        AppLocalizations.of(context)!.internetArchive,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniPlaceholder extends StatelessWidget {
  const _MiniPlaceholder({required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return GeneratedBookCover(
      width: 56,
      height: 80,
      title: book.title,
      author: book.authors.isNotEmpty ? book.authors.first.name : null,
      seed: book.id,
      borderRadius: 8,
      compact: true,
    );
  }
}

String _getLocalizedGenre(BuildContext context, String genre) {
  return getLocalizedCategory(context, genre);
}
