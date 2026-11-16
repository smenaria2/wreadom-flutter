import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/book.dart';
import '../../domain/models/feed_post.dart';
import '../../localization/generated/app_localizations.dart';
import '../../utils/app_link_helper.dart';
import '../screens/book_detail_screen.dart';
import '../screens/whatsapp_link_screen.dart';
import '../screens/collection_detail_screen.dart';
import '../screens/category_books_screen.dart';
import '../screens/conversation_screen.dart';
import '../screens/collaboration_request_screen.dart';
import '../screens/daily_topic_screen.dart';
import '../screens/discovery_screen.dart';
import '../screens/follow_list_screen.dart';
import '../screens/feed_reels_screen.dart';
import '../screens/login_screen.dart';
import '../screens/help_screen.dart';
import '../screens/about_hub_screen.dart';
import '../screens/home_banner_screen.dart';
import '../screens/language_settings_screen.dart';
import '../screens/legal_document_screen.dart';
import '../screens/notifications_screen.dart';
import '../screens/post_detail_screen.dart';
import '../screens/profile_settings_screen.dart';
import '../screens/public_profile_screen.dart';
import '../screens/leaderboard_screen.dart';
import '../screens/reader_screen.dart';
import '../screens/saved_books_screen.dart';
import '../screens/static_info_screen.dart';
import '../screens/writer_dashboard_screen.dart';
import '../screens/writer_pad_screen.dart';
import '../screens/archive_reader_screen.dart';
import '../screens/admin_daily_topics_screen.dart';
import '../screens/question_answers_screen.dart';
import '../providers/feed_providers.dart';
import '../providers/book_providers.dart';
import '../components/create_post_sheet.dart';
import '../components/main_route_gate.dart';
import 'app_routes.dart';
import 'writer_pad_mode.dart';

class ReaderArguments {
  const ReaderArguments({required this.book, this.initialChapterIndex = 0});

  final Book book;
  final int initialChapterIndex;
}

class CollectionDetailArguments {
  const CollectionDetailArguments({
    required this.collectionId,
    this.heroScope = 'route',
  });

  final String collectionId;
  final String heroScope;
}

class PublicProfileArguments {
  const PublicProfileArguments({required this.userId});

  final String userId;
}

class ProfileSettingsArguments {
  const ProfileSettingsArguments({this.expandNotificationSettings = false});

  final bool expandNotificationSettings;
}

class LeaderboardScreenArguments {
  const LeaderboardScreenArguments({
    this.initialCategory = 'author',
    this.initialPeriod = 'monthly',
    this.targetUserId,
    this.targetUserPoints,
    this.targetUserRank,
    this.targetUserDisplayName,
    this.targetUserPhotoUrl,
    this.targetUserReaderPoints,
    this.targetUserReaderRank,
  });

  final String initialCategory;
  final String initialPeriod;
  final String? targetUserId;
  final int? targetUserPoints;
  final int? targetUserRank;
  final String? targetUserDisplayName;
  final String? targetUserPhotoUrl;
  final int? targetUserReaderPoints;
  final int? targetUserReaderRank;
}

class BookDetailArguments {
  const BookDetailArguments({
    required this.bookId,
    this.book,
    this.initialReaderChapterIndex,
    this.targetCommentId,
    this.targetReplyId,
    this.targetLeafId,
  });

  final String bookId;
  final Book? book;
  final int? initialReaderChapterIndex;
  final String? targetCommentId;
  final String? targetReplyId;
  final String? targetLeafId;
}

class ConversationArguments {
  const ConversationArguments({
    required this.conversationId,
    required this.title,
    this.subtitle,
  });

  final String conversationId;
  final String title;
  final String? subtitle;
}

class PostDetailArguments {
  const PostDetailArguments({
    required this.postId,
    this.post,
    this.targetStoryId,
    this.targetCommentId,
    this.targetReplyId,
  });

  final String postId;
  final FeedPost? post;
  final String? targetStoryId;
  final String? targetCommentId;
  final String? targetReplyId;
}

class CreatePostArguments {
  const CreatePostArguments({
    this.initialImagePath,
    this.initialAudioPath,
    this.initialAudioDurationMs,
    this.initialAudioSizeBytes,
    this.initialAudioMimeType,
    this.initialText,
  });

  final String? initialImagePath;
  final String? initialAudioPath;
  final int? initialAudioDurationMs;
  final int? initialAudioSizeBytes;
  final String? initialAudioMimeType;
  final String? initialText;
}

class QuestionAnswersLinkArguments {
  const QuestionAnswersLinkArguments({
    required this.bookId,
    required this.leafId,
  });

  final String bookId;
  final String leafId;
}

class _LinkedQuestionAnswersScreen extends ConsumerWidget {
  const _LinkedQuestionAnswersScreen({required this.arguments});

  final QuestionAnswersLinkArguments arguments;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final bookAsync = ref.watch(bookDetailProvider(arguments.bookId));
    return bookAsync.when(
      data: (book) {
        final matches = book?.leaves?.where(
          (candidate) => candidate.id == arguments.leafId,
        );
        final leaf = matches == null || matches.isEmpty ? null : matches.first;
        final question = (leaf?.question ?? leaf?.textPlain)?.trim();
        if (book == null ||
            leaf == null ||
            question == null ||
            question.isEmpty) {
          return _QuestionLinkError(
            message: l10n.couldNotLoad(l10n.answers),
            onRetry: () => ref.invalidate(bookDetailProvider(arguments.bookId)),
          );
        }
        return QuestionAnswersScreen(
          query: QuestionLeafAnswersQuery(
            bookId: arguments.bookId,
            leafId: arguments.leafId,
            question: question,
          ),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (_, _) => _QuestionLinkError(
        message: l10n.couldNotLoad(l10n.answers),
        onRetry: () => ref.invalidate(bookDetailProvider(arguments.bookId)),
      ),
    );
  }
}

class _QuestionLinkError extends StatelessWidget {
  const _QuestionLinkError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.answers)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(onPressed: onRetry, child: Text(l10n.tryAgain)),
            ],
          ),
        ),
      ),
    );
  }
}

class _CreatePostRouteScreen extends StatefulWidget {
  const _CreatePostRouteScreen({required this.arguments});

  final CreatePostArguments arguments;

  @override
  State<_CreatePostRouteScreen> createState() => _CreatePostRouteScreenState();
}

class _CreatePostRouteScreenState extends State<_CreatePostRouteScreen> {
  bool _opened = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _openComposer());
  }

  Future<void> _openComposer() async {
    if (_opened || !mounted) return;
    _opened = true;
    final args = widget.arguments;
    final imagePath = args.initialImagePath?.trim();
    await showCreatePostSheet(
      context,
      initialImage: imagePath == null || imagePath.isEmpty
          ? null
          : XFile(imagePath),
      initialAudioPath: args.initialAudioPath,
      initialAudioDurationMs: args.initialAudioDurationMs,
      initialAudioSizeBytes: args.initialAudioSizeBytes,
      initialAudioMimeType: args.initialAudioMimeType,
      initialText: args.initialText,
    );
    if (!mounted) return;
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      navigator.pushReplacementNamed(AppRoutes.main);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SizedBox.shrink());
  }
}

class CollaborationRequestArguments {
  const CollaborationRequestArguments({required this.bookId});

  final String bookId;
}

class WhatsAppLinkArguments {
  const WhatsAppLinkArguments({required this.token});

  /// One-time linking token from the bot's link. Kept in memory only.
  final String token;

  @override
  String toString() => 'WhatsAppLinkArguments(token: <hidden>)';
}

class NotFoundArguments {
  const NotFoundArguments({this.message, this.rawLink});

  final String? message;
  final String? rawLink;
}

class AppRouter {
  static MaterialPageRoute _notFound([String? message, String? rawLink]) {
    final webFallbackUrl = _webFallbackUrl(rawLink);
    return MaterialPageRoute(
      builder: (ctx) => StaticInfoScreen(
        title: 'Page Not Found',
        body: message ?? 'The requested page could not be found.',
        actionLabel: webFallbackUrl == null ? null : 'Open in in-app browser',
        actionIcon: Icons.open_in_browser_rounded,
        onAction: webFallbackUrl == null
            ? null
            : () => Navigator.of(ctx).pushReplacement(
                MaterialPageRoute(
                  builder: (context) => LegalDocumentScreen(
                    title: 'Wreadom',
                    url: webFallbackUrl.toString(),
                  ),
                ),
              ),
      ),
    );
  }

  static Future<void> openExternalPolicy(
    BuildContext context,
    String routeName,
  ) async {
    final locale = Localizations.localeOf(context).languageCode;
    final url = switch (routeName) {
      AppRoutes.privacy =>
        locale == 'hi'
            ? '${AppLinkHelper.privacyPolicyUrl}-hi'
            : AppLinkHelper.privacyPolicyUrl,
      AppRoutes.terms =>
        locale == 'hi'
            ? '${AppLinkHelper.termsUrl}-hi'
            : AppLinkHelper.termsUrl,
      _ => null,
    };
    if (url == null) {
      await Navigator.of(context).pushNamed(routeName);
      return;
    }

    // wreadom.in is an app link, so a Custom Tab launch can bounce back into
    // the app. Use the JS-enabled in-app WebView screen instead.
    if (!context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LegalDocumentScreen(title: 'Wreadom', url: url),
      ),
    );
  }

  static RouteSettings? routeSettingsForAppLink(String rawLink) {
    final resolved = _resolveIncomingName(rawLink);
    if (resolved == null) return null;
    return RouteSettings(
      name: resolved.route,
      arguments: _argumentsForResolvedLink(resolved),
    );
  }

  static RouteSettings? notFoundRouteSettingsForAppLink(String rawLink) {
    final uri = Uri.tryParse(rawLink.trim());
    if (uri == null) return null;
    final isWreadomWebLink =
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        (uri.host == AppLinkHelper.host || uri.host == AppLinkHelper.wwwHost);
    if (!isWreadomWebLink) return null;
    return RouteSettings(
      name: AppRoutes.notFound,
      arguments: NotFoundArguments(rawLink: rawLink),
    );
  }

  static Object? _argumentsForResolvedLink(ResolvedAppLink resolved) {
    if (resolved.route == AppRoutes.bookDetail && resolved.payload != null) {
      return BookDetailArguments(
        bookId: resolved.payload!,
        initialReaderChapterIndex: resolved.chapterIndex,
        targetLeafId: resolved.leafId,
        targetCommentId: resolved.commentId,
        targetReplyId: resolved.replyId,
      );
    }
    if (resolved.route == AppRoutes.collectionDetail &&
        resolved.payload != null) {
      return CollectionDetailArguments(collectionId: resolved.payload!);
    }
    if (resolved.route == AppRoutes.postDetail && resolved.payload != null) {
      return PostDetailArguments(
        postId: resolved.payload!,
        targetStoryId: resolved.storyId,
        targetCommentId: resolved.commentId,
        targetReplyId: resolved.replyId,
      );
    }
    if (resolved.route == AppRoutes.createPost) {
      return CreatePostArguments(initialText: resolved.payload);
    }
    if (resolved.route == AppRoutes.questionAnswers &&
        resolved.payload != null &&
        resolved.leafId != null) {
      return QuestionAnswersLinkArguments(
        bookId: resolved.payload!,
        leafId: resolved.leafId!,
      );
    }
    if (resolved.route == AppRoutes.questionAnswers &&
        resolved.question != null) {
      return QuestionLeafAnswersQuery(
        bookId: '',
        leafId: '',
        question: resolved.question!,
      );
    }
    if (resolved.route == AppRoutes.publicProfile && resolved.payload != null) {
      return PublicProfileArguments(userId: resolved.payload!);
    }
    if (resolved.route == AppRoutes.conversation && resolved.payload != null) {
      return ConversationArguments(
        conversationId: resolved.payload!,
        title: '',
      );
    }
    if (resolved.route == AppRoutes.homeBanner && resolved.payload != null) {
      return HomeBannerArguments(bannerId: resolved.payload!);
    }
    if (resolved.route == AppRoutes.collaborationRequest &&
        resolved.payload != null) {
      return CollaborationRequestArguments(bookId: resolved.payload!);
    }
    return resolved.payload;
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    String? name = settings.name;
    Object? arguments = settings.arguments;

    final resolvedIncoming = arguments == null
        ? _resolveIncomingName(name)
        : null;
    final didResolveIncoming = resolvedIncoming != null;
    if (resolvedIncoming != null) {
      name = resolvedIncoming.route;
      arguments = _argumentsForResolvedLink(resolvedIncoming);
    }
    final resolvedArguments = didResolveIncoming
        ? arguments
        : arguments ?? settings.arguments;
    final routeSettings = RouteSettings(
      name: name,
      arguments: resolvedArguments,
    );

    switch (name) {
      case AppRoutes.login:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const LoginScreen(),
        );
      case AppRoutes.main:
      case AppRoutes.root:
        final initialIndex = resolvedArguments as int? ?? 0;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => MainRouteGate(initialIndex: initialIndex),
        );
      case AppRoutes.bookDetail:
        final args = resolvedArguments;
        String bookId;
        Book? book;

        if (args is Book) {
          bookId = args.id;
          book = args;
        } else if (args is BookDetailArguments) {
          bookId = args.bookId;
          book = args.book;
        } else if (args == null ||
            args.toString().trim().isEmpty ||
            args.toString() == 'null') {
          return _notFound('Book details are missing.');
        } else {
          bookId = args.toString();
        }

        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => BookDetailScreen(
            bookId: bookId,
            preloadedBook: book,
            initialReaderChapterIndex: args is BookDetailArguments
                ? args.initialReaderChapterIndex
                : resolvedIncoming
                      ?.chapterIndex, // resolvedIncoming.chapterIndex
            targetCommentId: args is BookDetailArguments
                ? args.targetCommentId
                : null,
            targetReplyId: args is BookDetailArguments
                ? args.targetReplyId
                : null,
            targetLeafId: args is BookDetailArguments
                ? args.targetLeafId
                : resolvedIncoming?.leafId,
          ),
        );
      case AppRoutes.collectionDetail:
        final args = resolvedArguments;
        final collectionId = args is CollectionDetailArguments
            ? args.collectionId
            : args?.toString();
        if (_isMissingRouteValue(collectionId)) {
          return _notFound('Collection details are missing.');
        }
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => CollectionDetailScreen(
            collectionId: collectionId!.trim(),
            heroScope: args is CollectionDetailArguments
                ? args.heroScope
                : 'route',
          ),
        );
      case AppRoutes.reader:
        final argsValue = resolvedArguments;
        if (argsValue is! ReaderArguments) {
          return _notFound('Reader details are missing.');
        }
        final args = argsValue;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => ReaderScreen(
            book: args.book,
            initialChapterIndex: args.initialChapterIndex,
          ),
        );
      case AppRoutes.publicProfile:
        final argsValue = resolvedArguments;
        final userId = argsValue is PublicProfileArguments
            ? argsValue.userId
            : argsValue?.toString();
        if (_isMissingRouteValue(userId)) {
          return _notFound('Profile details are missing.');
        }
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => PublicProfileScreen(userId: userId!.trim()),
        );
      case AppRoutes.leaderboard:
        final argsValue = resolvedArguments;
        final initialCategory = argsValue is LeaderboardScreenArguments
            ? argsValue.initialCategory
            : 'author';
        final initialPeriod = argsValue is LeaderboardScreenArguments
            ? argsValue.initialPeriod
            : 'monthly';
        final targetUserId = argsValue is LeaderboardScreenArguments
            ? argsValue.targetUserId
            : null;
        final targetUserPoints = argsValue is LeaderboardScreenArguments
            ? argsValue.targetUserPoints
            : null;
        final targetUserRank = argsValue is LeaderboardScreenArguments
            ? argsValue.targetUserRank
            : null;
        final targetUserDisplayName = argsValue is LeaderboardScreenArguments
            ? argsValue.targetUserDisplayName
            : null;
        final targetUserPhotoUrl = argsValue is LeaderboardScreenArguments
            ? argsValue.targetUserPhotoUrl
            : null;
        final targetUserReaderPoints = argsValue is LeaderboardScreenArguments
            ? argsValue.targetUserReaderPoints
            : null;
        final targetUserReaderRank = argsValue is LeaderboardScreenArguments
            ? argsValue.targetUserReaderRank
            : null;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => LeaderboardScreen(
            initialCategory: initialCategory,
            initialPeriod: initialPeriod,
            targetUserId: targetUserId,
            targetUserPoints: targetUserPoints,
            targetUserRank: targetUserRank,
            targetUserDisplayName: targetUserDisplayName,
            targetUserPhotoUrl: targetUserPhotoUrl,
            targetUserReaderPoints: targetUserReaderPoints,
            targetUserReaderRank: targetUserReaderRank,
          ),
        );
      case AppRoutes.feedReels:
        final initialPostId = resolvedArguments as String?;
        return MaterialPageRoute(
          settings: routeSettings,
          fullscreenDialog: true,
          builder: (context) {
            final base = Theme.of(context);
            const reelScheme = ColorScheme.dark(
              primary: Colors.white,
              onPrimary: Colors.black,
              secondary: Colors.white,
              onSecondary: Colors.black,
              surface: Colors.black,
              onSurface: Colors.white,
              surfaceContainerLowest: Colors.black,
              surfaceContainerLow: Color(0xFF080808),
              surfaceContainer: Color(0xFF111111),
              surfaceContainerHigh: Color(0xFF181818),
              surfaceContainerHighest: Color(0xFF222222),
              onSurfaceVariant: Color(0xFFD6D6D6),
              outline: Color(0xFF777777),
              outlineVariant: Color(0xFF343434),
            );
            return Theme(
              data: base.copyWith(
                brightness: Brightness.dark,
                colorScheme: reelScheme,
                scaffoldBackgroundColor: Colors.black,
                iconTheme: const IconThemeData(color: Colors.white),
              ),
              child: FeedReelsScreen(initialPostId: initialPostId),
            );
          },
        );
      case AppRoutes.notifications:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const NotificationsScreen(),
        );
      case AppRoutes.questionAnswers:
        final args = resolvedArguments;
        if (args is QuestionAnswersLinkArguments) {
          return MaterialPageRoute(
            settings: routeSettings,
            builder: (_) => _LinkedQuestionAnswersScreen(arguments: args),
          );
        }
        if (args is QuestionLeafAnswersQuery) {
          return MaterialPageRoute(
            settings: routeSettings,
            builder: (_) => QuestionAnswersScreen(query: args),
          );
        }
        if (args is String && args.trim().isNotEmpty) {
          return MaterialPageRoute(
            settings: routeSettings,
            builder: (_) => QuestionAnswersScreen(
              query: QuestionLeafAnswersQuery(
                bookId: '',
                leafId: '',
                question: args.trim(),
              ),
            ),
          );
        }
        return _notFound('Question query details are missing.');
      case AppRoutes.conversation:
        final argsValue = resolvedArguments;
        if (argsValue is! ConversationArguments) {
          return _notFound('Conversation details are missing.');
        }
        final args = argsValue;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => ConversationScreen(
            conversationId: args.conversationId,
            title: args.title,
            subtitle: args.subtitle,
          ),
        );
      case AppRoutes.collaborationRequest:
        final argsValue = resolvedArguments;
        final bookId = argsValue is CollaborationRequestArguments
            ? argsValue.bookId
            : argsValue?.toString();
        if (bookId == null || bookId.trim().isEmpty) {
          return _notFound('Collaboration request details are missing.');
        }
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => CollaborationRequestScreen(bookId: bookId),
        );
      case AppRoutes.writerDashboard:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const WriterDashboardScreen(),
        );
      case AppRoutes.discovery:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const DiscoveryScreen(),
        );
      case AppRoutes.writerPad:
        final argsValue = resolvedArguments;
        if (argsValue != null && argsValue is! WriterPadArguments) {
          return _notFound('Writer details are missing.');
        }
        final args = argsValue as WriterPadArguments?;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => WriterPadScreen(
            book: args?.book,
            initialTopic: args?.initialTopic,
            optOutComplementary: args?.optOutComplementary,
            initialText: args?.initialText,
            restoreLocalDrafts: args?.initialText == null,
          ),
        );
      case AppRoutes.createPost:
        final argsValue = resolvedArguments;
        if (argsValue != null && argsValue is! CreatePostArguments) {
          return _notFound('Create post details are invalid.');
        }
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => _CreatePostRouteScreen(
            arguments:
                argsValue as CreatePostArguments? ??
                const CreatePostArguments(),
          ),
        );
      case AppRoutes.postDetail:
        final args = resolvedArguments;
        String postId;
        FeedPost? post;

        if (args is FeedPost) {
          postId = args.id ?? '';
          post = args;
        } else if (args is PostDetailArguments) {
          postId = args.postId;
          post = args.post;
        } else if (args == null ||
            args.toString().trim().isEmpty ||
            args.toString() == 'null') {
          return _notFound('Post details are missing.');
        } else {
          postId = args.toString();
        }

        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => PostDetailScreen(
            postId: postId,
            preloadedPost: post,
            targetStoryId: args is PostDetailArguments
                ? args.targetStoryId
                : null,
            targetCommentId: args is PostDetailArguments
                ? args.targetCommentId
                : null,
            targetReplyId: args is PostDetailArguments
                ? args.targetReplyId
                : null,
          ),
        );
      case AppRoutes.category:
        final args = resolvedArguments;
        final category = args is CategoryBooksArguments
            ? args.category
            : args?.toString();
        if (_isMissingRouteValue(category)) {
          return _notFound('Category details are missing.');
        }
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => CategoryBooksScreen(category: category!.trim()),
        );
      case AppRoutes.savedBooks:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const SavedBooksScreen(),
        );
      case AppRoutes.followList:
        final argsValue = resolvedArguments;
        if (argsValue is! FollowListArguments) {
          return _notFound('Follow list details are missing.');
        }
        final args = argsValue;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => FollowListScreen(
            userId: args.userId,
            mode: args.mode,
            title: args.title,
          ),
        );
      case AppRoutes.profileSettings:
        final args = resolvedArguments;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => ProfileSettingsScreen(
            initiallyExpandNotificationSettings:
                args is ProfileSettingsArguments &&
                args.expandNotificationSettings,
          ),
        );
      case AppRoutes.help:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const HelpScreen(),
        );
      case AppRoutes.languageSettings:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const LanguageSettingsScreen(),
        );
      case AppRoutes.whatsAppLink:
        final args = resolvedArguments;
        if (args is! WhatsAppLinkArguments) return _notFound(null, name);
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => WhatsAppLinkScreen(token: args.token),
        );
      case AppRoutes.about:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const AboutHubScreen(),
        );
      case AppRoutes.privacy:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (context) {
            final locale = Localizations.localeOf(context).languageCode;
            return LegalDocumentScreen(
              title: 'Privacy Policy',
              url: locale == 'hi'
                  ? '${AppLinkHelper.privacyPolicyUrl}-hi'
                  : AppLinkHelper.privacyPolicyUrl,
            );
          },
        );
      case AppRoutes.terms:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (context) {
            final locale = Localizations.localeOf(context).languageCode;
            return LegalDocumentScreen(
              title: 'Terms of Use',
              url: locale == 'hi'
                  ? '${AppLinkHelper.termsUrl}-hi'
                  : AppLinkHelper.termsUrl,
            );
          },
        );
      case AppRoutes.certificate:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (context) {
            final l10n = AppLocalizations.of(context)!;
            return StaticInfoScreen(
              title: l10n.certificateUnavailableTitle,
              body: l10n.certificateUnavailableBody,
            );
          },
        );
      case AppRoutes.dailyTopic:
        final args = resolvedArguments;
        String? topicId;
        DailyTopicArguments? topicArgs;
        if (args is DailyTopicArguments) {
          topicArgs = args;
          topicId = args.topicId;
        } else if (args != null && args.toString() != 'null') {
          topicId = args.toString();
        }
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => DailyTopicScreen(
            topicId: topicId,
            preloadedTopic: topicArgs?.topic,
          ),
        );
      case AppRoutes.homeBanner:
        final args = resolvedArguments;
        if (args is HomeBannerArguments) {
          return MaterialPageRoute(
            settings: routeSettings,
            builder: (_) =>
                HomeBannerScreen(banner: args.banner, bannerId: args.bannerId),
          );
        } else if (args != null && args.toString() != 'null') {
          return MaterialPageRoute(
            settings: routeSettings,
            builder: (_) => HomeBannerScreen(bannerId: args.toString()),
          );
        }
        return _notFound('Banner details are missing.');
      case AppRoutes.competition:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (context) {
            final l10n = AppLocalizations.of(context)!;
            return StaticInfoScreen(
              title: l10n.competitionUnavailableTitle,
              body: l10n.competitionUnavailableBody,
            );
          },
        );
      case AppRoutes.archiveReader:
        final args = resolvedArguments;
        if (args is Book) {
          return MaterialPageRoute(
            settings: routeSettings,
            builder: (_) => ArchiveReaderScreen(book: args),
          );
        } else if (args is String) {
          return MaterialPageRoute(
            settings: routeSettings,
            builder: (_) => ArchiveReaderScreen(bookId: args),
          );
        }
        return _notFound('Book details are missing for Archive Reader.');
      case AppRoutes.adminDailyTopics:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const AdminDailyTopicsScreen(),
        );
      case AppRoutes.notFound:
        final args = resolvedArguments;
        if (args is NotFoundArguments) {
          return _notFound(args.message, args.rawLink);
        }
        return _notFound(null, args?.toString());
      default:
        return _notFound(null, name);
    }
  }

  static Uri? _webFallbackUrl(String? rawLink) {
    if (rawLink == null || rawLink.trim().isEmpty) return null;
    final uri = Uri.tryParse(rawLink.trim());
    if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) {
      return null;
    }
    if (uri.host != AppLinkHelper.host && uri.host != AppLinkHelper.wwwHost) {
      return null;
    }
    return uri;
  }

  static ResolvedAppLink? _resolveIncomingName(String? name) {
    if (name == null || name.trim().isEmpty) return null;

    final resolved = AppLinkHelper.resolve(name);
    if (resolved != null) return resolved;

    final uri = Uri.tryParse(name);
    if (uri == null) return null;

    if (uri.hasFragment) {
      final fragment = uri.fragment.startsWith('/')
          ? uri.fragment
          : '/${uri.fragment}';
      final fragmentResolved = AppLinkHelper.resolve(fragment);
      if (fragmentResolved != null) return fragmentResolved;
    }

    if (uri.scheme == 'http' || uri.scheme == 'https') {
      final localPath = uri.hasQuery ? '${uri.path}?${uri.query}' : uri.path;
      final localResolved = AppLinkHelper.resolve(localPath);
      if (localResolved != null) return localResolved;

      if ((uri.path.isEmpty || uri.path == '/') && !uri.hasQuery) {
        return const ResolvedAppLink(AppRoutes.root, null);
      }
    }

    return null;
  }

  static bool _isMissingRouteValue(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty || trimmed == 'null';
  }
}
