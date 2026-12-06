// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Wreadom';

  @override
  String get login => 'Login';

  @override
  String get home => 'Home';

  @override
  String get settings => 'Settings';

  @override
  String get account => 'Account';

  @override
  String get preferences => 'Preferences';

  @override
  String get support => 'Support';

  @override
  String get legal => 'Legal';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get hindi => 'Hindi';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get profile => 'Profile';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get theme => 'Theme';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get logout => 'Logout';

  @override
  String get help => 'Help';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfUse => 'Terms of Use';

  @override
  String get submitError => 'Report an issue';

  @override
  String get shakeToReport => 'Shake to report';

  @override
  String get shakeToReportSubtitle => 'Open issue report by shaking your phone';

  @override
  String get followers => 'Followers';

  @override
  String get following => 'Following';

  @override
  String get works => 'Works';

  @override
  String get about => 'About';

  @override
  String get shareAndReview => 'Share & Review App';

  @override
  String get posts => 'Posts';

  @override
  String get history => 'Read Content';

  @override
  String get saved => 'Saved';

  @override
  String get downloaded => 'Downloaded';

  @override
  String get profileSettings => 'Profile Settings';

  @override
  String get displayName => 'Display Name';

  @override
  String get penName => 'Pen Name';

  @override
  String get penNameHint =>
      'When set, your pen name is shown everywhere on Wreadom instead of your name. Your profile shows your name under it.';

  @override
  String get bio => 'Bio';

  @override
  String get instagram => 'Instagram';

  @override
  String get instagramProfile => 'Instagram profile';

  @override
  String get instagramProfileHelper =>
      'Enter @username or an Instagram profile URL';

  @override
  String get invalidInstagramProfile =>
      'Enter a valid Instagram profile handle or URL.';

  @override
  String get couldNotOpenInstagram => 'Could not open the Instagram profile.';

  @override
  String get privacy => 'Privacy';

  @override
  String get public => 'Public';

  @override
  String get followersOnly => 'Followers Only';

  @override
  String get private => 'Private';

  @override
  String get saveSettings => 'Save Settings';

  @override
  String get pleaseSignIn => 'Please Sign In';

  @override
  String get welcomeBack => 'Welcome Back!';

  @override
  String get createAccount => 'Create Account';

  @override
  String get signInToContinue => 'Sign in to continue reading';

  @override
  String get joinCommunity => 'Join our community of readers';

  @override
  String get username => 'Username';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get password => 'Password';

  @override
  String get requiredField => 'Required';

  @override
  String get invalidEmail => 'Invalid email';

  @override
  String get minChars => 'Min 6 chars';

  @override
  String get loginBtn => 'LOGIN';

  @override
  String get signupBtn => 'SIGN UP';

  @override
  String get orDivider => 'OR';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get enterEmailFirst => 'Enter your email first';

  @override
  String get passwordResetSent => 'Password reset email sent';

  @override
  String get dontHaveAccount => 'Don\'t have an account? ';

  @override
  String get alreadyHaveAccount => 'Already have an account? ';

  @override
  String get signUpLink => 'Sign Up';

  @override
  String get loginLink => 'Login';

  @override
  String get feed => 'Feed';

  @override
  String get notifications => 'Notifications';

  @override
  String get searchBooks => 'Search content';

  @override
  String get mine => 'Mine';

  @override
  String get noFollowingPosts => 'No posts from people you follow yet';

  @override
  String get noPosts => 'No posts yet';

  @override
  String get beFirstToPost => 'Be the first to post something!';

  @override
  String get createAPost => 'Create a Post';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get post => 'Post';

  @override
  String get discover => 'Discover';

  @override
  String get searchBooksAuthors => 'Search content and authors';

  @override
  String get searchHint => 'Search content, authors...';

  @override
  String get suggestedBooks => 'Suggested Content';

  @override
  String get noSuggestedBooks => 'No suggested content found.';

  @override
  String noBooksFoundIn(String genre) {
    return 'No content found in $genre.';
  }

  @override
  String noResultsFor(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String get noResultsFound => 'No results found';

  @override
  String get searchUnavailable => 'Search is temporarily unavailable.';

  @override
  String get searchPartialResults =>
      'Some search sources could not be reached. Showing available results.';

  @override
  String get originalBooks => 'Original Content';

  @override
  String get moreBooks => 'More Content';

  @override
  String get profiles => 'Profiles';

  @override
  String get unknownAuthor => 'Unknown Author';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get bookNotFound => 'Content not found';

  @override
  String get editBook => 'Edit content';

  @override
  String get reportBook => 'Report content';

  @override
  String shareBookMessage(String title, String link) {
    return 'Read \"$title\" on Wreadom: $link';
  }

  @override
  String readsStat(String count) {
    return '$count reads';
  }

  @override
  String chaptersStat(String count) {
    return '$count chapters';
  }

  @override
  String get singleChapterStat => '1 chapter';

  @override
  String readingTimeMinutes(int count) {
    return '$count min read';
  }

  @override
  String readingTimeHours(int hours, int minutes) {
    return '$hours hr $minutes min read';
  }

  @override
  String readingTimeHoursOnly(int hours) {
    return '$hours hr read';
  }

  @override
  String compactReadingTimeMinutes(int count) {
    return '$count min';
  }

  @override
  String compactReadingTimeHours(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String compactReadingTimeHoursOnly(int hours) {
    return '${hours}h';
  }

  @override
  String publishedDateLabel(String date) {
    return 'Published: $date';
  }

  @override
  String get continueReading => 'Continue Reading';

  @override
  String get startReading => 'Start Reading';

  @override
  String get aboutThisBook => 'About this content';

  @override
  String defaultShareMessage(String title) {
    return 'I\'m reading \"$title\" on Wreadom. Check it out.';
  }

  @override
  String get shareToFeed => 'Share to feed';

  @override
  String get signInToShare => 'Sign in to share this content.';

  @override
  String get sendToChat => 'Send to chat';

  @override
  String get noRecentConversations => 'No recent conversations yet.';

  @override
  String get conversation => 'Conversation';

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get sentYouABook => 'sent you content.';

  @override
  String sentBookSnack(String title) {
    return 'Sent \"$title\".';
  }

  @override
  String get sharedToFeed => 'Shared to feed.';

  @override
  String get latestDiscussion => 'Latest review';

  @override
  String get showMore => 'Show more';

  @override
  String failedToLoadChats(String error) {
    return 'Failed to load chats: $error';
  }

  @override
  String get fetchingPublicDomain => 'Fetching public-domain text...';

  @override
  String get chaptersTitle => 'Chapters';

  @override
  String get viewChapterComments => 'View chapter comments';

  @override
  String get nextChapter => 'Next Chapter';

  @override
  String get shareChapter => 'Share Chapter';

  @override
  String get closeReader => 'Close Reader';

  @override
  String get internetArchivePreparation =>
      'Internet Archive content can take a moment to prepare.';

  @override
  String get viewPdf => 'View PDF';

  @override
  String get upvote => 'Upvote';

  @override
  String get downvote => 'Downvote';

  @override
  String get offline => 'Offline';

  @override
  String get readAloud => 'Read aloud';

  @override
  String get stop => 'Stop';

  @override
  String get stopReadingAloud => 'Stop reading aloud';

  @override
  String get readerSettings => 'Reader Settings';

  @override
  String get shareQuote => 'Share Quote';

  @override
  String get quoteAndComment => 'Quote & Comment';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreRomance => 'Romance';

  @override
  String get genreSciFi => 'Sci-Fi';

  @override
  String get genreMystery => 'Mystery';

  @override
  String get genreHorror => 'Horror';

  @override
  String get genreHistorical => 'History';

  @override
  String get genreAdventure => 'Adventure';

  @override
  String get genrePoetry => 'Poetry';

  @override
  String get genreClassic => 'Classic';

  @override
  String get genreSocial => 'Social';

  @override
  String get genreHistory => 'History';

  @override
  String get genreStories => 'Stories';

  @override
  String get genreCompetition => 'Wreadom Competition #1';

  @override
  String get genreOther => 'Other';

  @override
  String get genreBiography => 'Biography';

  @override
  String get genrePhilosophy => 'Philosophy';

  @override
  String get writer => 'Writer';

  @override
  String get messages => 'Messages';

  @override
  String get shelfCommunityClassics => 'Community Classics';

  @override
  String get shelfOriginals => 'Wreadom Originals';

  @override
  String get shelfTrending => 'Trending Works';

  @override
  String get shelfPopular => 'Popular Now';

  @override
  String get shelfRecentlyAdded => 'Recently Added';

  @override
  String get shelfSeries => 'Series';

  @override
  String get keepReading => 'Keep Reading';

  @override
  String get heroBannerSubtitle =>
      'Thousands of free content and original stories, curated for you.';

  @override
  String get exploreNow => 'Explore Now';

  @override
  String get dailyTopic => 'Agaaz Topics';

  @override
  String get agaazTopicInfoTitle => 'About Agaaz Topics';

  @override
  String get agaazTopicInfoBody =>
      'These topics are provided by the Agaaz Team. You can write on any of these topics and earn a participation certificate upon submission.\n\nExceptional entries may be selected by the Agaaz Team for \'Recreate\' – the creation of complementary content such as Instagram reels, audio narrations, posters, and other creative works. These recreations will be attached to your submission to help showcase and promote your story.\n\nYou can disable Recreate below if you do not want the Agaaz Team to create or attach any such complementary content to your story.';

  @override
  String get optOutComplementaryTitle => 'Opt out of complementary content';

  @override
  String get optOutComplementarySubtitle =>
      'Agaaz Team will not create or attach Reels, audio narrations, posters, etc. to your story.';

  @override
  String get recreateEnabled => 'Recreate is enabled';

  @override
  String get recreateDisabled => 'Recreate is disabled';

  @override
  String get enableRecreateTitle => 'Enable Recreate';

  @override
  String get enableRecreateSubtitle =>
      'Allow Agaaz Team to create Reels, audio narrations, posters, etc. for your story.';

  @override
  String get readMore => 'Read More';

  @override
  String get yourShelf => 'Your Shelf';

  @override
  String percentComplete(int percent) {
    return '$percent% complete';
  }

  @override
  String get readyToResume => 'Ready to resume';

  @override
  String chapterNumber(int number) {
    return 'Chapter $number';
  }

  @override
  String errorWithDetails(String message) {
    return 'Error: $message';
  }

  @override
  String get seeAll => 'See All';

  @override
  String get authorsToFollow => 'Authors to Follow';

  @override
  String get topRatedAuthors => 'Top Rated Authors';

  @override
  String get mostReadAuthors => 'Most Read Authors';

  @override
  String get mostPublishedAuthors => 'Most Published Authors';

  @override
  String get featuredWreadomAuthor => 'Featured Wreadom author.';

  @override
  String get authorSpotlight => 'Author Spotlight';

  @override
  String authorBooks(String author) {
    return '$author\'s content';
  }

  @override
  String couldNotLoad(String title) {
    return 'Could not load $title.';
  }

  @override
  String bookByAuthor(String title, String author) {
    return '$title by $author';
  }

  @override
  String failedToLoadWithError(String error) {
    return 'Failed to load: $error';
  }

  @override
  String get writeSomethingFirst => 'Please write something first';

  @override
  String get loginToPost => 'Please log in to post';

  @override
  String get postShared => 'Post shared';

  @override
  String get shareAnUpdate => 'Share an update';

  @override
  String get close => 'Close';

  @override
  String get postBtn => 'Post';

  @override
  String get postHint => 'What are you reading, writing or thinking?';

  @override
  String get answerQuestionHint =>
      'Answer this question, or remove it to share something else...';

  @override
  String get removeImage => 'Remove image';

  @override
  String get addImage => 'Add image';

  @override
  String get likedYourPost => 'liked your post.';

  @override
  String get deletePostTitle => 'Delete post?';

  @override
  String get deletePostContent => 'This will remove the post and its comments.';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get postDeleted => 'Post deleted';

  @override
  String couldNotDeletePost(String error) {
    return 'Could not delete post: $error';
  }

  @override
  String get editPost => 'Edit post';

  @override
  String get updateYourPost => 'Update your post';

  @override
  String get replaceImage => 'Replace image';

  @override
  String get save => 'Save';

  @override
  String get reportPost => 'Report Post';

  @override
  String get regarding => 'Regarding';

  @override
  String get unlikePost => 'Unlike post';

  @override
  String get likePost => 'Like post';

  @override
  String get showComments => 'Show comments';

  @override
  String get sharePost => 'Share post';

  @override
  String checkOutPostOnWreadom(String link) {
    return 'Check out this post on Wreadom: $link';
  }

  @override
  String get wreadomPost => 'Wreadom Post';

  @override
  String get repliedToYourComment => 'replied to your comment.';

  @override
  String get commentedOnYourPost => 'commented on your post.';

  @override
  String errorSubmittingComment(String error) {
    return 'Error submitting comment: $error';
  }

  @override
  String commentsCount(int count) {
    return 'Comments ($count)';
  }

  @override
  String get comments => 'Comments';

  @override
  String get commentsLoading => 'Comments...';

  @override
  String get noCommentsYet => 'No comments yet. Be the first!';

  @override
  String errorLoadingComments(String error) {
    return 'Error loading comments: $error';
  }

  @override
  String replyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String get addAReply => 'Add a reply...';

  @override
  String get addAComment => 'Add a comment...';

  @override
  String get editComment => 'Edit comment';

  @override
  String get editReply => 'Edit reply';

  @override
  String editFailed(String error) {
    return 'Edit failed: $error';
  }

  @override
  String get deleteCommentTitle => 'Delete Comment?';

  @override
  String get deleteReplyTitle => 'Delete Reply?';

  @override
  String get deleteActionUndone => 'This action cannot be undone.';

  @override
  String deleteFailed(String error) {
    return 'Delete failed: $error';
  }

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get edit => 'Edit';

  @override
  String get report => 'Report';

  @override
  String get reply => 'Reply';

  @override
  String get writeYourUpdate => 'Write your update';

  @override
  String get justNow => 'Just now';

  @override
  String daysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String minutesAgo(int count) {
    return '${count}m ago';
  }

  @override
  String get shareProfile => 'Share profile';

  @override
  String get menu => 'Menu';

  @override
  String readWithUserOnWreadom(String name, String link) {
    return 'Read with $name on Wreadom\n$link';
  }

  @override
  String get noBioYet => 'No bio yet.';

  @override
  String get averageRating => 'Average rating';

  @override
  String get totalReads => 'Total reads';

  @override
  String get booksPublished => 'Content published';

  @override
  String get dateJoined => 'Joined';

  @override
  String get activity => 'Activity';

  @override
  String get loadMore => 'Load more';

  @override
  String get themeDialogTitle => 'Theme';

  @override
  String get systemDefault => 'System';

  @override
  String get errorType => 'Issue type';

  @override
  String get whatWentWrong => 'What went wrong?';

  @override
  String get describeIssueHint => 'Describe the issue and what you were doing.';

  @override
  String get deviceLogsIncluded =>
      'Device info and recent app logs will be included.';

  @override
  String get viewCollectedLogs => 'View collected logs';

  @override
  String get submit => 'Submit';

  @override
  String get collectedLogs => 'Collected logs';

  @override
  String get noAppLogsYet => 'No app logs have been collected yet.';

  @override
  String get pleaseDescribeIssue => 'Please describe the issue.';

  @override
  String get mustBeLoggedInToSubmitIssues =>
      'You must be logged in to submit issues.';

  @override
  String get issueReportSubmitted => 'Issue report submitted.';

  @override
  String failedToSubmitIssueReport(String error) {
    return 'Failed to submit issue report: $error';
  }

  @override
  String get userNotFound => 'User not found';

  @override
  String penNameValue(String name) {
    return 'Pen name: $name';
  }

  @override
  String get privateAccountNotice =>
      'This account is private. Only basic profile info is visible.';

  @override
  String get followToSeeFullProfile =>
      'Follow this account to see their full profile.';

  @override
  String get books => 'Content';

  @override
  String get noPublishedBooksYet => 'No published content yet.';

  @override
  String failedToLoadBooks(String error) {
    return 'Failed to load content: $error';
  }

  @override
  String failedToLoadPosts(String error) {
    return 'Failed to load posts: $error';
  }

  @override
  String get noReadingHistoryYet => 'No reading history yet.';

  @override
  String errorLoadingHistory(String error) {
    return 'Error loading history: $error';
  }

  @override
  String get wreadomCreator => 'WREADOM CREATOR';

  @override
  String get officialLiteraryProfile =>
      'OFFICIAL LITERARY PROFILE - WREADOM.IN';

  @override
  String shareProfileSubject(String name) {
    return '$name on Wreadom';
  }

  @override
  String failedToPostReply(String error) {
    return 'Failed to post reply: $error';
  }

  @override
  String get shareAQuote => 'Share a quote';

  @override
  String get pleaseEnterQuote => 'Please enter a quote';

  @override
  String get quoteShared => 'Quote shared!';

  @override
  String failedToShareQuote(String error) {
    return 'Failed to share quote: $error';
  }

  @override
  String get enterQuoteHint => 'Enter the quote from the content...';

  @override
  String get addThoughtsOptional => 'Add your thoughts (optional)';

  @override
  String get postQuote => 'Post quote';

  @override
  String get pleaseSelectRating => 'Please select a rating';

  @override
  String get pleaseWriteShortReview => 'Please write a short review';

  @override
  String get pleaseLoginToReview => 'Please log in to review';

  @override
  String get reviewShared => 'Review shared!';

  @override
  String reviewTitle(String title) {
    return 'Review: $title';
  }

  @override
  String get reviewedBy => 'Reviewed by';

  @override
  String ratingOutOfFive(String rating) {
    return '$rating out of 5';
  }

  @override
  String get reviewHint => 'What did you think of this content?';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get mustBeLoggedInToReportContent =>
      'You must be logged in to report content.';

  @override
  String get reportSubmittedThanks =>
      'Thank you for your report. We will review it shortly.';

  @override
  String failedToSubmitReport(String error) {
    return 'Failed to submit report: $error';
  }

  @override
  String reportTarget(String targetType) {
    return 'Report $targetType';
  }

  @override
  String get whyReportContent => 'Why are you reporting this content?';

  @override
  String get additionalDetailsOptional => 'Additional details (optional)';

  @override
  String get submitReport => 'Submit report';

  @override
  String get reasonSpam => 'Spam';

  @override
  String get reasonOffensiveContent => 'Offensive content';

  @override
  String get reasonInappropriateLanguage => 'Inappropriate language';

  @override
  String get reasonHarassment => 'Harassment';

  @override
  String get reasonSpoiler => 'Spoiler without warning';

  @override
  String get reasonOther => 'Other';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get deleteChat => 'Delete chat';

  @override
  String get deleteChatTitle => 'Delete chat?';

  @override
  String get noConversationsYet =>
      'No conversations yet. Start from a user profile.';

  @override
  String get postNotFoundOrDeleted => 'Post not found or deleted';

  @override
  String get savedBooksTitle => 'Saved Content';

  @override
  String get noSavedOrDownloadedBooksYet =>
      'No saved or downloaded content yet.';

  @override
  String get dailyTopicNotFound => 'Agaaz topic not found.';

  @override
  String get participateNow => 'Participate now';

  @override
  String get noSubmissionsYet => 'No submissions received yet.';

  @override
  String get blockUser => 'Block user';

  @override
  String get messageHint => 'Message...';

  @override
  String get blockUserTitle => 'Block user?';

  @override
  String get block => 'Block';

  @override
  String get userBlocked => 'User blocked.';

  @override
  String get noRatings => 'No ratings';

  @override
  String get removeSavedBookTitle => 'Remove saved content?';

  @override
  String get removeSavedBookBody =>
      'The offline download will stay available unless you remove it separately.';

  @override
  String get unsave => 'Unsave';

  @override
  String get bookSaved => 'Content saved.';

  @override
  String get downloadSavedBookTitle => 'Download for offline reading?';

  @override
  String get downloadSavedBookBody =>
      'Keep this content available even when you are offline.';

  @override
  String get notNow => 'Not now';

  @override
  String get download => 'Download';

  @override
  String get keep => 'Keep';

  @override
  String get bookSavedDownloaded =>
      'Content saved and downloaded for offline reading.';

  @override
  String get published => 'Published';

  @override
  String get drafts => 'Drafts';

  @override
  String get reads => 'Reads';

  @override
  String get deleteDraftTitle => 'Delete draft?';

  @override
  String get deleteDraftBody => 'This draft will be deleted.';

  @override
  String get draftDeleted => 'Draft deleted.';

  @override
  String get deleteBook => 'Delete Book';

  @override
  String get deleteBookTitle => 'Delete this book?';

  @override
  String get deleteBookBody =>
      'This will delete the entire book and all of its chapters.';

  @override
  String get deleteBookFinalTitle => 'Delete this book permanently?';

  @override
  String get deleteBookFinalBody =>
      'This action cannot be undone. You will lose all chapters of this book and their comments. You can keep this book as a draft and publish it whenever you want.';

  @override
  String get keepDraft => 'Keep Draft';

  @override
  String get continueAction => 'Continue';

  @override
  String get bookDeleted => 'Book deleted.';

  @override
  String couldNotDeleteBook(String error) {
    return 'Could not delete book: $error';
  }

  @override
  String get removeCollabBeforeDelete =>
      'Remove collaboration before deleting this draft.';

  @override
  String get deleteConversationBody =>
      'This removes the conversation from your messages.';

  @override
  String failedToLoadSavedBooks(String error) {
    return 'Failed to load saved content: $error';
  }

  @override
  String failedToLoadPost(String error) {
    return 'Failed to load post: $error';
  }

  @override
  String failedToLoadComments(String error) {
    return 'Failed to load comments: $error';
  }

  @override
  String noFollowersYet(String title) {
    return 'No $title yet.';
  }

  @override
  String failedToLoadTitle(String title, String error) {
    return 'Failed to load $title: $error';
  }

  @override
  String get all => 'All';

  @override
  String get noNotificationsYet => 'No notifications yet';

  @override
  String get noMessageNotificationsYet => 'No message notifications yet';

  @override
  String get noPostNotificationsYet => 'No post notifications yet';

  @override
  String get noBookNotificationsYet => 'No content notifications yet';

  @override
  String get notificationContentFilter => 'Content';

  @override
  String get showLess => 'Show less';

  @override
  String saveFailed(String error) {
    return 'Save failed: $error';
  }

  @override
  String get writerDashboard => 'Writer Dashboard';

  @override
  String get socialStudio => 'Social Studio';

  @override
  String get socialStudioEyebrow => 'WREADOM PUBLISH';

  @override
  String get socialStudioDescription =>
      'Create book reels and prepare your manuscript for publishing.';

  @override
  String get socialStudioReels => 'Book reels';

  @override
  String get socialStudioManuscript => 'Publish-ready manuscript';

  @override
  String get socialStudioEligibilityTitle =>
      'Made for your published originals';

  @override
  String get socialStudioEligibilityBody =>
      'Sign in at Wreadom Publish to work with books you authored, published, and marked as original.';

  @override
  String get socialStudioWhatYouCanCreate => 'What you can create';

  @override
  String get socialStudioReelsTitle => 'Branded book reels';

  @override
  String get socialStudioReelsBody =>
      'Turn your cover, title, selected excerpts, and author profile into an MP4 reel.';

  @override
  String get socialStudioCarouselTitle => 'Carousels and slides';

  @override
  String get socialStudioCarouselBody =>
      'Export a complete image carousel or download individual promotional slides.';

  @override
  String get socialStudioCaptionTitle => 'Captions and hashtags';

  @override
  String get socialStudioCaptionBody =>
      'Generate ready-to-copy promotional captions and relevant hashtags for your book.';

  @override
  String get socialStudioPrintTitle => 'Print & Publish';

  @override
  String get socialStudioPrintBody =>
      'Prepare a publication-ready DOCX manuscript and download your book cover.';

  @override
  String get socialStudioHowItWorks => 'How it works';

  @override
  String get socialStudioStep1Title => 'Choose a published book';

  @override
  String get socialStudioStep1Body =>
      'Social Studio securely shows only your eligible published original works.';

  @override
  String get socialStudioStep2Title => 'Select and style excerpts';

  @override
  String get socialStudioStep2Body =>
      'Pick chapter text, arrange slides, choose backgrounds, and preview the result.';

  @override
  String get socialStudioStep3Title => 'Export and share';

  @override
  String get socialStudioStep3Body =>
      'Download reels, carousels, slides, captions, or your print-ready manuscript.';

  @override
  String get socialStudioInstagramTitle => 'Grow together on Instagram';

  @override
  String get socialStudioInstagramBody =>
      'After publishing your reel or post, invite @wreadom.in as a collaborator to help showcase your work.';

  @override
  String get openSocialStudio => 'Open Social Studio';

  @override
  String get couldNotOpenSocialStudio => 'Could not open Social Studio.';

  @override
  String get createContent => 'Create Content';

  @override
  String get noPublishedStoriesYet => 'No published stories yet';

  @override
  String get noDraftsYet => 'No drafts yet';

  @override
  String get draft => 'Draft';

  @override
  String get lastUpdate => 'Last update';

  @override
  String get publishedOn => 'Published';

  @override
  String get editStory => 'Edit story';

  @override
  String get collaboration => 'Collaboration';

  @override
  String get collab => 'Collab';

  @override
  String get collabAcceptedDescription =>
      'Accepted collaboration. Both authors can edit this content.';

  @override
  String get collabPendingDescription =>
      'Request pending. The co-author can preview and respond.';

  @override
  String get collabInviteDescription =>
      'Invite one followed author to co-write this content.';

  @override
  String get collabLoadAuthorsFailed => 'Could not load followed authors.';

  @override
  String get collabFollowAuthorFirst =>
      'Follow an author first to invite them.';

  @override
  String get collabEditWarning =>
      'The co-author will be able to edit this content, remove chapters, and draft or unpublish the content.';

  @override
  String get collabBookInfo =>
      'This content is a collaboration. Both authors can write and edit it.';

  @override
  String get selectCoAuthorBeforeSaving =>
      'Select a co-author before saving collaboration.';

  @override
  String get coAuthor => 'Co-author';

  @override
  String get wantsToCollaborate => 'wants to collaborate with you.';

  @override
  String get removedYouAsCoAuthor => 'removed you as co-author.';

  @override
  String get removedThemselfAsCoAuthor => 'removed themselves as co-author.';

  @override
  String couldNotDeleteDraft(String error) {
    return 'Could not delete draft: $error';
  }

  @override
  String get welcomeBackComma => 'Welcome back,';

  @override
  String get aboutThisTopic => 'About this topic';

  @override
  String get submissionsReceived => 'Submissions received';

  @override
  String failedToLoadTopic(String error) {
    return 'Failed to load topic: $error';
  }

  @override
  String writeOnDailyTopic(String topic, String link) {
    return 'Write on \"$topic\" on Wreadom: $link';
  }

  @override
  String failedToLoadSubmissions(String error) {
    return 'Failed to load submissions: $error';
  }

  @override
  String get cannotSendMessages =>
      'You can\'t send messages in this conversation.';

  @override
  String get oneMessageAllowed =>
      'Only one message allowed unless the recipient replies.';

  @override
  String get blockUserBody =>
      'They will no longer be able to send messages in this conversation.';

  @override
  String get sentYouAMessage => 'sent you a message.';

  @override
  String get sentYouBook => 'sent you content.';

  @override
  String get targetComment => 'Target comment';

  @override
  String get fromNotifications => 'from notifications';

  @override
  String get removeReadingHistoryTitle => 'Remove from read history?';

  @override
  String get removeReadingHistoryBody =>
      'This only removes the content from your read history.';

  @override
  String get gotIt => 'I got it';

  @override
  String get swipeHintBookComments =>
      'Swipe comments left or right to reveal actions.';

  @override
  String get swipeHintMessages =>
      'Swipe message rows to reveal available actions.';

  @override
  String get sentMessage => 'Message sent';

  @override
  String get viewComments => 'View Comments';

  @override
  String get writeReview => 'Write Review';

  @override
  String get deleteChapter => 'Delete chapter';

  @override
  String get deleteChapterTitle => 'Delete chapter?';

  @override
  String get versionHistory => 'Version history';

  @override
  String versionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versions',
      one: '1 version',
    );
    return '$_temp0';
  }

  @override
  String get currentVersion => 'Current version';

  @override
  String previousVersion(int number) {
    return 'Version #$number';
  }

  @override
  String get restoreVersion => 'Restore';

  @override
  String get restoreVersionTitle => 'Restore this version?';

  @override
  String get restoreVersionConfirm =>
      'Current content will be saved as a new version before this version is restored.';

  @override
  String get noChapterVersionsYet => 'No previous versions yet.';

  @override
  String get versionHistoryHelp =>
      'Versions are created automatically after significant changes or about every 5 minutes. The last 10 versions are kept.';

  @override
  String get unknownTime => 'Unknown time';

  @override
  String get unsavedChanges => 'Unsaved changes';

  @override
  String get draftSaved => 'Draft saved';

  @override
  String get noSavedBooksYet => 'No saved content yet.';

  @override
  String get noDownloadedBooksYet => 'No downloaded content yet.';

  @override
  String failedToLoadDownloadedBooks(String error) {
    return 'Failed to load downloaded content: $error';
  }

  @override
  String downloadedOn(String date) {
    return 'Downloaded $date';
  }

  @override
  String get removeDownloadedBookTitle => 'Remove download?';

  @override
  String removeDownloadedBookBody(String title) {
    return 'Remove \"$title\" from offline storage.';
  }

  @override
  String get downloadRemoved => 'Download removed.';

  @override
  String get onboardingWelcomeTitle => 'Welcome to Wreadom';

  @override
  String get onboardingWelcomeTagline => 'Where every voice has a story.';

  @override
  String get onboardingWelcomeBody =>
      'Read unforgettable books, publish your own work, and connect with a community built for modern bibliophiles and aspiring authors.';

  @override
  String get onboardingWelcomeBulletRead =>
      'Find new worlds to read and listen to.';

  @override
  String get onboardingWelcomeBulletWrite =>
      'Turn drafts into published stories.';

  @override
  String get onboardingWelcomeBulletConnect =>
      'Meet readers, writers, and collaborators.';

  @override
  String get onboardingReadersTitle => 'For readers';

  @override
  String get onboardingReadersBody =>
      'Discover originals, classics, Internet Archive books, and fresh posts from the writers you follow.';

  @override
  String get onboardingReadersBulletDiscover =>
      'Browse books, categories, trending works, and personalized feeds.';

  @override
  String get onboardingReadersBulletListen =>
      'Use text-to-speech to listen when you are on the go.';

  @override
  String get onboardingReadersBulletOffline =>
      'Save books, bookmarks, and reading progress for offline moments.';

  @override
  String get onboardingReadersBulletVoice =>
      'Leave audio comments when typing is not enough.';

  @override
  String get onboardingAuthorsTitle => 'For authors';

  @override
  String get onboardingAuthorsBody =>
      'Move from blank page to published author with tools made for writing, planning, and growing an audience.';

  @override
  String get onboardingAuthorsBulletTools =>
      'Draft in Writer Pad with rich writing tools.';

  @override
  String get onboardingAuthorsBulletCollab =>
      'Invite co-authors and build stories together.';

  @override
  String get onboardingAuthorsBulletInspiration =>
      'Use daily topics, prompts, and competitions for fresh momentum.';

  @override
  String get onboardingAuthorsBulletDashboard =>
      'Track published works and reader growth from the writer dashboard.';

  @override
  String get onboardingCommunityTitle => 'Join the conversation';

  @override
  String get onboardingCommunityBody =>
      'React to stories, share your thoughts, and build real connections around the books and creators you love.';

  @override
  String get onboardingCommunityBulletReact =>
      'Like, comment, share, and reply in the community feed.';

  @override
  String get onboardingCommunityBulletFollow =>
      'Follow favorite authors and get updates when they publish.';

  @override
  String get onboardingCommunityBulletMessage =>
      'Send private messages to readers, writers, and collaborators.';

  @override
  String get noPostsYetStartSharing =>
      'No posts yet.\nStart sharing your reading journey!';

  @override
  String get changeProfilePicture => 'Change profile picture';

  @override
  String get changeCoverPicture => 'Change cover picture';

  @override
  String get profilePictureUpdated => 'Profile picture updated.';

  @override
  String get coverPictureUpdated => 'Cover picture updated.';

  @override
  String couldNotUpdatePicture(String error) {
    return 'Could not update picture: $error';
  }

  @override
  String get writerWritingEditor => 'Writing Editor';

  @override
  String get writerContentDetails => 'Content Details';

  @override
  String get writerSaving => 'Saving...';

  @override
  String get writerConvertToDraft => 'Convert to Draft';

  @override
  String get writerDraft => 'Draft';

  @override
  String get writerNext => 'Next';

  @override
  String get writerPublish => 'Publish';

  @override
  String get postToFeed => 'Post to Feed';

  @override
  String get printBook => 'Print';

  @override
  String get couldNotOpenPrintPage => 'Could not open the print page.';

  @override
  String writerChapterTitleHint(int number) {
    return 'Chapter $number title';
  }

  @override
  String get writerChapters => 'Chapters';

  @override
  String get writerStartWriting => 'Start writing...';

  @override
  String get writerContentIdentity => 'Content identity';

  @override
  String get title => 'Title';

  @override
  String get synopsis => 'Synopsis';

  @override
  String get writerTitleHint => 'Give your work a title';

  @override
  String get writerSynopsisHint => 'A short pitch for readers';

  @override
  String get writerCoverOptional => 'Cover (optional)';

  @override
  String get writerUploading => 'Uploading...';

  @override
  String get writerUploadCover => 'Upload cover';

  @override
  String get remove => 'Remove';

  @override
  String get writerDiscovery => 'Discovery';

  @override
  String get contentType => 'Content type';

  @override
  String get contentTypeStory => 'Story';

  @override
  String get contentTypePoem => 'Poem';

  @override
  String get contentTypeArticle => 'Article';

  @override
  String get category => 'Category';

  @override
  String get topicsOptional => 'Topics (optional)';

  @override
  String get topicsHint => 'Type a topic';

  @override
  String get publishContent => 'Publish Content';

  @override
  String get saveDraft => 'Save Draft';

  @override
  String get insertImage => 'Image';

  @override
  String get insertMedia => 'Media';

  @override
  String get aiEdit => 'Edit with AI';

  @override
  String get couldNotOpenChatGpt => 'Could not open ChatGPT.';

  @override
  String get aiPromptCopiedForChatGpt =>
      'Prompt and text copied. Paste it in ChatGPT.';

  @override
  String get aiPromptCopiedButCouldNotOpenChatGpt =>
      'Prompt and text copied, but ChatGPT could not be opened.';

  @override
  String get aiEditDialogTitle => 'Text copied';

  @override
  String get aiEditDialogBody =>
      'Your text and editing instructions are copied. Choose an AI app, then paste to edit this text.';

  @override
  String aiPromptCopiedForAiApp(String appName) {
    return 'Text copied. Paste it in $appName to edit.';
  }

  @override
  String aiPromptCopiedButCouldNotOpenAiApp(String appName) {
    return 'Text copied, but $appName could not be opened.';
  }

  @override
  String get deleteChapterBody => 'This removes the chapter from this draft.';

  @override
  String get signInBeforeUploadingImages => 'Sign in before uploading images.';

  @override
  String get imageInserted => 'Image inserted.';

  @override
  String couldNotUploadImage(String error) {
    return 'Could not upload image: $error';
  }

  @override
  String get signInBeforeUploadingCover => 'Sign in before uploading a cover.';

  @override
  String get coverUploaded => 'Cover uploaded.';

  @override
  String couldNotUploadCover(String error) {
    return 'Could not upload cover: $error';
  }

  @override
  String get writerMediaUrlLabel => 'YouTube, Instagram, or Spotify URL';

  @override
  String get insert => 'Insert';

  @override
  String get unsupportedLinksInsertedAsPlainText =>
      'Unsupported links are inserted as plain text.';

  @override
  String get addTitleBeforeSaving => 'Add a title before saving.';

  @override
  String get writerPublishing => 'Publishing...';

  @override
  String get writerSavingDraft => 'Saving draft...';

  @override
  String get writerPublishedStatus => 'Published';

  @override
  String get storyPublished => 'Story published.';

  @override
  String couldNotSave(String error) {
    return 'Could not save: $error';
  }

  @override
  String get savedOnDevice => 'Saved on device';

  @override
  String get hiddenChapter => 'Hidden';

  @override
  String get hideChapter => 'Hide chapter';

  @override
  String get showChapter => 'Show chapter';

  @override
  String get keepOneChapterVisible =>
      'A published book must keep at least one chapter visible.';

  @override
  String get discard => 'Discard';

  @override
  String get couldNotSaveBeforeExit =>
      'Your changes could not be saved. Please try again before leaving.';

  @override
  String get exitSaveFailedTitle => 'Save failed';

  @override
  String get exitSaveFailedBody =>
      'Your latest changes could not be saved online. You can try saving again or exit without saving.';

  @override
  String get saveAgain => 'Save again';

  @override
  String get exitWithoutSaving => 'Exit without saving';

  @override
  String get localSaveFailed => 'Local save failed';

  @override
  String get follow => 'Follow';

  @override
  String get unfollow => 'Unfollow';

  @override
  String get signInToContinueAction => 'Sign in to continue.';

  @override
  String followActionFailed(String error) {
    return 'Could not update follow: $error';
  }

  @override
  String get startedFollowingYou => 'started following you.';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get skip => 'Skip';

  @override
  String get done => 'Done';

  @override
  String get open => 'Open';

  @override
  String get chapterOverview => 'Chapter overview';

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapters',
      one: '1 chapter',
    );
    return '$_temp0';
  }

  @override
  String get addNewChapter => 'Add new chapter';

  @override
  String get importFromDrafts => 'Import from drafts';

  @override
  String importSelectedDrafts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count drafts',
      one: 'Import 1 draft',
    );
    return '$_temp0';
  }

  @override
  String get noSingleChapterDraftsToImport =>
      'No single-chapter drafts to import.';

  @override
  String draftsImportedAsChapters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count drafts imported as chapters.',
      one: 'Draft imported as a chapter.',
    );
    return '$_temp0';
  }

  @override
  String couldNotImportDrafts(String error) {
    return 'Could not import drafts: $error';
  }

  @override
  String get moveChapterToDraftsTitle => 'Move chapter to drafts?';

  @override
  String get moveChapterToDraftsBody =>
      'This removes the chapter from this content and saves it as a single-chapter draft. Comments on this chapter will move with it.';

  @override
  String get moveToDrafts => 'Move to drafts';

  @override
  String get deleteChapterMoveBody =>
      'This chapter will be removed from this content and moved to drafts as a single-chapter draft. Its comments will move with it.';

  @override
  String get chapterMovedToDrafts => 'Chapter moved to drafts.';

  @override
  String couldNotMoveChapterToDrafts(String error) {
    return 'Could not move chapter to drafts: $error';
  }

  @override
  String get noContentYet => 'No content yet';

  @override
  String get editing => 'Editing';

  @override
  String wordCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count words',
      one: '1 word',
    );
    return '$_temp0';
  }

  @override
  String get writerSaveFailed => 'Save failed';

  @override
  String get untitledStory => 'Untitled content';

  @override
  String publishedBookNotification(String title) {
    return 'published \"$title\".';
  }

  @override
  String publishedChapterNotification(
    String chapterTitle,
    String contentTitle,
  ) {
    return 'published chapter \"$chapterTitle\" to \"$contentTitle\".';
  }

  @override
  String get repliedToYourBookComment => 'replied to your content comment.';

  @override
  String repliedToContentReviewNotification(String title) {
    return 'replied to your review on \"$title\".';
  }

  @override
  String get commentedOnYourContent => 'commented on your content.';

  @override
  String commentedOnContentNotification(String title) {
    return 'commented on \"$title\".';
  }

  @override
  String get reviewedYourBook => 'reviewed your content.';

  @override
  String reviewedContentNotification(String title) {
    return 'reviewed \"$title\".';
  }

  @override
  String reviewedChapterNotification(String chapterTitle, String contentTitle) {
    return 'reviewed \"$chapterTitle\" of \"$contentTitle\".';
  }

  @override
  String get updatedReviewOnYourBook => 'updated a review on your content.';

  @override
  String get authorsCannotReviewOwnBook =>
      'Authors cannot review their own content.';

  @override
  String get feedTypePost => 'Post';

  @override
  String get feedTypeComment => 'Comment';

  @override
  String get feedTypeQuote => 'Quote';

  @override
  String get feedTypeReview => 'Review';

  @override
  String get feedTypeTestimony => 'Testimony';

  @override
  String get feedTypeAll => 'All';

  @override
  String get feedTypeQuestion => 'Question';

  @override
  String get noRatingsYet => 'No ratings yet';

  @override
  String ratingMetric(String rating) {
    return '$rating rating';
  }

  @override
  String readsMetric(String count) {
    return '$count reads';
  }

  @override
  String worksMetric(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count works',
      one: '1 work',
    );
    return '$_temp0';
  }

  @override
  String get helpTitle => 'Help & Support';

  @override
  String get helpSearchHint => 'Search for help topics...';

  @override
  String get helpCategoryReading => 'Reading';

  @override
  String get helpCategoryWriting => 'Writing';

  @override
  String get helpCategoryDiscovery => 'Discovery';

  @override
  String get helpCategoryCommunity => 'Community';

  @override
  String get helpCategoryAccount => 'Account';

  @override
  String get helpCategoryCollaboration => 'Collaboration';

  @override
  String get faqCustomizeReaderQ => 'How do I customize the reader?';

  @override
  String get faqCustomizeReaderA =>
      'Open any content and tap the \'Aa\' icon in the top toolbar. You can change the font size, switch between Serif and Sans fonts, and choose a theme (Light, Sepia, or Dark).';

  @override
  String get faqOfflineReadingQ => 'Can I read content offline?';

  @override
  String get faqOfflineReadingA =>
      'Yes! Tap the download icon on the content details page. Once downloaded, you can access it from your \'Saved\' tab even without an internet connection.';

  @override
  String get faqBookmarksQ => 'How do bookmarks work?';

  @override
  String get faqBookmarksA =>
      'Wreadom automatically saves your progress as you read. To manually mark a specific spot, tap the bookmark icon in the reader\'s top toolbar.';

  @override
  String get faqQuoteCommentQ => 'What is \'Quote & Comment\'?';

  @override
  String get faqQuoteCommentA =>
      'Highlight any text in content to see the selection menu. You can \'Quote & Comment\' to share your thoughts on a specific passage with the community.';

  @override
  String get faqStartStoryQ => 'How do I start a new story?';

  @override
  String get faqStartStoryA =>
      'Go to the \'Writer Dashboard\' from your profile menu and tap the \'Add\' icon. This will open the Writer Pad where you can start drafting your first chapter.';

  @override
  String get faqAutoSaveQ => 'Is there an auto-save feature?';

  @override
  String get faqAutoSaveA =>
      'Yes, the Writer Pad automatically saves your drafts every 10 seconds. You can see the \'Last Saved\' status at the top of the editor. Chapter version history also keeps meaningful previous versions so you can review or restore earlier writing.';

  @override
  String get faqPublishWorkQ => 'How do I publish my work?';

  @override
  String get faqPublishWorkA =>
      'Once your story is ready, tap \'Publish\' in the Writer Pad. You\'ll be asked to provide a title, synopsis, and relevant topics before it goes live for the community.';

  @override
  String get faqOrganizeChaptersQ => 'Can I organize chapters?';

  @override
  String get faqOrganizeChaptersA =>
      'Absolutely! Use the chapter menu (list icon) in the editor to add new chapters, switch between them, reorder your story structure, move a chapter out as a single-chapter draft, or import eligible drafts back into a book.';

  @override
  String get faqCollaborationQ => 'How do collaborations work?';

  @override
  String get faqCollaborationA =>
      'In the Writer Pad, enable Collaboration and choose a user you follow as a co-author. They receive a request, and once accepted, both authors can edit the content and appear together on the content page.';

  @override
  String get faqFindBooksQ => 'How do I find new content?';

  @override
  String get faqFindBooksA =>
      'Use the \'Discover\' tab to browse by trending genres like Fantasy, Romance, and Sci-Fi. You can also search specifically for titles or authors.';

  @override
  String get faqOriginalsQ => 'What are \'Originals\'?';

  @override
  String get faqOriginalsA =>
      'Originals are stories written and published directly by authors within the Wreadom community.';

  @override
  String get faqInternetArchiveQ => 'What is the Internet Archive integration?';

  @override
  String get faqInternetArchiveA =>
      'Wreadom connects to the Internet Archive to give you access to millions of classic books and public domain works alongside community originals.';

  @override
  String get faqDailyTopicQ => 'What are Agaaz Topics?';

  @override
  String get faqDailyTopicA =>
      'Agaaz Topics are writing prompts from the Agaaz Team. Tap the banner on the Home feed to participate and see what others are sharing.';

  @override
  String get faqFollowAuthorQ => 'How do I follow an author?';

  @override
  String get faqFollowAuthorA =>
      'Tap on an author\'s name or avatar to visit their public profile, then tap \'Follow\' to see their latest posts and story updates in your feed.';

  @override
  String get faqMessagingQ => 'Can I message other users?';

  @override
  String get faqMessagingA =>
      'Yes, you can start direct conversations with other users. Visit their profile or use the \'Messages\' icon on your navigation bar to manage chats, share content, and reply to message requests.';

  @override
  String get faqChangeThemeQ => 'How do I change the app theme?';

  @override
  String get faqChangeThemeA =>
      'Go to Profile -> Menu (top-right) -> Theme. You can choose between Light, Dark, or System default modes.';

  @override
  String get faqUpdateProfileQ => 'How do I update my profile?';

  @override
  String get faqUpdateProfileA =>
      'In the \'Edit Profile\' section of your settings, you can update your display name, pen name, and bio.';

  @override
  String get faqNotificationsQ => 'Where are my notifications?';

  @override
  String get faqNotificationsA =>
      'Tap the bell icon on the home screen or profile to see updates about likes, comments, replies, audio reviews, new followers, messages, and published content.';

  @override
  String get faqChangeLanguageQ => 'How do I change the app language?';

  @override
  String get faqChangeLanguageA =>
      'Go to Settings -> Language to switch between English and Hindi.';

  @override
  String get faqWhatAreReadsQ => 'What are \'Reads\'?';

  @override
  String get faqWhatAreReadsA =>
      'Reads indicate how many times a story has been viewed. It updates automatically as the community explores your work.';

  @override
  String get faqTapToSeekQ => 'How does tap-to-seek work in Read Aloud?';

  @override
  String get faqTapToSeekA =>
      'While \'Read Aloud\' is active, tap any paragraph to jump the voice directly to that section. On supported devices, the TTS player can also stay available from the notification bar so you can pause, resume, or stop listening outside the reader.';

  @override
  String get faqShareQuoteImageQ => 'Can I share quotes as images?';

  @override
  String get faqShareQuoteImageA =>
      'Yes! Highlight any text and choose \'Share Quote\' to create a beautiful, shareable image of that passage.';

  @override
  String get faqReportContentQ => 'How do I report inappropriate content?';

  @override
  String get faqReportContentA =>
      'Tap the three-dot menu on any post, comment, or content and select \'Report\'. Our team will review it promptly.';

  @override
  String get faqPinUnpinQ => 'Can I pin my favorite comments?';

  @override
  String get faqPinUnpinA =>
      'Yes! If you are the author of a post, you can pin a comment to the top of the review by tapping the \'Pin\' option in its menu.';

  @override
  String get faqMessagingRulesQ => 'Are there rules for messaging?';

  @override
  String get faqMessagingRulesA =>
      'To prevent spam, you can only send one message to a new contact. Once they reply, you can chat freely.';

  @override
  String get faqDailyTopicsParticipationQ =>
      'How do I participate in Agaaz Topics?';

  @override
  String get faqDailyTopicsParticipationA =>
      'Tap the Agaaz Topics banner on your home feed. You can read submissions or add your own response to the prompt.';

  @override
  String get faqFeedUpdatesQ => 'What shows up in my Feed?';

  @override
  String get faqFeedUpdatesA =>
      'Your Feed is a personalized stream of updates from authors you follow, including new posts, text and audio reviews, replies, and story chapters.';

  @override
  String get faqMultiChapterWriterQ => 'Can I write multiple chapters at once?';

  @override
  String get faqMultiChapterWriterA =>
      'Yes! In the Writer Pad, use the chapters list to create multiple segments of your story. You can save them all as a single draft before publishing.';

  @override
  String get faqProfilePicturesQ =>
      'How do I update my profile and cover images?';

  @override
  String get faqProfilePicturesA =>
      'Visit your profile and tap on the camera icons on your avatar or cover photo to upload new images from your device.';

  @override
  String get stillNeedHelp => 'Still need help?';

  @override
  String get communitySupportAssist => 'Our community team is here to assist.';

  @override
  String get shareReviewAppTitle => 'Share & Review Wreadom';

  @override
  String get shareReviewAppBody =>
      'Enjoying Wreadom? Help us grow by sharing it with others or rating us on the Play Store!';

  @override
  String get shareAppLink => 'Share link';

  @override
  String get rateReviewApp => 'Rate & review';

  @override
  String get copyAppLink => 'Copy app link';

  @override
  String get appLinkCopied => 'App link copied to clipboard!';

  @override
  String shareAppMessage(String link) {
    return 'Read and listen to thousands of stories on Wreadom. Download now: $link';
  }

  @override
  String get contactUs => 'Contact Us';

  @override
  String get emailSupport => 'Email support';

  @override
  String noHelpTopicsFound(String query) {
    return 'No help topics found for \"$query\"';
  }

  @override
  String get authInvalidCredentials =>
      'Check your email and password, then try again.';

  @override
  String get authUnauthorizedDomain =>
      'This domain is not authorized for sign-in. Please add it to your Firebase Console -> Authentication -> Settings -> Authorized domains.';

  @override
  String get authActionFailed =>
      'We could not complete the sign-in action. Please try again.';

  @override
  String get networkRequestFailed =>
      'Network connection failed. Please check your connection and try again.';

  @override
  String get tooManyRequests =>
      'Too many attempts. Please wait a moment and try again.';

  @override
  String get permissionDeniedMessage =>
      'You do not have permission to do that.';

  @override
  String get failedToLoadProfileSettings => 'Could not load profile settings.';

  @override
  String get notificationPreferences => 'Notification preferences';

  @override
  String get notificationMessages => 'Direct messages';

  @override
  String get notificationGroupMessages => 'Group messages';

  @override
  String get notificationComments => 'Comments and reviews';

  @override
  String get notificationReplies => 'Replies';

  @override
  String get notificationFollowers => 'New followers';

  @override
  String get notificationTestimonials => 'Testimonials';

  @override
  String get notificationLikes => 'Likes';

  @override
  String get notificationFollowedAuthorPosts => 'Followed author posts';

  @override
  String get notificationNewCreations => 'New creations and chapters';

  @override
  String get notificationGroupConversations => 'Conversations';

  @override
  String get notificationGroupResponses => 'Responses';

  @override
  String get notificationGroupCommunity => 'Community';

  @override
  String get notificationGroupCreations => 'Creations';

  @override
  String get appUpdateAvailable => 'A new Wreadom update is available.';

  @override
  String get updateAction => 'Update';

  @override
  String get updateApp => 'Update App';

  @override
  String latestBuild(int buildNumber) {
    return 'Latest build $buildNumber';
  }

  @override
  String get invalidUpdateLink => 'Update link is not valid.';

  @override
  String get couldNotOpenUpdateLink => 'Could not open update link.';

  @override
  String get collaborationRequestTitle => 'Collaboration request';

  @override
  String get collaborationRequestUnavailable =>
      'This request is no longer available.';

  @override
  String collaborationRequestMessage(String authorName) {
    return '$authorName wants to collaborate with you.';
  }

  @override
  String get draftPreview => 'Draft preview';

  @override
  String get decline => 'Decline';

  @override
  String get accept => 'Accept';

  @override
  String get openBook => 'Open content';

  @override
  String get collaborationAccepted => 'Collaboration accepted.';

  @override
  String get collaborationDeclined => 'Collaboration declined.';

  @override
  String get couldNotUpdateCollaborationRequest =>
      'Could not update the request. Please try again.';

  @override
  String get certificateUnavailableTitle => 'Certificate unavailable';

  @override
  String get certificateUnavailableBody =>
      'Certificates are not available in this app version yet.';

  @override
  String get competitionUnavailableTitle => 'Competition unavailable';

  @override
  String get certificateDateLabel => 'DATE';

  @override
  String get certificateTitle => 'CERTIFICATE';

  @override
  String get certificateParticipationSubtitle => 'OF PARTICIPATION';

  @override
  String get certificateCertifyThat => 'This is to certify that';

  @override
  String get certificateParticipatedIn =>
      'has successfully participated in the';

  @override
  String get certificateAppreciationQuote =>
      '\"We appreciate your participation and your contribution to the spirit of literature through your writing.\"';

  @override
  String get certificateAgaazAdmin => 'Agaaz Admin';

  @override
  String get certificateWreadomAdmin => 'Wreadom Admin';

  @override
  String get certificateDefaultParticipant => 'User';

  @override
  String get competitionUnavailableBody =>
      'Competitions are not available in this app version yet.';

  @override
  String get readAloudFailed => 'Read aloud failed. Please try again.';

  @override
  String get noReadableTextSelected => 'No readable text selected.';

  @override
  String get noReadableTextInChapter => 'No readable text in this chapter.';

  @override
  String stopReadingBlock(int current, int total) {
    return 'Stop (block $current/$total)';
  }

  @override
  String fontSizeValue(String size) {
    return 'Font size: $size';
  }

  @override
  String get sepia => 'Sepia';

  @override
  String get hapticFeedback => 'Haptic feedback';

  @override
  String get hapticFeedbackSubtitle => 'Vibrate on likes, shares, and actions';

  @override
  String get disableAnimations => 'Disable animations';

  @override
  String get disableAnimationsSubtitle =>
      'Reduces transitions and visual effects for low-power devices';

  @override
  String get disableAnimationsSubtitleDisabled =>
      'Animations reduced for performance. Turn OFF to enable rich visual effects.';

  @override
  String get disableAnimationsSubtitleEnabled =>
      'Turn ON to speed up performance and fast experience on low power devices.';

  @override
  String get lowPowerAutoDisabledNotice =>
      'Animations were automatically reduced for smoother speed. You can turn them back on in Profile settings anytime.';

  @override
  String get openSettings => 'Settings';

  @override
  String get resendSuccess => 'Verification email resent successfully.';

  @override
  String get verificationFailed =>
      'Verification failed. Please check your email and try again.';

  @override
  String get emailVerificationTitle => 'Verify your email';

  @override
  String get emailVerificationDesc => 'We\'ve sent a verification link to';

  @override
  String get emailVerificationInstruction =>
      'Please check your inbox (and spam folder) and click the link to verify your account.';

  @override
  String get checkVerificationStatus => 'Check Verification Status';

  @override
  String resendCooldown(int seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String get resendVerification => 'Resend Verification';

  @override
  String get appUpdateChecking => 'Checking for updates...';

  @override
  String get appUpdateNoUpdateFound => 'No updates found.';

  @override
  String get notificationDailyTopics => 'Daily writing prompts';

  @override
  String get notificationRecommendedContent => 'Recommended content for you';

  @override
  String get notificationGroupDiscovery => 'Discovery notifications';

  @override
  String get leaf => 'Leaf';

  @override
  String get addLeaf => 'Add Leaf';

  @override
  String get leafNote => 'Note';

  @override
  String get leafQuestion => 'Question';

  @override
  String get leafImage => 'Image';

  @override
  String get leafLink => 'Link';

  @override
  String get leafAudio => 'Audio';

  @override
  String get booksWithLeaves => 'Books with Leaves';

  @override
  String get contentOnAgaazTopics => 'Content on Agaaz Topics';

  @override
  String get deleteLeaf => 'Delete Leaf';

  @override
  String get deleteLeafTitle => 'Delete Leaf?';

  @override
  String get deleteLeafBody => 'This removes the Leaf from the content.';

  @override
  String get leafAdded => 'Leaf added.';

  @override
  String get leafDeleted => 'Leaf deleted.';

  @override
  String leafMaxLimit(int count) {
    return 'This content can have up to $count Leaves.';
  }

  @override
  String leafUploadFailed(String error) {
    return 'Leaf upload failed: $error';
  }

  @override
  String get leafInvalidLink => 'This Leaf link is not supported.';

  @override
  String get answerLeafQuestion => 'Answer question';

  @override
  String get answers => 'Answers';

  @override
  String get startMessaging => 'Start a conversation with someone you follow';

  @override
  String get leafWriteNoteFirst => 'Write a note first.';

  @override
  String get leafWriteQuestionFirst => 'Write a question first.';

  @override
  String get leafChooseImage => 'Choose an image.';

  @override
  String get leafRecordAudioFirst => 'Record audio first.';

  @override
  String get copyContent => 'Copy content';

  @override
  String get chapterContentCopied => 'Chapter content copied.';

  @override
  String get couldNotCopyContent => 'Could not copy content.';

  @override
  String get createDraft => 'Create Draft Chapter';

  @override
  String get addToBook => 'Add to book';

  @override
  String get selectBookForDraft => 'Select a book';

  @override
  String get noPublishedBooksToAddDraft =>
      'Publish a book before adding this draft to one.';

  @override
  String get draftAddedToBook => 'Draft added to book.';

  @override
  String couldNotAddDraftToBook(String error) {
    return 'Could not add draft to book: $error';
  }

  @override
  String get adminDailyTopicsTitle => 'Agaaz Topics Admin';

  @override
  String get adminAccessRequired => 'Admin access required.';

  @override
  String get manageDailyTopics => 'Manage Agaaz Topics';

  @override
  String get newTopic => 'New Topic';

  @override
  String get editTopic => 'Edit Topic';

  @override
  String get topicName => 'Topic name';

  @override
  String get shortDescription => 'Short description';

  @override
  String get fullDescription => 'Full description';

  @override
  String get enabled => 'Enabled';

  @override
  String get cover => 'Cover';

  @override
  String get uploading => 'Uploading...';

  @override
  String get saveTopic => 'Save Topic';

  @override
  String get saving => 'Saving...';

  @override
  String get topicNameRequired => 'Topic name is required.';

  @override
  String get topicSaved => 'Topic saved.';

  @override
  String get deleteTopicTitle => 'Delete topic?';

  @override
  String deleteTopicBody(String topic) {
    return 'This removes \"$topic\" permanently.';
  }

  @override
  String get signInAgainToUploadImages => 'Sign in again to upload images.';

  @override
  String get untitledTopic => 'Untitled topic';

  @override
  String get noTopicsFound => 'No topics found.';

  @override
  String get loadMoreTopics => 'Load more topics';

  @override
  String get myContent => 'Content';

  @override
  String get seeMoreContent => 'See more content';

  @override
  String chapterReviewPromptTitle(String chapterTitle) {
    return 'What did you think of \"$chapterTitle\"?';
  }

  @override
  String chapterReviewPromptBody(String authorName) {
    return 'Your review will encourage $authorName to write more and grow.';
  }

  @override
  String get chapterReviewVoicePrompt =>
      'Rather say it aloud? Record a voice review.';

  @override
  String get chapterReviewPromptHint =>
      'Share your thoughts about this chapter';

  @override
  String get chapterReviewTextOrVoiceRequired =>
      'Write a few words or record a voice review to continue.';

  @override
  String get recordVoiceReview => 'Record voice review';

  @override
  String get stopRecording => 'Stop recording';

  @override
  String get cancelRecording => 'Cancel recording';

  @override
  String get deleteAudio => 'Delete audio';

  @override
  String get microphonePermissionRequired =>
      'Microphone permission is needed to record.';

  @override
  String recordingAudioDuration(String duration) {
    return 'Recording $duration';
  }

  @override
  String newAudioDuration(String duration) {
    return 'New audio $duration';
  }

  @override
  String audioReviewDuration(String duration) {
    return 'Audio review $duration';
  }

  @override
  String get shareReview => 'Share review';

  @override
  String get audioFileTooLarge => 'Audio file must be 10MB or smaller.';

  @override
  String audioUploadFailed(String error) {
    return 'Audio upload failed: $error';
  }

  @override
  String recordingVoiceNote(String duration) {
    return 'Recording voice note... $duration';
  }

  @override
  String get audioClipAttached => 'Audio clip attached';

  @override
  String audioClipDetails(String duration, String size) {
    return 'Duration: $duration • Size: $size';
  }

  @override
  String get audioCoverArt => 'Audio cover art';

  @override
  String get referBook => 'Refer book';

  @override
  String get customCover => 'Custom cover';

  @override
  String get customCoverArt => 'Custom cover art';

  @override
  String get usingBookCover => 'Using book cover';

  @override
  String get customUploadedImage => 'Custom uploaded image';

  @override
  String get previewAudio => 'Preview audio';

  @override
  String get recordAudio => 'Record audio';

  @override
  String get addAudio => 'Add audio';

  @override
  String get replaceAudio => 'Replace audio';

  @override
  String get removeAudio => 'Remove audio';

  @override
  String get uploadAudio => 'Upload audio';

  @override
  String get changeQuestion => 'Change question';

  @override
  String get answerQuestionAction => 'Answer question';

  @override
  String get feedFilterEmptyTitle => 'No posts found for this filter';

  @override
  String get feedFilterEmptyBody =>
      'Try loading more posts or choosing another filter.';

  @override
  String get postAudioHint => 'Say something about this audio.';

  @override
  String get loadingFile => 'Loading file...';

  @override
  String get uploadingAudio => 'Uploading audio...';

  @override
  String get audioPosts => 'Audio Posts';

  @override
  String get newAuthors => 'Popular Authors';

  @override
  String get dragRecordToSeek => 'Drag record to seek';

  @override
  String get completeVideoAdToUnlockChapter =>
      'Watch the complete video ad to unlock the chapter. Ads help keep this app free for you.';

  @override
  String get tapToAnswerQuestion => 'Tap to answer';

  @override
  String get yourRating => 'Your Rating:';

  @override
  String get send => 'Send';

  @override
  String get share => 'Share';

  @override
  String get shareExternally => 'Share Externally';

  @override
  String get shareImage => 'Share Image';

  @override
  String failedToShare(String error) {
    return 'Failed to share: $error';
  }

  @override
  String failedToShareToFeed(String error) {
    return 'Failed to share to feed: $error';
  }

  @override
  String get pleaseEnterMessage => 'Please enter a message to share';

  @override
  String get deleteLeafContent => 'This removes the Leaf from the book.';

  @override
  String get add => 'Add';

  @override
  String get viewAllAnswers => 'View all answers';

  @override
  String get viewAllAnswersInFeed => 'View all answers in feed';

  @override
  String get leaderboard => 'Leaderboard';

  @override
  String get readers => 'Readers';

  @override
  String get authors => 'Authors';

  @override
  String get totalAllTime => 'All time';

  @override
  String get daily => 'Daily';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get noRankingsPeriod => 'No rankings for this period yet.';

  @override
  String get startReadingAppear => 'Start reading to appear here!';

  @override
  String get aboutLeaderboardTiers => 'About Leaderboard & Tiers';

  @override
  String get publishChaptersPoints =>
      'Publishing Chapters: +50 Author Points per chapter.';

  @override
  String get receiveCommentsPoints =>
      'Receiving Comments: +5 Author Points per comment.';

  @override
  String get readBooksPoints => 'Reading Books: +10 Reader Points per chapter.';

  @override
  String get postCommentsPoints =>
      'Posting Comments: +2 Reader Points per post.';

  @override
  String get tracksCalculations => 'Tracks & Calculations';

  @override
  String get tracksExplanation =>
      'Your Author Points reflect your writing activity, and Reader Points measure your reading engagement. They progress independently.';

  @override
  String get periodsExplanation =>
      'Daily, Weekly, and Monthly leaderboards count points earned only in that specific time window. \'Total\' is your lifetime points.';

  @override
  String get tierProgressionLadder => 'Tier Progression Ladder';

  @override
  String ptsToNextTier(num points) {
    return '$points pts to next tier';
  }

  @override
  String get maxLevelReached => 'Max level reached ✨';

  @override
  String get viewFullLeaderboard => 'View Full Leaderboard';

  @override
  String get authorStatus => 'Author Status';

  @override
  String get readerStatus => 'Reader Status';

  @override
  String get tier1ReaderTitle => 'Beginner Reader';

  @override
  String get tier1AuthorTitle => 'Beginner Author';

  @override
  String get tier2ReaderTitle => 'Curious Reader';

  @override
  String get tier2AuthorTitle => 'Storyteller';

  @override
  String get tier3ReaderTitle => 'Word Enthusiast';

  @override
  String get tier3AuthorTitle => 'Wordsmith';

  @override
  String get tier4ReaderTitle => 'Story Lover';

  @override
  String get tier4AuthorTitle => 'Word Sage';

  @override
  String get tier5ReaderTitle => 'Literature Devotee';

  @override
  String get wreadomRankSystem => 'Wreadom Rank System';

  @override
  String get howToEarnPoints => 'How to Earn Points';

  @override
  String get tier5AuthorTitle => 'Master Wordsmith';

  @override
  String get tier6ReaderTitle => 'Grand Reader';

  @override
  String get tier6AuthorTitle => 'Grand Author';

  @override
  String get tier7ReaderTitle => 'Literary Connoisseur';

  @override
  String get tier7AuthorTitle => 'Literary Sage';

  @override
  String get tier8ReaderTitle => 'Emperor of Words';

  @override
  String get tier8AuthorTitle => 'Emperor of the Pen';

  @override
  String get you => 'YOU';

  @override
  String get authorRankLabel => 'Author rank';

  @override
  String get readerRankLabel => 'Reader rank';

  @override
  String get notRankedYet => 'Not ranked yet';

  @override
  String get pointsLabel => 'points';

  @override
  String get placeLabel => 'place';

  @override
  String get tierLabel => 'Tier';

  @override
  String get currentTierMessage => 'You are currently at this tier.';

  @override
  String get completedTierMessage => 'Completed tier';

  @override
  String get lockedTierMessage => 'Keep earning points to unlock this tier.';

  @override
  String get selectedProfile => 'Selected profile';

  @override
  String get leaderboardLoadError => 'Could not load the leaderboard.';

  @override
  String get retry => 'Retry';

  @override
  String get viewLeaderboard => 'View leaderboard';

  @override
  String get tierUpTitle => 'Tier unlocked!';

  @override
  String get tierUpBody => 'Your progress has reached a new tier.';

  @override
  String get authorPointsExplanation =>
      'Author can earn points when they publish content, readers read the content or get review on the content.';

  @override
  String get readerPointsExplanation =>
      'Reader can earn point by reading content and reviewing content.';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get moreActions => 'More actions';

  @override
  String get saveForLater => 'Save for later';

  @override
  String get copyLink => 'Copy link';

  @override
  String get linkCopied => 'Link copied.';

  @override
  String get contentUnsaved => 'Removed from saved content.';

  @override
  String downloadFailed(String error) {
    return 'Download failed: $error';
  }

  @override
  String get addToCollection => 'Add to collection';

  @override
  String get collections => 'Collections';

  @override
  String get newCollection => 'New';

  @override
  String get collection => 'Collection';

  @override
  String get authorsWorks => 'Author\'s works';

  @override
  String collectionBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
      zero: 'No books',
    );
    return '$_temp0';
  }

  @override
  String get shareCollection => 'Share collection';

  @override
  String get addBooks => 'Add books';

  @override
  String get deleteCollectionQuestion => 'Delete collection?';

  @override
  String get deleteCollectionWarning =>
      'This permanently removes the collection and its book list.';

  @override
  String get collectionNotFound => 'Collection not found.';

  @override
  String get collectionEmpty => 'This collection is empty.';

  @override
  String collectionLoadFailed(String error) {
    return 'Could not load collection: $error';
  }

  @override
  String collectionBooksLoadFailed(String error) {
    return 'Could not load books: $error';
  }

  @override
  String get createCollection => 'Create collection';

  @override
  String get editCollection => 'Edit collection';

  @override
  String get collectionName => 'Collection name';

  @override
  String get descriptionOptional => 'Description (optional)';

  @override
  String get create => 'Create';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get createNewCollection => 'Create new collection';

  @override
  String get saveSelection => 'Save selection';

  @override
  String get noCollectionsYet => 'You have no collections yet.';

  @override
  String get collectionNameError =>
      'Enter a collection name of 1–60 characters.';

  @override
  String get collectionDescriptionError =>
      'Description must be 300 characters or fewer.';

  @override
  String get searchBooksForCollection => 'Search your books and public stories';

  @override
  String addSelectedBooks(int count) {
    return 'Add $count selected';
  }

  @override
  String get defineWord => 'Define';

  @override
  String get dictionary => 'Dictionary';

  @override
  String get dictionaryMeaning => 'Meaning';

  @override
  String get dictionaryTranslation => 'Translation';

  @override
  String get dictionarySynonyms => 'Synonyms';

  @override
  String get dictionaryAntonyms => 'Antonyms';

  @override
  String get dictionaryCached => 'Cached';

  @override
  String get dictionaryNotFound =>
      'A definition is not available for this word.';

  @override
  String get dictionaryRateLimited =>
      'The dictionary is receiving too many requests. Try again later.';

  @override
  String get dictionaryOffline =>
      'Connect to the internet to look up this word.';

  @override
  String get dictionaryTimeout => 'The dictionary took too long to respond.';

  @override
  String get dictionaryUnavailable =>
      'The dictionary is temporarily unavailable.';

  @override
  String get dictionaryAttribution =>
      'Dictionary data from Wiktionary via FreeDictionaryAPI.com (CC BY-SA 4.0).';

  @override
  String createTopicTag(String tag) {
    return 'Create \"$tag\"';
  }

  @override
  String get popularTopics => 'Popular topics';

  @override
  String get topicSuggestions => 'Suggestions';

  @override
  String get openReelFeed => 'Open reel feed';

  @override
  String get closeReelFeed => 'Close reel feed';

  @override
  String get refreshPublicPosts => 'Refresh public posts';

  @override
  String get beFirstToComment => 'Be the first to comment';

  @override
  String get reelSwipeHint =>
      'Swipe left for the next post and right for the previous post.';

  @override
  String get reelDoubleTapHint => 'Double tap to like';

  @override
  String get failedToSend => 'Failed to send';

  @override
  String retryFailed(String error) {
    return 'Retry failed: $error';
  }

  @override
  String get postingReview => 'Posting review...';

  @override
  String get failedToPost => 'Failed to post';

  @override
  String get play => 'Play';

  @override
  String get pause => 'Pause';

  @override
  String publishNotice(String terms, String privacy) {
    return 'I confirm that I have the right to publish this work and agree to Wreadom\'s $terms and $privacy.';
  }

  @override
  String get feedFilterLabel => 'Filter';

  @override
  String get feedFilterTooltip => 'Filter posts';

  @override
  String quoteFromBookSubject(String title) {
    return 'Quote from $title';
  }

  @override
  String shareQuoteMessage(
    String quote,
    String title,
    String authors,
    String link,
  ) {
    return '\"$quote\"\n\nRead \"$title\" by \"$authors\" on Wreadom. Read thousands of stories on Wreadom. $link';
  }

  @override
  String get hindiInputMode => 'Hindi Input';

  @override
  String get hindiInputModeEnabled => 'Hindi input mode enabled';

  @override
  String get hindiInputModeDisabled => 'Hindi input mode disabled';

  @override
  String get keepOriginalText => 'Keep English';

  @override
  String get hindiTransliterationSuggestion => 'Hindi Suggestion';

  @override
  String get aboutWreadomTitle => 'About Wreadom';

  @override
  String get aboutDescription =>
      'Read classic books and original stories, discover independent writers, and publish your own work.';

  @override
  String get aboutCreatedBy => 'Proudly created by Sumit Menaria';

  @override
  String get attributionsTitle => 'Attributions';

  @override
  String get openSourceSoftwareLicenses => 'Open-source software licenses';

  @override
  String get dictionaryAttributionCategory => 'Dictionary Data';

  @override
  String get hindiTransliterationCategory => 'Hindi Transliteration';

  @override
  String get typographyCategory => 'Typography & Fonts';

  @override
  String get mediaSourcesCategory => 'Media & Content Discovery';

  @override
  String get softwarePackagesCategory => 'Software Packages';

  @override
  String get readerFont => 'Font';

  @override
  String get readerFontNotoSansDevanagari => 'Noto Sans Devanagari';

  @override
  String get readerFontTiroDevanagariHindi => 'Tiro Devanagari Hindi';

  @override
  String get readerFontNotoSerifDevanagari => 'Noto Serif Devanagari';

  @override
  String get readerFontEczar => 'Eczar';

  @override
  String get readerFontMartel => 'Martel';

  @override
  String get readerFontLaila => 'Laila';

  @override
  String get maintenanceTitle => 'Wreadom is being updated';

  @override
  String get maintenanceDefaultMessage =>
      'We are making improvements. Saving is paused for a short while. Please check back soon.';

  @override
  String get updateRequiredMessage =>
      'This version of Wreadom is no longer supported. Please update to continue.';

  @override
  String get reloadAction => 'Reload';

  @override
  String get watchVideoAdTitle => 'Watch Video Ad';

  @override
  String get videoAdStillLoading =>
      'The video ad is still loading. Please try again in a moment.';

  @override
  String get okLabel => 'OK';

  @override
  String get unableToLoadChapter => 'Unable to load this chapter.';

  @override
  String get backToBook => 'Back to book';

  @override
  String get tryAnotherImage => 'Try Another Image';

  @override
  String get findCover => 'Find Cover';

  @override
  String get bookChangedElsewhereTitle => 'This book changed elsewhere';

  @override
  String get bookChangedElsewhereBody =>
      'It was edited on another device or by a co-author, so your latest edits are not saved to your account yet. They are kept on this device.';

  @override
  String get decideLater => 'Decide later';

  @override
  String get loadLatestVersion => 'Load latest version';

  @override
  String get keepMyVersion => 'Keep my version';

  @override
  String get bannerDetails => 'Banner Details';

  @override
  String get bannerNotFound => 'Banner not found';

  @override
  String couldNotOpenLink(String url) {
    return 'Could not open link: $url';
  }

  @override
  String get errorOpeningLink => 'Error opening link';

  @override
  String get readerTapToTurnPages => 'Tap sides to turn pages';

  @override
  String get readerTapToTurnPagesDescription =>
      'Tap the left or right edge to move one screen.';

  @override
  String get readerPreviousScreen => 'Previous screen';

  @override
  String get readerNextScreen => 'Next screen';

  @override
  String get readerSwipeToScroll => 'Swipe to scroll';

  @override
  String get readerGestureDismiss => 'Tap anywhere to start reading';

  @override
  String get readerGestureSettingsHint =>
      'You can turn this off in reader settings.';

  @override
  String get readerTapToToggleControls =>
      'Tap the center to hide or show controls';

  @override
  String get supportAuthor => 'Support author';

  @override
  String supportAuthorTitle(String name) {
    return 'Support $name';
  }

  @override
  String get supportDirectNote =>
      '100% of your support goes directly to the author through UPI. Wreadom takes no fee.';

  @override
  String get supportChooseAmount => 'Choose an amount';

  @override
  String get supportCustomAmount => 'Amount (₹)';

  @override
  String get supportPayWithUpi => 'Pay with UPI app';

  @override
  String get supportShowQr => 'Show QR code';

  @override
  String get supportQrHint => 'Scan this QR with any UPI app';

  @override
  String get supportCopyUpiId => 'Copy UPI ID';

  @override
  String get supportUpiIdCopied => 'UPI ID copied';

  @override
  String get supportNoUpiApp =>
      'No UPI app found. Use the QR code or copy the UPI ID.';

  @override
  String get supportIPaid => 'I\'ve paid';

  @override
  String get supportIPaidHint =>
      'After paying, tap below so the author is notified and you appear in the supporters list.';

  @override
  String get supportUtrLabel => 'UPI reference no. (optional)';

  @override
  String get supportUtrHelper =>
      '12 digits. Helps the author confirm your payment.';

  @override
  String get supportInvalidUtr => 'Enter a 12-digit reference number';

  @override
  String get supportClaimSent => 'Thank you! The author has been notified.';

  @override
  String get supportClaimFailed => 'Could not send. Please try again.';

  @override
  String get supportSettingsTitle => 'Receive support';

  @override
  String get supportSettingsEnable => 'Let readers support me via UPI';

  @override
  String get supportUpiIdLabel => 'Your UPI ID';

  @override
  String get supportUpiIdHelper =>
      'e.g. name@bank. Readers pay you directly; Wreadom takes no fee.';

  @override
  String get supportInvalidUpiId => 'Enter a valid UPI ID';

  @override
  String get supportMessageLabel => 'Thank-you message (optional)';

  @override
  String get supportBusinessNote =>
      'If you receive frequent payments, consider using a business UPI ID.';

  @override
  String get supportSave => 'Save';

  @override
  String get supportSaved => 'Support settings saved';

  @override
  String get supportersTitle => 'Supporters';

  @override
  String get supporterVerified => 'Confirmed by the author';

  @override
  String get supporterUnverified => 'Awaiting author confirmation';

  @override
  String get supportConfirm => 'Confirm received';

  @override
  String get supportHide => 'Hide from list';

  @override
  String get supportConfirmed => 'Marked as received';

  @override
  String get supportTagline =>
      '100% of your support goes to the author through UPI. No fees.';

  @override
  String get supportYourSupporters => 'Your supporters';

  @override
  String get supportPendingTitle => 'Needs your confirmation';

  @override
  String get supportReceived => 'Received';

  @override
  String get supportNotReceived => 'Not received';

  @override
  String get supportSaysPaid => 'Says they paid';

  @override
  String get supportSetupTitle => 'Let readers support your writing';

  @override
  String get supportSetupBody =>
      'Add your UPI ID and readers can tip you directly. You keep 100%.';

  @override
  String get supportSetupAction => 'Set up';

  @override
  String supportersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count supporters',
      one: '1 supporter',
    );
    return '$_temp0';
  }

  @override
  String supportConfirmedCount(int count) {
    return '$count confirmed';
  }

  @override
  String supportPendingCount(int count) {
    return '$count pending';
  }

  @override
  String get supportUndo => 'Undo';

  @override
  String get supportRemoveFromList => 'Remove from list';

  @override
  String supportActionFailed(String error) {
    return 'Could not update: $error';
  }

  @override
  String get supportMarkedNotReceived => 'Marked as not received';

  @override
  String get supportContinue => 'Continue';

  @override
  String get supportStepAmountTitle => 'How much would you like to give?';

  @override
  String supportStepPayTitle(int amount) {
    return 'Choose how to pay ₹$amount';
  }

  @override
  String get supportPaidPrompt => 'Paid? Let the author know';

  @override
  String get supportOpenedHint =>
      'Finish the payment in your UPI app, then come back and tap \"I\'ve paid\".';

  @override
  String get supportMoreSupporters => 'Show all supporters';

  @override
  String supportAuthorNote(String name) {
    return 'A thank-you note from $name';
  }

  @override
  String supportStripTitle(String name) {
    return 'Enjoying $name\'s writing?';
  }

  @override
  String get supportOnlyYouInfo =>
      'Only you can see this for now. Your name will show to everyone once the author confirms your support.';

  @override
  String get pressBackAgainToExit => 'Press back again to exit';

  @override
  String get whatsappSettingsTitle => 'Publish from WhatsApp';

  @override
  String get whatsappSettingsIntro =>
      'Send or forward your story, poem or article on WhatsApp and the Wreadom bot saves it as a draft and helps you publish it.';

  @override
  String get whatsappLinkedNumber => 'Linked number';

  @override
  String whatsappLinkedSince(String date) {
    return 'Linked on $date';
  }

  @override
  String get whatsappNotLinked => 'No number linked';

  @override
  String get whatsappConnectSteps =>
      '1. Tap the button. WhatsApp opens with the message \"जोड़ें\" — send it.\n2. The bot replies with a link. Open it and confirm with this account.';

  @override
  String get whatsappConnectButton => 'Open chat with bot';

  @override
  String get whatsappOpenButton => 'Open WhatsApp';

  @override
  String get whatsappRemoveButton => 'Remove number';

  @override
  String get whatsappRemoveTitle => 'Remove WhatsApp number?';

  @override
  String get whatsappRemoveMessage =>
      'You will no longer be able to publish from this number. Your works and drafts stay safe, and you can link again any time.';

  @override
  String get whatsappRemoved => 'WhatsApp number removed';

  @override
  String get whatsappRemoveFailed =>
      'Could not remove the number. Please try again.';

  @override
  String get whatsappComingSoon => 'Publishing from WhatsApp is coming soon.';

  @override
  String get whatsappDisclosure =>
      'When you link a number it is saved to your account, and messages pass through Meta (WhatsApp).';

  @override
  String get whatsappPrivacyLink => 'Privacy Policy';

  @override
  String get whatsappTermsLink => 'Terms of Use';

  @override
  String get whatsappAddNumber => 'Add WhatsApp number';

  @override
  String get whatsappLinkButton => 'Link';

  @override
  String get whatsappUnlinkButton => 'Unlink';

  @override
  String get whatsappLinkScreenTitle => 'Link WhatsApp';

  @override
  String whatsappLinkFor(String name) {
    return 'Link WhatsApp to $name';
  }

  @override
  String get whatsappLinkNumberLabel => 'This number will be linked';

  @override
  String get whatsappLinkWarning =>
      'Continue only if you just messaged Wreadom on WhatsApp from this same number. If someone sent you this link, close it.';

  @override
  String get whatsappLinkConsent =>
      'I agree that this WhatsApp number is saved to my Wreadom account and Wreadom may message me on it about my writing and account.';

  @override
  String get whatsappLinkConfirm => 'Link number';

  @override
  String get whatsappLinkDoneTitle => 'Account linked';

  @override
  String whatsappLinkDoneMessage(String last4) {
    return 'WhatsApp number ••$last4 is now linked to your account. Return to WhatsApp — the bot has sent you the next step.';
  }

  @override
  String get whatsappLinkReturn => 'Return to WhatsApp';

  @override
  String get whatsappLinkInvalidTitle => 'Link not valid';

  @override
  String get whatsappLinkInvalidHint =>
      'Send any message to the WhatsApp bot to get a new link.';

  @override
  String get whatsappLinkNotAllowedTitle => 'Coming soon';

  @override
  String get whatsappLinkNotAllowed =>
      'Publishing from WhatsApp is open to selected writers for now.';

  @override
  String get whatsappLinkElsewhereTitle =>
      'This number is linked to another account';

  @override
  String whatsappLinkElsewhere(String last4) {
    return 'WhatsApp number ••$last4 is already linked to another Wreadom account. One number can have only one account.\n\nTo link it here, first send \"अनलिंक\" from that number on WhatsApp, then get a new link.';
  }

  @override
  String get whatsappLinkHasOtherTitle => 'A number is already linked';

  @override
  String whatsappLinkHasOther(String oldLast4, String newLast4) {
    return 'WhatsApp number ••$oldLast4 is already linked to your Wreadom account. One account can have only one number.\n\nTo link the new number ••$newLast4, unlink the old one first.';
  }

  @override
  String whatsappLinkUnlinkOld(String last4) {
    return 'Unlink old number ••$last4';
  }

  @override
  String get whatsappLinkKeepOld => 'Keep old number';

  @override
  String get whatsappLinkKeptOldTitle => 'Old number stays linked';

  @override
  String whatsappLinkKeptOld(String oldLast4, String newLast4) {
    return 'Number ••$oldLast4 stays linked to your account. The new number ••$newLast4 was not linked.';
  }

  @override
  String get whatsappLinkProblemTitle => 'Something went wrong';

  @override
  String get whatsappLinkCheckFailed =>
      'Could not check this link. Please try again.';

  @override
  String get whatsappLinkFailed =>
      'Could not link the account. Please try again.';
}
