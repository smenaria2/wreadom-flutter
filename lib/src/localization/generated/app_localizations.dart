import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'Wreadom'**
  String get appTitle;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @legal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get legal;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// No description provided for @submitError.
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get submitError;

  /// No description provided for @shakeToReport.
  ///
  /// In en, this message translates to:
  /// **'Shake to report'**
  String get shakeToReport;

  /// No description provided for @shakeToReportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open issue report by shaking your phone'**
  String get shakeToReportSubtitle;

  /// No description provided for @followers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get followers;

  /// No description provided for @following.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// No description provided for @works.
  ///
  /// In en, this message translates to:
  /// **'Works'**
  String get works;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @shareAndReview.
  ///
  /// In en, this message translates to:
  /// **'Share & Review App'**
  String get shareAndReview;

  /// No description provided for @posts.
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get posts;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'Read Content'**
  String get history;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @downloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloaded;

  /// No description provided for @profileSettings.
  ///
  /// In en, this message translates to:
  /// **'Profile Settings'**
  String get profileSettings;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Display Name'**
  String get displayName;

  /// No description provided for @penName.
  ///
  /// In en, this message translates to:
  /// **'Pen Name'**
  String get penName;

  /// No description provided for @penNameHint.
  ///
  /// In en, this message translates to:
  /// **'When set, your pen name is shown everywhere on Wreadom instead of your name. Your profile shows your name under it.'**
  String get penNameHint;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @instagram.
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get instagram;

  /// No description provided for @instagramProfile.
  ///
  /// In en, this message translates to:
  /// **'Instagram profile'**
  String get instagramProfile;

  /// No description provided for @instagramProfileHelper.
  ///
  /// In en, this message translates to:
  /// **'Enter @username or an Instagram profile URL'**
  String get instagramProfileHelper;

  /// No description provided for @invalidInstagramProfile.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid Instagram profile handle or URL.'**
  String get invalidInstagramProfile;

  /// No description provided for @couldNotOpenInstagram.
  ///
  /// In en, this message translates to:
  /// **'Could not open the Instagram profile.'**
  String get couldNotOpenInstagram;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @public.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get public;

  /// No description provided for @followersOnly.
  ///
  /// In en, this message translates to:
  /// **'Followers Only'**
  String get followersOnly;

  /// No description provided for @private.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get private;

  /// No description provided for @saveSettings.
  ///
  /// In en, this message translates to:
  /// **'Save Settings'**
  String get saveSettings;

  /// No description provided for @pleaseSignIn.
  ///
  /// In en, this message translates to:
  /// **'Please Sign In'**
  String get pleaseSignIn;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back!'**
  String get welcomeBack;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue reading'**
  String get signInToContinue;

  /// No description provided for @joinCommunity.
  ///
  /// In en, this message translates to:
  /// **'Join our community of readers'**
  String get joinCommunity;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredField;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get invalidEmail;

  /// No description provided for @minChars.
  ///
  /// In en, this message translates to:
  /// **'Min 6 chars'**
  String get minChars;

  /// No description provided for @loginBtn.
  ///
  /// In en, this message translates to:
  /// **'LOGIN'**
  String get loginBtn;

  /// No description provided for @signupBtn.
  ///
  /// In en, this message translates to:
  /// **'SIGN UP'**
  String get signupBtn;

  /// No description provided for @orDivider.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get orDivider;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @enterEmailFirst.
  ///
  /// In en, this message translates to:
  /// **'Enter your email first'**
  String get enterEmailFirst;

  /// No description provided for @passwordResetSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset email sent'**
  String get passwordResetSent;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get dontHaveAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get alreadyHaveAccount;

  /// No description provided for @signUpLink.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUpLink;

  /// No description provided for @loginLink.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginLink;

  /// No description provided for @feed.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get feed;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @searchBooks.
  ///
  /// In en, this message translates to:
  /// **'Search content'**
  String get searchBooks;

  /// No description provided for @mine.
  ///
  /// In en, this message translates to:
  /// **'Mine'**
  String get mine;

  /// No description provided for @noFollowingPosts.
  ///
  /// In en, this message translates to:
  /// **'No posts from people you follow yet'**
  String get noFollowingPosts;

  /// No description provided for @noPosts.
  ///
  /// In en, this message translates to:
  /// **'No posts yet'**
  String get noPosts;

  /// No description provided for @beFirstToPost.
  ///
  /// In en, this message translates to:
  /// **'Be the first to post something!'**
  String get beFirstToPost;

  /// No description provided for @createAPost.
  ///
  /// In en, this message translates to:
  /// **'Create a Post'**
  String get createAPost;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @post.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get post;

  /// No description provided for @discover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// No description provided for @searchBooksAuthors.
  ///
  /// In en, this message translates to:
  /// **'Search content and authors'**
  String get searchBooksAuthors;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search content, authors...'**
  String get searchHint;

  /// No description provided for @suggestedBooks.
  ///
  /// In en, this message translates to:
  /// **'Suggested Content'**
  String get suggestedBooks;

  /// No description provided for @noSuggestedBooks.
  ///
  /// In en, this message translates to:
  /// **'No suggested content found.'**
  String get noSuggestedBooks;

  /// No description provided for @noBooksFoundIn.
  ///
  /// In en, this message translates to:
  /// **'No content found in {genre}.'**
  String noBooksFoundIn(String genre);

  /// No description provided for @noResultsFor.
  ///
  /// In en, this message translates to:
  /// **'No results for \"{query}\"'**
  String noResultsFor(String query);

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @searchUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Search is temporarily unavailable.'**
  String get searchUnavailable;

  /// No description provided for @searchPartialResults.
  ///
  /// In en, this message translates to:
  /// **'Some search sources could not be reached. Showing available results.'**
  String get searchPartialResults;

  /// No description provided for @originalBooks.
  ///
  /// In en, this message translates to:
  /// **'Original Content'**
  String get originalBooks;

  /// No description provided for @moreBooks.
  ///
  /// In en, this message translates to:
  /// **'More Content'**
  String get moreBooks;

  /// No description provided for @profiles.
  ///
  /// In en, this message translates to:
  /// **'Profiles'**
  String get profiles;

  /// No description provided for @unknownAuthor.
  ///
  /// In en, this message translates to:
  /// **'Unknown Author'**
  String get unknownAuthor;

  /// No description provided for @internetArchive.
  ///
  /// In en, this message translates to:
  /// **'Internet Archive'**
  String get internetArchive;

  /// No description provided for @bookNotFound.
  ///
  /// In en, this message translates to:
  /// **'Content not found'**
  String get bookNotFound;

  /// No description provided for @editBook.
  ///
  /// In en, this message translates to:
  /// **'Edit content'**
  String get editBook;

  /// No description provided for @reportBook.
  ///
  /// In en, this message translates to:
  /// **'Report content'**
  String get reportBook;

  /// No description provided for @shareBookMessage.
  ///
  /// In en, this message translates to:
  /// **'Read \"{title}\" on Wreadom: {link}'**
  String shareBookMessage(String title, String link);

  /// No description provided for @readsStat.
  ///
  /// In en, this message translates to:
  /// **'{count} reads'**
  String readsStat(String count);

  /// No description provided for @chaptersStat.
  ///
  /// In en, this message translates to:
  /// **'{count} chapters'**
  String chaptersStat(String count);

  /// No description provided for @singleChapterStat.
  ///
  /// In en, this message translates to:
  /// **'1 chapter'**
  String get singleChapterStat;

  /// No description provided for @readingTimeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min read'**
  String readingTimeMinutes(int count);

  /// No description provided for @readingTimeHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} hr {minutes} min read'**
  String readingTimeHours(int hours, int minutes);

  /// No description provided for @readingTimeHoursOnly.
  ///
  /// In en, this message translates to:
  /// **'{hours} hr read'**
  String readingTimeHoursOnly(int hours);

  /// No description provided for @compactReadingTimeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String compactReadingTimeMinutes(int count);

  /// No description provided for @compactReadingTimeHours.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String compactReadingTimeHours(int hours, int minutes);

  /// No description provided for @compactReadingTimeHoursOnly.
  ///
  /// In en, this message translates to:
  /// **'{hours}h'**
  String compactReadingTimeHoursOnly(int hours);

  /// No description provided for @publishedDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Published: {date}'**
  String publishedDateLabel(String date);

  /// No description provided for @continueReading.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continueReading;

  /// No description provided for @startReading.
  ///
  /// In en, this message translates to:
  /// **'Start Reading'**
  String get startReading;

  /// No description provided for @aboutThisBook.
  ///
  /// In en, this message translates to:
  /// **'About this content'**
  String get aboutThisBook;

  /// No description provided for @defaultShareMessage.
  ///
  /// In en, this message translates to:
  /// **'I\'m reading \"{title}\" on Wreadom. Check it out.'**
  String defaultShareMessage(String title);

  /// No description provided for @shareToFeed.
  ///
  /// In en, this message translates to:
  /// **'Share to feed'**
  String get shareToFeed;

  /// No description provided for @signInToShare.
  ///
  /// In en, this message translates to:
  /// **'Sign in to share this content.'**
  String get signInToShare;

  /// No description provided for @sendToChat.
  ///
  /// In en, this message translates to:
  /// **'Send to chat'**
  String get sendToChat;

  /// No description provided for @noRecentConversations.
  ///
  /// In en, this message translates to:
  /// **'No recent conversations yet.'**
  String get noRecentConversations;

  /// No description provided for @conversation.
  ///
  /// In en, this message translates to:
  /// **'Conversation'**
  String get conversation;

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// No description provided for @sentYouABook.
  ///
  /// In en, this message translates to:
  /// **'sent you content.'**
  String get sentYouABook;

  /// No description provided for @sentBookSnack.
  ///
  /// In en, this message translates to:
  /// **'Sent \"{title}\".'**
  String sentBookSnack(String title);

  /// No description provided for @sharedToFeed.
  ///
  /// In en, this message translates to:
  /// **'Shared to feed.'**
  String get sharedToFeed;

  /// No description provided for @latestDiscussion.
  ///
  /// In en, this message translates to:
  /// **'Latest review'**
  String get latestDiscussion;

  /// No description provided for @showMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get showMore;

  /// No description provided for @failedToLoadChats.
  ///
  /// In en, this message translates to:
  /// **'Failed to load chats: {error}'**
  String failedToLoadChats(String error);

  /// No description provided for @fetchingPublicDomain.
  ///
  /// In en, this message translates to:
  /// **'Fetching public-domain text...'**
  String get fetchingPublicDomain;

  /// No description provided for @chaptersTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get chaptersTitle;

  /// No description provided for @viewChapterComments.
  ///
  /// In en, this message translates to:
  /// **'View chapter comments'**
  String get viewChapterComments;

  /// No description provided for @nextChapter.
  ///
  /// In en, this message translates to:
  /// **'Next Chapter'**
  String get nextChapter;

  /// No description provided for @shareChapter.
  ///
  /// In en, this message translates to:
  /// **'Share Chapter'**
  String get shareChapter;

  /// No description provided for @closeReader.
  ///
  /// In en, this message translates to:
  /// **'Close Reader'**
  String get closeReader;

  /// No description provided for @internetArchivePreparation.
  ///
  /// In en, this message translates to:
  /// **'Internet Archive content can take a moment to prepare.'**
  String get internetArchivePreparation;

  /// No description provided for @viewPdf.
  ///
  /// In en, this message translates to:
  /// **'View PDF'**
  String get viewPdf;

  /// No description provided for @upvote.
  ///
  /// In en, this message translates to:
  /// **'Upvote'**
  String get upvote;

  /// No description provided for @downvote.
  ///
  /// In en, this message translates to:
  /// **'Downvote'**
  String get downvote;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @readAloud.
  ///
  /// In en, this message translates to:
  /// **'Read aloud'**
  String get readAloud;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @stopReadingAloud.
  ///
  /// In en, this message translates to:
  /// **'Stop reading aloud'**
  String get stopReadingAloud;

  /// No description provided for @readerSettings.
  ///
  /// In en, this message translates to:
  /// **'Reader Settings'**
  String get readerSettings;

  /// No description provided for @shareQuote.
  ///
  /// In en, this message translates to:
  /// **'Share Quote'**
  String get shareQuote;

  /// No description provided for @quoteAndComment.
  ///
  /// In en, this message translates to:
  /// **'Quote & Comment'**
  String get quoteAndComment;

  /// No description provided for @genreFantasy.
  ///
  /// In en, this message translates to:
  /// **'Fantasy'**
  String get genreFantasy;

  /// No description provided for @genreRomance.
  ///
  /// In en, this message translates to:
  /// **'Romance'**
  String get genreRomance;

  /// No description provided for @genreSciFi.
  ///
  /// In en, this message translates to:
  /// **'Sci-Fi'**
  String get genreSciFi;

  /// No description provided for @genreMystery.
  ///
  /// In en, this message translates to:
  /// **'Mystery'**
  String get genreMystery;

  /// No description provided for @genreHorror.
  ///
  /// In en, this message translates to:
  /// **'Horror'**
  String get genreHorror;

  /// No description provided for @genreHistorical.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get genreHistorical;

  /// No description provided for @genreAdventure.
  ///
  /// In en, this message translates to:
  /// **'Adventure'**
  String get genreAdventure;

  /// No description provided for @genrePoetry.
  ///
  /// In en, this message translates to:
  /// **'Poetry'**
  String get genrePoetry;

  /// No description provided for @genreClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get genreClassic;

  /// No description provided for @genreSocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get genreSocial;

  /// No description provided for @genreHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get genreHistory;

  /// No description provided for @genreStories.
  ///
  /// In en, this message translates to:
  /// **'Stories'**
  String get genreStories;

  /// No description provided for @genreCompetition.
  ///
  /// In en, this message translates to:
  /// **'Wreadom Competition #1'**
  String get genreCompetition;

  /// No description provided for @genreOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get genreOther;

  /// No description provided for @genreBiography.
  ///
  /// In en, this message translates to:
  /// **'Biography'**
  String get genreBiography;

  /// No description provided for @genrePhilosophy.
  ///
  /// In en, this message translates to:
  /// **'Philosophy'**
  String get genrePhilosophy;

  /// No description provided for @writer.
  ///
  /// In en, this message translates to:
  /// **'Writer'**
  String get writer;

  /// No description provided for @messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @shelfCommunityClassics.
  ///
  /// In en, this message translates to:
  /// **'Community Classics'**
  String get shelfCommunityClassics;

  /// No description provided for @shelfOriginals.
  ///
  /// In en, this message translates to:
  /// **'Wreadom Originals'**
  String get shelfOriginals;

  /// No description provided for @shelfTrending.
  ///
  /// In en, this message translates to:
  /// **'Trending Works'**
  String get shelfTrending;

  /// No description provided for @shelfPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular Now'**
  String get shelfPopular;

  /// No description provided for @shelfRecentlyAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently Added'**
  String get shelfRecentlyAdded;

  /// No description provided for @shelfSeries.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get shelfSeries;

  /// No description provided for @keepReading.
  ///
  /// In en, this message translates to:
  /// **'Keep Reading'**
  String get keepReading;

  /// No description provided for @heroBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Thousands of free content and original stories, curated for you.'**
  String get heroBannerSubtitle;

  /// No description provided for @exploreNow.
  ///
  /// In en, this message translates to:
  /// **'Explore Now'**
  String get exploreNow;

  /// No description provided for @dailyTopic.
  ///
  /// In en, this message translates to:
  /// **'Agaaz Topics'**
  String get dailyTopic;

  /// No description provided for @agaazTopicInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'About Agaaz Topics'**
  String get agaazTopicInfoTitle;

  /// No description provided for @agaazTopicInfoBody.
  ///
  /// In en, this message translates to:
  /// **'These topics are provided by the Agaaz Team. You can write on any of these topics and earn a participation certificate upon submission.\n\nExceptional entries may be selected by the Agaaz Team for \'Recreate\' – the creation of complementary content such as Instagram reels, audio narrations, posters, and other creative works. These recreations will be attached to your submission to help showcase and promote your story.\n\nYou can disable Recreate below if you do not want the Agaaz Team to create or attach any such complementary content to your story.'**
  String get agaazTopicInfoBody;

  /// No description provided for @optOutComplementaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Opt out of complementary content'**
  String get optOutComplementaryTitle;

  /// No description provided for @optOutComplementarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Agaaz Team will not create or attach Reels, audio narrations, posters, etc. to your story.'**
  String get optOutComplementarySubtitle;

  /// No description provided for @recreateEnabled.
  ///
  /// In en, this message translates to:
  /// **'Recreate is enabled'**
  String get recreateEnabled;

  /// No description provided for @recreateDisabled.
  ///
  /// In en, this message translates to:
  /// **'Recreate is disabled'**
  String get recreateDisabled;

  /// No description provided for @enableRecreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable Recreate'**
  String get enableRecreateTitle;

  /// No description provided for @enableRecreateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow Agaaz Team to create Reels, audio narrations, posters, etc. for your story.'**
  String get enableRecreateSubtitle;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read More'**
  String get readMore;

  /// No description provided for @yourShelf.
  ///
  /// In en, this message translates to:
  /// **'Your Shelf'**
  String get yourShelf;

  /// No description provided for @percentComplete.
  ///
  /// In en, this message translates to:
  /// **'{percent}% complete'**
  String percentComplete(int percent);

  /// No description provided for @readyToResume.
  ///
  /// In en, this message translates to:
  /// **'Ready to resume'**
  String get readyToResume;

  /// No description provided for @chapterNumber.
  ///
  /// In en, this message translates to:
  /// **'Chapter {number}'**
  String chapterNumber(int number);

  /// No description provided for @errorWithDetails.
  ///
  /// In en, this message translates to:
  /// **'Error: {message}'**
  String errorWithDetails(String message);

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @authorsToFollow.
  ///
  /// In en, this message translates to:
  /// **'Authors to Follow'**
  String get authorsToFollow;

  /// No description provided for @topRatedAuthors.
  ///
  /// In en, this message translates to:
  /// **'Top Rated Authors'**
  String get topRatedAuthors;

  /// No description provided for @mostReadAuthors.
  ///
  /// In en, this message translates to:
  /// **'Most Read Authors'**
  String get mostReadAuthors;

  /// No description provided for @mostPublishedAuthors.
  ///
  /// In en, this message translates to:
  /// **'Most Published Authors'**
  String get mostPublishedAuthors;

  /// No description provided for @featuredWreadomAuthor.
  ///
  /// In en, this message translates to:
  /// **'Featured Wreadom author.'**
  String get featuredWreadomAuthor;

  /// No description provided for @authorSpotlight.
  ///
  /// In en, this message translates to:
  /// **'Author Spotlight'**
  String get authorSpotlight;

  /// No description provided for @authorBooks.
  ///
  /// In en, this message translates to:
  /// **'{author}\'s content'**
  String authorBooks(String author);

  /// No description provided for @couldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load {title}.'**
  String couldNotLoad(String title);

  /// No description provided for @bookByAuthor.
  ///
  /// In en, this message translates to:
  /// **'{title} by {author}'**
  String bookByAuthor(String title, String author);

  /// No description provided for @failedToLoadWithError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load: {error}'**
  String failedToLoadWithError(String error);

  /// No description provided for @writeSomethingFirst.
  ///
  /// In en, this message translates to:
  /// **'Please write something first'**
  String get writeSomethingFirst;

  /// No description provided for @loginToPost.
  ///
  /// In en, this message translates to:
  /// **'Please log in to post'**
  String get loginToPost;

  /// No description provided for @postShared.
  ///
  /// In en, this message translates to:
  /// **'Post shared'**
  String get postShared;

  /// No description provided for @shareAnUpdate.
  ///
  /// In en, this message translates to:
  /// **'Share an update'**
  String get shareAnUpdate;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @postBtn.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get postBtn;

  /// No description provided for @postHint.
  ///
  /// In en, this message translates to:
  /// **'What are you reading, writing or thinking?'**
  String get postHint;

  /// No description provided for @answerQuestionHint.
  ///
  /// In en, this message translates to:
  /// **'Answer this question, or remove it to share something else...'**
  String get answerQuestionHint;

  /// No description provided for @removeImage.
  ///
  /// In en, this message translates to:
  /// **'Remove image'**
  String get removeImage;

  /// No description provided for @addImage.
  ///
  /// In en, this message translates to:
  /// **'Add image'**
  String get addImage;

  /// No description provided for @likedYourPost.
  ///
  /// In en, this message translates to:
  /// **'liked your post.'**
  String get likedYourPost;

  /// No description provided for @deletePostTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete post?'**
  String get deletePostTitle;

  /// No description provided for @deletePostContent.
  ///
  /// In en, this message translates to:
  /// **'This will remove the post and its comments.'**
  String get deletePostContent;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @postDeleted.
  ///
  /// In en, this message translates to:
  /// **'Post deleted'**
  String get postDeleted;

  /// No description provided for @couldNotDeletePost.
  ///
  /// In en, this message translates to:
  /// **'Could not delete post: {error}'**
  String couldNotDeletePost(String error);

  /// No description provided for @editPost.
  ///
  /// In en, this message translates to:
  /// **'Edit post'**
  String get editPost;

  /// No description provided for @updateYourPost.
  ///
  /// In en, this message translates to:
  /// **'Update your post'**
  String get updateYourPost;

  /// No description provided for @replaceImage.
  ///
  /// In en, this message translates to:
  /// **'Replace image'**
  String get replaceImage;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @reportPost.
  ///
  /// In en, this message translates to:
  /// **'Report Post'**
  String get reportPost;

  /// No description provided for @regarding.
  ///
  /// In en, this message translates to:
  /// **'Regarding'**
  String get regarding;

  /// No description provided for @unlikePost.
  ///
  /// In en, this message translates to:
  /// **'Unlike post'**
  String get unlikePost;

  /// No description provided for @likePost.
  ///
  /// In en, this message translates to:
  /// **'Like post'**
  String get likePost;

  /// No description provided for @showComments.
  ///
  /// In en, this message translates to:
  /// **'Show comments'**
  String get showComments;

  /// No description provided for @sharePost.
  ///
  /// In en, this message translates to:
  /// **'Share post'**
  String get sharePost;

  /// No description provided for @checkOutPostOnWreadom.
  ///
  /// In en, this message translates to:
  /// **'Check out this post on Wreadom: {link}'**
  String checkOutPostOnWreadom(String link);

  /// No description provided for @wreadomPost.
  ///
  /// In en, this message translates to:
  /// **'Wreadom Post'**
  String get wreadomPost;

  /// No description provided for @repliedToYourComment.
  ///
  /// In en, this message translates to:
  /// **'replied to your comment.'**
  String get repliedToYourComment;

  /// No description provided for @commentedOnYourPost.
  ///
  /// In en, this message translates to:
  /// **'commented on your post.'**
  String get commentedOnYourPost;

  /// No description provided for @errorSubmittingComment.
  ///
  /// In en, this message translates to:
  /// **'Error submitting comment: {error}'**
  String errorSubmittingComment(String error);

  /// No description provided for @commentsCount.
  ///
  /// In en, this message translates to:
  /// **'Comments ({count})'**
  String commentsCount(int count);

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @commentsLoading.
  ///
  /// In en, this message translates to:
  /// **'Comments...'**
  String get commentsLoading;

  /// No description provided for @noCommentsYet.
  ///
  /// In en, this message translates to:
  /// **'No comments yet. Be the first!'**
  String get noCommentsYet;

  /// No description provided for @errorLoadingComments.
  ///
  /// In en, this message translates to:
  /// **'Error loading comments: {error}'**
  String errorLoadingComments(String error);

  /// No description provided for @replyingTo.
  ///
  /// In en, this message translates to:
  /// **'Replying to {name}'**
  String replyingTo(String name);

  /// No description provided for @addAReply.
  ///
  /// In en, this message translates to:
  /// **'Add a reply...'**
  String get addAReply;

  /// No description provided for @addAComment.
  ///
  /// In en, this message translates to:
  /// **'Add a comment...'**
  String get addAComment;

  /// No description provided for @editComment.
  ///
  /// In en, this message translates to:
  /// **'Edit comment'**
  String get editComment;

  /// No description provided for @editReply.
  ///
  /// In en, this message translates to:
  /// **'Edit reply'**
  String get editReply;

  /// No description provided for @editFailed.
  ///
  /// In en, this message translates to:
  /// **'Edit failed: {error}'**
  String editFailed(String error);

  /// No description provided for @deleteCommentTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Comment?'**
  String get deleteCommentTitle;

  /// No description provided for @deleteReplyTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Reply?'**
  String get deleteReplyTitle;

  /// No description provided for @deleteActionUndone.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get deleteActionUndone;

  /// No description provided for @deleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Delete failed: {error}'**
  String deleteFailed(String error);

  /// No description provided for @pin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get pin;

  /// No description provided for @unpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get unpin;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @reply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;

  /// No description provided for @writeYourUpdate.
  ///
  /// In en, this message translates to:
  /// **'Write your update'**
  String get writeYourUpdate;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String daysAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String hoursAgo(int count);

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String minutesAgo(int count);

  /// No description provided for @shareProfile.
  ///
  /// In en, this message translates to:
  /// **'Share profile'**
  String get shareProfile;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @readWithUserOnWreadom.
  ///
  /// In en, this message translates to:
  /// **'Read with {name} on Wreadom\n{link}'**
  String readWithUserOnWreadom(String name, String link);

  /// No description provided for @noBioYet.
  ///
  /// In en, this message translates to:
  /// **'No bio yet.'**
  String get noBioYet;

  /// No description provided for @averageRating.
  ///
  /// In en, this message translates to:
  /// **'Average rating'**
  String get averageRating;

  /// No description provided for @totalReads.
  ///
  /// In en, this message translates to:
  /// **'Total reads'**
  String get totalReads;

  /// No description provided for @booksPublished.
  ///
  /// In en, this message translates to:
  /// **'Content published'**
  String get booksPublished;

  /// No description provided for @dateJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get dateJoined;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @themeDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeDialogTitle;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemDefault;

  /// No description provided for @errorType.
  ///
  /// In en, this message translates to:
  /// **'Issue type'**
  String get errorType;

  /// No description provided for @whatWentWrong.
  ///
  /// In en, this message translates to:
  /// **'What went wrong?'**
  String get whatWentWrong;

  /// No description provided for @describeIssueHint.
  ///
  /// In en, this message translates to:
  /// **'Describe the issue and what you were doing.'**
  String get describeIssueHint;

  /// No description provided for @deviceLogsIncluded.
  ///
  /// In en, this message translates to:
  /// **'Device info and recent app logs will be included.'**
  String get deviceLogsIncluded;

  /// No description provided for @viewCollectedLogs.
  ///
  /// In en, this message translates to:
  /// **'View collected logs'**
  String get viewCollectedLogs;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @collectedLogs.
  ///
  /// In en, this message translates to:
  /// **'Collected logs'**
  String get collectedLogs;

  /// No description provided for @noAppLogsYet.
  ///
  /// In en, this message translates to:
  /// **'No app logs have been collected yet.'**
  String get noAppLogsYet;

  /// No description provided for @pleaseDescribeIssue.
  ///
  /// In en, this message translates to:
  /// **'Please describe the issue.'**
  String get pleaseDescribeIssue;

  /// No description provided for @mustBeLoggedInToSubmitIssues.
  ///
  /// In en, this message translates to:
  /// **'You must be logged in to submit issues.'**
  String get mustBeLoggedInToSubmitIssues;

  /// No description provided for @issueReportSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Issue report submitted.'**
  String get issueReportSubmitted;

  /// No description provided for @failedToSubmitIssueReport.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit issue report: {error}'**
  String failedToSubmitIssueReport(String error);

  /// No description provided for @userNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get userNotFound;

  /// No description provided for @penNameValue.
  ///
  /// In en, this message translates to:
  /// **'Pen name: {name}'**
  String penNameValue(String name);

  /// No description provided for @privateAccountNotice.
  ///
  /// In en, this message translates to:
  /// **'This account is private. Only basic profile info is visible.'**
  String get privateAccountNotice;

  /// No description provided for @followToSeeFullProfile.
  ///
  /// In en, this message translates to:
  /// **'Follow this account to see their full profile.'**
  String get followToSeeFullProfile;

  /// No description provided for @books.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get books;

  /// No description provided for @noPublishedBooksYet.
  ///
  /// In en, this message translates to:
  /// **'No published content yet.'**
  String get noPublishedBooksYet;

  /// No description provided for @failedToLoadBooks.
  ///
  /// In en, this message translates to:
  /// **'Failed to load content: {error}'**
  String failedToLoadBooks(String error);

  /// No description provided for @failedToLoadPosts.
  ///
  /// In en, this message translates to:
  /// **'Failed to load posts: {error}'**
  String failedToLoadPosts(String error);

  /// No description provided for @noReadingHistoryYet.
  ///
  /// In en, this message translates to:
  /// **'No reading history yet.'**
  String get noReadingHistoryYet;

  /// No description provided for @errorLoadingHistory.
  ///
  /// In en, this message translates to:
  /// **'Error loading history: {error}'**
  String errorLoadingHistory(String error);

  /// No description provided for @wreadomCreator.
  ///
  /// In en, this message translates to:
  /// **'WREADOM CREATOR'**
  String get wreadomCreator;

  /// No description provided for @officialLiteraryProfile.
  ///
  /// In en, this message translates to:
  /// **'OFFICIAL LITERARY PROFILE - WREADOM.IN'**
  String get officialLiteraryProfile;

  /// No description provided for @shareProfileSubject.
  ///
  /// In en, this message translates to:
  /// **'{name} on Wreadom'**
  String shareProfileSubject(String name);

  /// No description provided for @failedToPostReply.
  ///
  /// In en, this message translates to:
  /// **'Failed to post reply: {error}'**
  String failedToPostReply(String error);

  /// No description provided for @shareAQuote.
  ///
  /// In en, this message translates to:
  /// **'Share a quote'**
  String get shareAQuote;

  /// No description provided for @pleaseEnterQuote.
  ///
  /// In en, this message translates to:
  /// **'Please enter a quote'**
  String get pleaseEnterQuote;

  /// No description provided for @quoteShared.
  ///
  /// In en, this message translates to:
  /// **'Quote shared!'**
  String get quoteShared;

  /// No description provided for @failedToShareQuote.
  ///
  /// In en, this message translates to:
  /// **'Failed to share quote: {error}'**
  String failedToShareQuote(String error);

  /// No description provided for @enterQuoteHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the quote from the content...'**
  String get enterQuoteHint;

  /// No description provided for @addThoughtsOptional.
  ///
  /// In en, this message translates to:
  /// **'Add your thoughts (optional)'**
  String get addThoughtsOptional;

  /// No description provided for @postQuote.
  ///
  /// In en, this message translates to:
  /// **'Post quote'**
  String get postQuote;

  /// No description provided for @pleaseSelectRating.
  ///
  /// In en, this message translates to:
  /// **'Please select a rating'**
  String get pleaseSelectRating;

  /// No description provided for @pleaseWriteShortReview.
  ///
  /// In en, this message translates to:
  /// **'Please write a short review'**
  String get pleaseWriteShortReview;

  /// No description provided for @pleaseLoginToReview.
  ///
  /// In en, this message translates to:
  /// **'Please log in to review'**
  String get pleaseLoginToReview;

  /// No description provided for @reviewShared.
  ///
  /// In en, this message translates to:
  /// **'Review shared!'**
  String get reviewShared;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review: {title}'**
  String reviewTitle(String title);

  /// No description provided for @reviewedBy.
  ///
  /// In en, this message translates to:
  /// **'Reviewed by'**
  String get reviewedBy;

  /// No description provided for @ratingOutOfFive.
  ///
  /// In en, this message translates to:
  /// **'{rating} out of 5'**
  String ratingOutOfFive(String rating);

  /// No description provided for @reviewHint.
  ///
  /// In en, this message translates to:
  /// **'What did you think of this content?'**
  String get reviewHint;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @mustBeLoggedInToReportContent.
  ///
  /// In en, this message translates to:
  /// **'You must be logged in to report content.'**
  String get mustBeLoggedInToReportContent;

  /// No description provided for @reportSubmittedThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your report. We will review it shortly.'**
  String get reportSubmittedThanks;

  /// No description provided for @failedToSubmitReport.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit report: {error}'**
  String failedToSubmitReport(String error);

  /// No description provided for @reportTarget.
  ///
  /// In en, this message translates to:
  /// **'Report {targetType}'**
  String reportTarget(String targetType);

  /// No description provided for @whyReportContent.
  ///
  /// In en, this message translates to:
  /// **'Why are you reporting this content?'**
  String get whyReportContent;

  /// No description provided for @additionalDetailsOptional.
  ///
  /// In en, this message translates to:
  /// **'Additional details (optional)'**
  String get additionalDetailsOptional;

  /// No description provided for @submitReport.
  ///
  /// In en, this message translates to:
  /// **'Submit report'**
  String get submitReport;

  /// No description provided for @reasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get reasonSpam;

  /// No description provided for @reasonOffensiveContent.
  ///
  /// In en, this message translates to:
  /// **'Offensive content'**
  String get reasonOffensiveContent;

  /// No description provided for @reasonInappropriateLanguage.
  ///
  /// In en, this message translates to:
  /// **'Inappropriate language'**
  String get reasonInappropriateLanguage;

  /// No description provided for @reasonHarassment.
  ///
  /// In en, this message translates to:
  /// **'Harassment'**
  String get reasonHarassment;

  /// No description provided for @reasonSpoiler.
  ///
  /// In en, this message translates to:
  /// **'Spoiler without warning'**
  String get reasonSpoiler;

  /// No description provided for @reasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get reasonOther;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;

  /// No description provided for @deleteChat.
  ///
  /// In en, this message translates to:
  /// **'Delete chat'**
  String get deleteChat;

  /// No description provided for @deleteChatTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete chat?'**
  String get deleteChatTitle;

  /// No description provided for @noConversationsYet.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet. Start from a user profile.'**
  String get noConversationsYet;

  /// No description provided for @postNotFoundOrDeleted.
  ///
  /// In en, this message translates to:
  /// **'Post not found or deleted'**
  String get postNotFoundOrDeleted;

  /// No description provided for @savedBooksTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Content'**
  String get savedBooksTitle;

  /// No description provided for @noSavedOrDownloadedBooksYet.
  ///
  /// In en, this message translates to:
  /// **'No saved or downloaded content yet.'**
  String get noSavedOrDownloadedBooksYet;

  /// No description provided for @dailyTopicNotFound.
  ///
  /// In en, this message translates to:
  /// **'Agaaz topic not found.'**
  String get dailyTopicNotFound;

  /// No description provided for @participateNow.
  ///
  /// In en, this message translates to:
  /// **'Participate now'**
  String get participateNow;

  /// No description provided for @noSubmissionsYet.
  ///
  /// In en, this message translates to:
  /// **'No submissions received yet.'**
  String get noSubmissionsYet;

  /// No description provided for @blockUser.
  ///
  /// In en, this message translates to:
  /// **'Block user'**
  String get blockUser;

  /// No description provided for @messageHint.
  ///
  /// In en, this message translates to:
  /// **'Message...'**
  String get messageHint;

  /// No description provided for @blockUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Block user?'**
  String get blockUserTitle;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @userBlocked.
  ///
  /// In en, this message translates to:
  /// **'User blocked.'**
  String get userBlocked;

  /// No description provided for @noRatings.
  ///
  /// In en, this message translates to:
  /// **'No ratings'**
  String get noRatings;

  /// No description provided for @removeSavedBookTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove saved content?'**
  String get removeSavedBookTitle;

  /// No description provided for @removeSavedBookBody.
  ///
  /// In en, this message translates to:
  /// **'The offline download will stay available unless you remove it separately.'**
  String get removeSavedBookBody;

  /// No description provided for @unsave.
  ///
  /// In en, this message translates to:
  /// **'Unsave'**
  String get unsave;

  /// No description provided for @bookSaved.
  ///
  /// In en, this message translates to:
  /// **'Content saved.'**
  String get bookSaved;

  /// No description provided for @downloadSavedBookTitle.
  ///
  /// In en, this message translates to:
  /// **'Download for offline reading?'**
  String get downloadSavedBookTitle;

  /// No description provided for @downloadSavedBookBody.
  ///
  /// In en, this message translates to:
  /// **'Keep this content available even when you are offline.'**
  String get downloadSavedBookBody;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @keep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get keep;

  /// No description provided for @bookSavedDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Content saved and downloaded for offline reading.'**
  String get bookSavedDownloaded;

  /// No description provided for @published.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get published;

  /// No description provided for @drafts.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get drafts;

  /// No description provided for @reads.
  ///
  /// In en, this message translates to:
  /// **'Reads'**
  String get reads;

  /// No description provided for @deleteDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete draft?'**
  String get deleteDraftTitle;

  /// No description provided for @deleteDraftBody.
  ///
  /// In en, this message translates to:
  /// **'This draft will be deleted.'**
  String get deleteDraftBody;

  /// No description provided for @draftDeleted.
  ///
  /// In en, this message translates to:
  /// **'Draft deleted.'**
  String get draftDeleted;

  /// No description provided for @deleteBook.
  ///
  /// In en, this message translates to:
  /// **'Delete Book'**
  String get deleteBook;

  /// No description provided for @deleteBookTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this book?'**
  String get deleteBookTitle;

  /// No description provided for @deleteBookBody.
  ///
  /// In en, this message translates to:
  /// **'This will delete the entire book and all of its chapters.'**
  String get deleteBookBody;

  /// No description provided for @deleteBookFinalTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this book permanently?'**
  String get deleteBookFinalTitle;

  /// No description provided for @deleteBookFinalBody.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone. You will lose all chapters of this book and their comments. You can keep this book as a draft and publish it whenever you want.'**
  String get deleteBookFinalBody;

  /// No description provided for @keepDraft.
  ///
  /// In en, this message translates to:
  /// **'Keep Draft'**
  String get keepDraft;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @bookDeleted.
  ///
  /// In en, this message translates to:
  /// **'Book deleted.'**
  String get bookDeleted;

  /// No description provided for @couldNotDeleteBook.
  ///
  /// In en, this message translates to:
  /// **'Could not delete book: {error}'**
  String couldNotDeleteBook(String error);

  /// No description provided for @removeCollabBeforeDelete.
  ///
  /// In en, this message translates to:
  /// **'Remove collaboration before deleting this draft.'**
  String get removeCollabBeforeDelete;

  /// No description provided for @deleteConversationBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the conversation from your messages.'**
  String get deleteConversationBody;

  /// No description provided for @failedToLoadSavedBooks.
  ///
  /// In en, this message translates to:
  /// **'Failed to load saved content: {error}'**
  String failedToLoadSavedBooks(String error);

  /// No description provided for @failedToLoadPost.
  ///
  /// In en, this message translates to:
  /// **'Failed to load post: {error}'**
  String failedToLoadPost(String error);

  /// No description provided for @failedToLoadComments.
  ///
  /// In en, this message translates to:
  /// **'Failed to load comments: {error}'**
  String failedToLoadComments(String error);

  /// No description provided for @noFollowersYet.
  ///
  /// In en, this message translates to:
  /// **'No {title} yet.'**
  String noFollowersYet(String title);

  /// No description provided for @failedToLoadTitle.
  ///
  /// In en, this message translates to:
  /// **'Failed to load {title}: {error}'**
  String failedToLoadTitle(String title, String error);

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @noNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get noNotificationsYet;

  /// No description provided for @noMessageNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No message notifications yet'**
  String get noMessageNotificationsYet;

  /// No description provided for @noPostNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No post notifications yet'**
  String get noPostNotificationsYet;

  /// No description provided for @noBookNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No content notifications yet'**
  String get noBookNotificationsYet;

  /// No description provided for @notificationContentFilter.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get notificationContentFilter;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// Shown when saving a content fails
  ///
  /// In en, this message translates to:
  /// **'Save failed: {error}'**
  String saveFailed(String error);

  /// No description provided for @writerDashboard.
  ///
  /// In en, this message translates to:
  /// **'Writer Dashboard'**
  String get writerDashboard;

  /// No description provided for @socialStudio.
  ///
  /// In en, this message translates to:
  /// **'Social Studio'**
  String get socialStudio;

  /// No description provided for @socialStudioEyebrow.
  ///
  /// In en, this message translates to:
  /// **'WREADOM PUBLISH'**
  String get socialStudioEyebrow;

  /// No description provided for @socialStudioDescription.
  ///
  /// In en, this message translates to:
  /// **'Create book reels and prepare your manuscript for publishing.'**
  String get socialStudioDescription;

  /// No description provided for @socialStudioReels.
  ///
  /// In en, this message translates to:
  /// **'Book reels'**
  String get socialStudioReels;

  /// No description provided for @socialStudioManuscript.
  ///
  /// In en, this message translates to:
  /// **'Publish-ready manuscript'**
  String get socialStudioManuscript;

  /// No description provided for @socialStudioEligibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Made for your published originals'**
  String get socialStudioEligibilityTitle;

  /// No description provided for @socialStudioEligibilityBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in at Wreadom Publish to work with books you authored, published, and marked as original.'**
  String get socialStudioEligibilityBody;

  /// No description provided for @socialStudioWhatYouCanCreate.
  ///
  /// In en, this message translates to:
  /// **'What you can create'**
  String get socialStudioWhatYouCanCreate;

  /// No description provided for @socialStudioReelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Branded book reels'**
  String get socialStudioReelsTitle;

  /// No description provided for @socialStudioReelsBody.
  ///
  /// In en, this message translates to:
  /// **'Turn your cover, title, selected excerpts, and author profile into an MP4 reel.'**
  String get socialStudioReelsBody;

  /// No description provided for @socialStudioCarouselTitle.
  ///
  /// In en, this message translates to:
  /// **'Carousels and slides'**
  String get socialStudioCarouselTitle;

  /// No description provided for @socialStudioCarouselBody.
  ///
  /// In en, this message translates to:
  /// **'Export a complete image carousel or download individual promotional slides.'**
  String get socialStudioCarouselBody;

  /// No description provided for @socialStudioCaptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Captions and hashtags'**
  String get socialStudioCaptionTitle;

  /// No description provided for @socialStudioCaptionBody.
  ///
  /// In en, this message translates to:
  /// **'Generate ready-to-copy promotional captions and relevant hashtags for your book.'**
  String get socialStudioCaptionBody;

  /// No description provided for @socialStudioPrintTitle.
  ///
  /// In en, this message translates to:
  /// **'Print & Publish'**
  String get socialStudioPrintTitle;

  /// No description provided for @socialStudioPrintBody.
  ///
  /// In en, this message translates to:
  /// **'Prepare a publication-ready DOCX manuscript and download your book cover.'**
  String get socialStudioPrintBody;

  /// No description provided for @socialStudioHowItWorks.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get socialStudioHowItWorks;

  /// No description provided for @socialStudioStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Choose a published book'**
  String get socialStudioStep1Title;

  /// No description provided for @socialStudioStep1Body.
  ///
  /// In en, this message translates to:
  /// **'Social Studio securely shows only your eligible published original works.'**
  String get socialStudioStep1Body;

  /// No description provided for @socialStudioStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Select and style excerpts'**
  String get socialStudioStep2Title;

  /// No description provided for @socialStudioStep2Body.
  ///
  /// In en, this message translates to:
  /// **'Pick chapter text, arrange slides, choose backgrounds, and preview the result.'**
  String get socialStudioStep2Body;

  /// No description provided for @socialStudioStep3Title.
  ///
  /// In en, this message translates to:
  /// **'Export and share'**
  String get socialStudioStep3Title;

  /// No description provided for @socialStudioStep3Body.
  ///
  /// In en, this message translates to:
  /// **'Download reels, carousels, slides, captions, or your print-ready manuscript.'**
  String get socialStudioStep3Body;

  /// No description provided for @socialStudioInstagramTitle.
  ///
  /// In en, this message translates to:
  /// **'Grow together on Instagram'**
  String get socialStudioInstagramTitle;

  /// No description provided for @socialStudioInstagramBody.
  ///
  /// In en, this message translates to:
  /// **'After publishing your reel or post, invite @wreadom.in as a collaborator to help showcase your work.'**
  String get socialStudioInstagramBody;

  /// No description provided for @openSocialStudio.
  ///
  /// In en, this message translates to:
  /// **'Open Social Studio'**
  String get openSocialStudio;

  /// No description provided for @couldNotOpenSocialStudio.
  ///
  /// In en, this message translates to:
  /// **'Could not open Social Studio.'**
  String get couldNotOpenSocialStudio;

  /// No description provided for @createContent.
  ///
  /// In en, this message translates to:
  /// **'Create Content'**
  String get createContent;

  /// No description provided for @noPublishedStoriesYet.
  ///
  /// In en, this message translates to:
  /// **'No published stories yet'**
  String get noPublishedStoriesYet;

  /// No description provided for @noDraftsYet.
  ///
  /// In en, this message translates to:
  /// **'No drafts yet'**
  String get noDraftsYet;

  /// No description provided for @draft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get draft;

  /// No description provided for @lastUpdate.
  ///
  /// In en, this message translates to:
  /// **'Last update'**
  String get lastUpdate;

  /// No description provided for @publishedOn.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get publishedOn;

  /// No description provided for @editStory.
  ///
  /// In en, this message translates to:
  /// **'Edit story'**
  String get editStory;

  /// No description provided for @collaboration.
  ///
  /// In en, this message translates to:
  /// **'Collaboration'**
  String get collaboration;

  /// No description provided for @collab.
  ///
  /// In en, this message translates to:
  /// **'Collab'**
  String get collab;

  /// No description provided for @collabAcceptedDescription.
  ///
  /// In en, this message translates to:
  /// **'Accepted collaboration. Both authors can edit this content.'**
  String get collabAcceptedDescription;

  /// No description provided for @collabPendingDescription.
  ///
  /// In en, this message translates to:
  /// **'Request pending. The co-author can preview and respond.'**
  String get collabPendingDescription;

  /// No description provided for @collabInviteDescription.
  ///
  /// In en, this message translates to:
  /// **'Invite one followed author to co-write this content.'**
  String get collabInviteDescription;

  /// No description provided for @collabLoadAuthorsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load followed authors.'**
  String get collabLoadAuthorsFailed;

  /// No description provided for @collabFollowAuthorFirst.
  ///
  /// In en, this message translates to:
  /// **'Follow an author first to invite them.'**
  String get collabFollowAuthorFirst;

  /// No description provided for @collabEditWarning.
  ///
  /// In en, this message translates to:
  /// **'The co-author will be able to edit this content, remove chapters, and draft or unpublish the content.'**
  String get collabEditWarning;

  /// No description provided for @collabBookInfo.
  ///
  /// In en, this message translates to:
  /// **'This content is a collaboration. Both authors can write and edit it.'**
  String get collabBookInfo;

  /// No description provided for @selectCoAuthorBeforeSaving.
  ///
  /// In en, this message translates to:
  /// **'Select a co-author before saving collaboration.'**
  String get selectCoAuthorBeforeSaving;

  /// No description provided for @coAuthor.
  ///
  /// In en, this message translates to:
  /// **'Co-author'**
  String get coAuthor;

  /// No description provided for @wantsToCollaborate.
  ///
  /// In en, this message translates to:
  /// **'wants to collaborate with you.'**
  String get wantsToCollaborate;

  /// No description provided for @removedYouAsCoAuthor.
  ///
  /// In en, this message translates to:
  /// **'removed you as co-author.'**
  String get removedYouAsCoAuthor;

  /// No description provided for @removedThemselfAsCoAuthor.
  ///
  /// In en, this message translates to:
  /// **'removed themselves as co-author.'**
  String get removedThemselfAsCoAuthor;

  /// Shown when deleting a draft fails
  ///
  /// In en, this message translates to:
  /// **'Could not delete draft: {error}'**
  String couldNotDeleteDraft(String error);

  /// No description provided for @welcomeBackComma.
  ///
  /// In en, this message translates to:
  /// **'Welcome back,'**
  String get welcomeBackComma;

  /// No description provided for @aboutThisTopic.
  ///
  /// In en, this message translates to:
  /// **'About this topic'**
  String get aboutThisTopic;

  /// No description provided for @submissionsReceived.
  ///
  /// In en, this message translates to:
  /// **'Submissions received'**
  String get submissionsReceived;

  /// Shown when daily topic cannot load
  ///
  /// In en, this message translates to:
  /// **'Failed to load topic: {error}'**
  String failedToLoadTopic(String error);

  /// Share text for a daily topic
  ///
  /// In en, this message translates to:
  /// **'Write on \"{topic}\" on Wreadom: {link}'**
  String writeOnDailyTopic(String topic, String link);

  /// Shown when submissions cannot load
  ///
  /// In en, this message translates to:
  /// **'Failed to load submissions: {error}'**
  String failedToLoadSubmissions(String error);

  /// No description provided for @cannotSendMessages.
  ///
  /// In en, this message translates to:
  /// **'You can\'t send messages in this conversation.'**
  String get cannotSendMessages;

  /// No description provided for @oneMessageAllowed.
  ///
  /// In en, this message translates to:
  /// **'Only one message allowed unless the recipient replies.'**
  String get oneMessageAllowed;

  /// No description provided for @blockUserBody.
  ///
  /// In en, this message translates to:
  /// **'They will no longer be able to send messages in this conversation.'**
  String get blockUserBody;

  /// No description provided for @sentYouAMessage.
  ///
  /// In en, this message translates to:
  /// **'sent you a message.'**
  String get sentYouAMessage;

  /// No description provided for @sentYouBook.
  ///
  /// In en, this message translates to:
  /// **'sent you content.'**
  String get sentYouBook;

  /// No description provided for @targetComment.
  ///
  /// In en, this message translates to:
  /// **'Target comment'**
  String get targetComment;

  /// No description provided for @fromNotifications.
  ///
  /// In en, this message translates to:
  /// **'from notifications'**
  String get fromNotifications;

  /// No description provided for @removeReadingHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from read history?'**
  String get removeReadingHistoryTitle;

  /// No description provided for @removeReadingHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'This only removes the content from your read history.'**
  String get removeReadingHistoryBody;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'I got it'**
  String get gotIt;

  /// No description provided for @swipeHintBookComments.
  ///
  /// In en, this message translates to:
  /// **'Swipe comments left or right to reveal actions.'**
  String get swipeHintBookComments;

  /// No description provided for @swipeHintMessages.
  ///
  /// In en, this message translates to:
  /// **'Swipe message rows to reveal available actions.'**
  String get swipeHintMessages;

  /// No description provided for @sentMessage.
  ///
  /// In en, this message translates to:
  /// **'Message sent'**
  String get sentMessage;

  /// No description provided for @viewComments.
  ///
  /// In en, this message translates to:
  /// **'View Comments'**
  String get viewComments;

  /// No description provided for @writeReview.
  ///
  /// In en, this message translates to:
  /// **'Write Review'**
  String get writeReview;

  /// No description provided for @deleteChapter.
  ///
  /// In en, this message translates to:
  /// **'Delete chapter'**
  String get deleteChapter;

  /// No description provided for @deleteChapterTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete chapter?'**
  String get deleteChapterTitle;

  /// No description provided for @versionHistory.
  ///
  /// In en, this message translates to:
  /// **'Version history'**
  String get versionHistory;

  /// No description provided for @versionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 version} other{{count} versions}}'**
  String versionCount(int count);

  /// No description provided for @currentVersion.
  ///
  /// In en, this message translates to:
  /// **'Current version'**
  String get currentVersion;

  /// No description provided for @previousVersion.
  ///
  /// In en, this message translates to:
  /// **'Version #{number}'**
  String previousVersion(int number);

  /// No description provided for @restoreVersion.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreVersion;

  /// No description provided for @restoreVersionTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this version?'**
  String get restoreVersionTitle;

  /// No description provided for @restoreVersionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Current content will be saved as a new version before this version is restored.'**
  String get restoreVersionConfirm;

  /// No description provided for @noChapterVersionsYet.
  ///
  /// In en, this message translates to:
  /// **'No previous versions yet.'**
  String get noChapterVersionsYet;

  /// No description provided for @versionHistoryHelp.
  ///
  /// In en, this message translates to:
  /// **'Versions are created automatically after significant changes or about every 5 minutes. The last 10 versions are kept.'**
  String get versionHistoryHelp;

  /// No description provided for @unknownTime.
  ///
  /// In en, this message translates to:
  /// **'Unknown time'**
  String get unknownTime;

  /// No description provided for @unsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get unsavedChanges;

  /// No description provided for @draftSaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved'**
  String get draftSaved;

  /// No description provided for @noSavedBooksYet.
  ///
  /// In en, this message translates to:
  /// **'No saved content yet.'**
  String get noSavedBooksYet;

  /// No description provided for @noDownloadedBooksYet.
  ///
  /// In en, this message translates to:
  /// **'No downloaded content yet.'**
  String get noDownloadedBooksYet;

  /// No description provided for @failedToLoadDownloadedBooks.
  ///
  /// In en, this message translates to:
  /// **'Failed to load downloaded content: {error}'**
  String failedToLoadDownloadedBooks(String error);

  /// No description provided for @downloadedOn.
  ///
  /// In en, this message translates to:
  /// **'Downloaded {date}'**
  String downloadedOn(String date);

  /// No description provided for @removeDownloadedBookTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove download?'**
  String get removeDownloadedBookTitle;

  /// No description provided for @removeDownloadedBookBody.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{title}\" from offline storage.'**
  String removeDownloadedBookBody(String title);

  /// No description provided for @downloadRemoved.
  ///
  /// In en, this message translates to:
  /// **'Download removed.'**
  String get downloadRemoved;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Wreadom'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeTagline.
  ///
  /// In en, this message translates to:
  /// **'Where every voice has a story.'**
  String get onboardingWelcomeTagline;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Read unforgettable books, publish your own work, and connect with a community built for modern bibliophiles and aspiring authors.'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingWelcomeBulletRead.
  ///
  /// In en, this message translates to:
  /// **'Find new worlds to read and listen to.'**
  String get onboardingWelcomeBulletRead;

  /// No description provided for @onboardingWelcomeBulletWrite.
  ///
  /// In en, this message translates to:
  /// **'Turn drafts into published stories.'**
  String get onboardingWelcomeBulletWrite;

  /// No description provided for @onboardingWelcomeBulletConnect.
  ///
  /// In en, this message translates to:
  /// **'Meet readers, writers, and collaborators.'**
  String get onboardingWelcomeBulletConnect;

  /// No description provided for @onboardingReadersTitle.
  ///
  /// In en, this message translates to:
  /// **'For readers'**
  String get onboardingReadersTitle;

  /// No description provided for @onboardingReadersBody.
  ///
  /// In en, this message translates to:
  /// **'Discover originals, classics, Internet Archive books, and fresh posts from the writers you follow.'**
  String get onboardingReadersBody;

  /// No description provided for @onboardingReadersBulletDiscover.
  ///
  /// In en, this message translates to:
  /// **'Browse books, categories, trending works, and personalized feeds.'**
  String get onboardingReadersBulletDiscover;

  /// No description provided for @onboardingReadersBulletListen.
  ///
  /// In en, this message translates to:
  /// **'Use text-to-speech to listen when you are on the go.'**
  String get onboardingReadersBulletListen;

  /// No description provided for @onboardingReadersBulletOffline.
  ///
  /// In en, this message translates to:
  /// **'Save books, bookmarks, and reading progress for offline moments.'**
  String get onboardingReadersBulletOffline;

  /// No description provided for @onboardingReadersBulletVoice.
  ///
  /// In en, this message translates to:
  /// **'Leave audio comments when typing is not enough.'**
  String get onboardingReadersBulletVoice;

  /// No description provided for @onboardingAuthorsTitle.
  ///
  /// In en, this message translates to:
  /// **'For authors'**
  String get onboardingAuthorsTitle;

  /// No description provided for @onboardingAuthorsBody.
  ///
  /// In en, this message translates to:
  /// **'Move from blank page to published author with tools made for writing, planning, and growing an audience.'**
  String get onboardingAuthorsBody;

  /// No description provided for @onboardingAuthorsBulletTools.
  ///
  /// In en, this message translates to:
  /// **'Draft in Writer Pad with rich writing tools.'**
  String get onboardingAuthorsBulletTools;

  /// No description provided for @onboardingAuthorsBulletCollab.
  ///
  /// In en, this message translates to:
  /// **'Invite co-authors and build stories together.'**
  String get onboardingAuthorsBulletCollab;

  /// No description provided for @onboardingAuthorsBulletInspiration.
  ///
  /// In en, this message translates to:
  /// **'Use daily topics, prompts, and competitions for fresh momentum.'**
  String get onboardingAuthorsBulletInspiration;

  /// No description provided for @onboardingAuthorsBulletDashboard.
  ///
  /// In en, this message translates to:
  /// **'Track published works and reader growth from the writer dashboard.'**
  String get onboardingAuthorsBulletDashboard;

  /// No description provided for @onboardingCommunityTitle.
  ///
  /// In en, this message translates to:
  /// **'Join the conversation'**
  String get onboardingCommunityTitle;

  /// No description provided for @onboardingCommunityBody.
  ///
  /// In en, this message translates to:
  /// **'React to stories, share your thoughts, and build real connections around the books and creators you love.'**
  String get onboardingCommunityBody;

  /// No description provided for @onboardingCommunityBulletReact.
  ///
  /// In en, this message translates to:
  /// **'Like, comment, share, and reply in the community feed.'**
  String get onboardingCommunityBulletReact;

  /// No description provided for @onboardingCommunityBulletFollow.
  ///
  /// In en, this message translates to:
  /// **'Follow favorite authors and get updates when they publish.'**
  String get onboardingCommunityBulletFollow;

  /// No description provided for @onboardingCommunityBulletMessage.
  ///
  /// In en, this message translates to:
  /// **'Send private messages to readers, writers, and collaborators.'**
  String get onboardingCommunityBulletMessage;

  /// No description provided for @noPostsYetStartSharing.
  ///
  /// In en, this message translates to:
  /// **'No posts yet.\nStart sharing your reading journey!'**
  String get noPostsYetStartSharing;

  /// No description provided for @changeProfilePicture.
  ///
  /// In en, this message translates to:
  /// **'Change profile picture'**
  String get changeProfilePicture;

  /// No description provided for @changeCoverPicture.
  ///
  /// In en, this message translates to:
  /// **'Change cover picture'**
  String get changeCoverPicture;

  /// No description provided for @profilePictureUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile picture updated.'**
  String get profilePictureUpdated;

  /// No description provided for @coverPictureUpdated.
  ///
  /// In en, this message translates to:
  /// **'Cover picture updated.'**
  String get coverPictureUpdated;

  /// No description provided for @couldNotUpdatePicture.
  ///
  /// In en, this message translates to:
  /// **'Could not update picture: {error}'**
  String couldNotUpdatePicture(String error);

  /// No description provided for @writerWritingEditor.
  ///
  /// In en, this message translates to:
  /// **'Writing Editor'**
  String get writerWritingEditor;

  /// No description provided for @writerContentDetails.
  ///
  /// In en, this message translates to:
  /// **'Content Details'**
  String get writerContentDetails;

  /// No description provided for @writerSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get writerSaving;

  /// No description provided for @writerConvertToDraft.
  ///
  /// In en, this message translates to:
  /// **'Convert to Draft'**
  String get writerConvertToDraft;

  /// No description provided for @writerDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get writerDraft;

  /// No description provided for @writerNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get writerNext;

  /// No description provided for @writerPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get writerPublish;

  /// No description provided for @postToFeed.
  ///
  /// In en, this message translates to:
  /// **'Post to Feed'**
  String get postToFeed;

  /// No description provided for @printBook.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get printBook;

  /// No description provided for @couldNotOpenPrintPage.
  ///
  /// In en, this message translates to:
  /// **'Could not open the print page.'**
  String get couldNotOpenPrintPage;

  /// No description provided for @writerChapterTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Chapter {number} title'**
  String writerChapterTitleHint(int number);

  /// No description provided for @writerChapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get writerChapters;

  /// No description provided for @writerStartWriting.
  ///
  /// In en, this message translates to:
  /// **'Start writing...'**
  String get writerStartWriting;

  /// No description provided for @writerContentIdentity.
  ///
  /// In en, this message translates to:
  /// **'Content identity'**
  String get writerContentIdentity;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @synopsis.
  ///
  /// In en, this message translates to:
  /// **'Synopsis'**
  String get synopsis;

  /// No description provided for @writerTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Give your work a title'**
  String get writerTitleHint;

  /// No description provided for @writerSynopsisHint.
  ///
  /// In en, this message translates to:
  /// **'A short pitch for readers'**
  String get writerSynopsisHint;

  /// No description provided for @writerCoverOptional.
  ///
  /// In en, this message translates to:
  /// **'Cover (optional)'**
  String get writerCoverOptional;

  /// No description provided for @writerUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get writerUploading;

  /// No description provided for @writerUploadCover.
  ///
  /// In en, this message translates to:
  /// **'Upload cover'**
  String get writerUploadCover;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @writerDiscovery.
  ///
  /// In en, this message translates to:
  /// **'Discovery'**
  String get writerDiscovery;

  /// No description provided for @contentType.
  ///
  /// In en, this message translates to:
  /// **'Content type'**
  String get contentType;

  /// No description provided for @contentTypeStory.
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get contentTypeStory;

  /// No description provided for @contentTypePoem.
  ///
  /// In en, this message translates to:
  /// **'Poem'**
  String get contentTypePoem;

  /// No description provided for @contentTypeArticle.
  ///
  /// In en, this message translates to:
  /// **'Article'**
  String get contentTypeArticle;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @topicsOptional.
  ///
  /// In en, this message translates to:
  /// **'Topics (optional)'**
  String get topicsOptional;

  /// No description provided for @topicsHint.
  ///
  /// In en, this message translates to:
  /// **'Type a topic'**
  String get topicsHint;

  /// No description provided for @publishContent.
  ///
  /// In en, this message translates to:
  /// **'Publish Content'**
  String get publishContent;

  /// No description provided for @saveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save Draft'**
  String get saveDraft;

  /// No description provided for @insertImage.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get insertImage;

  /// No description provided for @insertMedia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get insertMedia;

  /// No description provided for @aiEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit with AI'**
  String get aiEdit;

  /// No description provided for @couldNotOpenChatGpt.
  ///
  /// In en, this message translates to:
  /// **'Could not open ChatGPT.'**
  String get couldNotOpenChatGpt;

  /// No description provided for @aiPromptCopiedForChatGpt.
  ///
  /// In en, this message translates to:
  /// **'Prompt and text copied. Paste it in ChatGPT.'**
  String get aiPromptCopiedForChatGpt;

  /// No description provided for @aiPromptCopiedButCouldNotOpenChatGpt.
  ///
  /// In en, this message translates to:
  /// **'Prompt and text copied, but ChatGPT could not be opened.'**
  String get aiPromptCopiedButCouldNotOpenChatGpt;

  /// No description provided for @aiEditDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Text copied'**
  String get aiEditDialogTitle;

  /// No description provided for @aiEditDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Your text and editing instructions are copied. Choose an AI app, then paste to edit this text.'**
  String get aiEditDialogBody;

  /// No description provided for @aiPromptCopiedForAiApp.
  ///
  /// In en, this message translates to:
  /// **'Text copied. Paste it in {appName} to edit.'**
  String aiPromptCopiedForAiApp(String appName);

  /// No description provided for @aiPromptCopiedButCouldNotOpenAiApp.
  ///
  /// In en, this message translates to:
  /// **'Text copied, but {appName} could not be opened.'**
  String aiPromptCopiedButCouldNotOpenAiApp(String appName);

  /// No description provided for @deleteChapterBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the chapter from this draft.'**
  String get deleteChapterBody;

  /// No description provided for @signInBeforeUploadingImages.
  ///
  /// In en, this message translates to:
  /// **'Sign in before uploading images.'**
  String get signInBeforeUploadingImages;

  /// No description provided for @imageInserted.
  ///
  /// In en, this message translates to:
  /// **'Image inserted.'**
  String get imageInserted;

  /// No description provided for @couldNotUploadImage.
  ///
  /// In en, this message translates to:
  /// **'Could not upload image: {error}'**
  String couldNotUploadImage(String error);

  /// No description provided for @signInBeforeUploadingCover.
  ///
  /// In en, this message translates to:
  /// **'Sign in before uploading a cover.'**
  String get signInBeforeUploadingCover;

  /// No description provided for @coverUploaded.
  ///
  /// In en, this message translates to:
  /// **'Cover uploaded.'**
  String get coverUploaded;

  /// No description provided for @couldNotUploadCover.
  ///
  /// In en, this message translates to:
  /// **'Could not upload cover: {error}'**
  String couldNotUploadCover(String error);

  /// No description provided for @writerMediaUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'YouTube, Instagram, or Spotify URL'**
  String get writerMediaUrlLabel;

  /// No description provided for @insert.
  ///
  /// In en, this message translates to:
  /// **'Insert'**
  String get insert;

  /// No description provided for @unsupportedLinksInsertedAsPlainText.
  ///
  /// In en, this message translates to:
  /// **'Unsupported links are inserted as plain text.'**
  String get unsupportedLinksInsertedAsPlainText;

  /// No description provided for @addTitleBeforeSaving.
  ///
  /// In en, this message translates to:
  /// **'Add a title before saving.'**
  String get addTitleBeforeSaving;

  /// No description provided for @writerPublishing.
  ///
  /// In en, this message translates to:
  /// **'Publishing...'**
  String get writerPublishing;

  /// No description provided for @writerSavingDraft.
  ///
  /// In en, this message translates to:
  /// **'Saving draft...'**
  String get writerSavingDraft;

  /// No description provided for @writerPublishedStatus.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get writerPublishedStatus;

  /// No description provided for @storyPublished.
  ///
  /// In en, this message translates to:
  /// **'Story published.'**
  String get storyPublished;

  /// No description provided for @couldNotSave.
  ///
  /// In en, this message translates to:
  /// **'Could not save: {error}'**
  String couldNotSave(String error);

  /// No description provided for @savedOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Saved on device'**
  String get savedOnDevice;

  /// No description provided for @hiddenChapter.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get hiddenChapter;

  /// No description provided for @hideChapter.
  ///
  /// In en, this message translates to:
  /// **'Hide chapter'**
  String get hideChapter;

  /// No description provided for @showChapter.
  ///
  /// In en, this message translates to:
  /// **'Show chapter'**
  String get showChapter;

  /// No description provided for @keepOneChapterVisible.
  ///
  /// In en, this message translates to:
  /// **'A published book must keep at least one chapter visible.'**
  String get keepOneChapterVisible;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @couldNotSaveBeforeExit.
  ///
  /// In en, this message translates to:
  /// **'Your changes could not be saved. Please try again before leaving.'**
  String get couldNotSaveBeforeExit;

  /// No description provided for @exitSaveFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Save failed'**
  String get exitSaveFailedTitle;

  /// No description provided for @exitSaveFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Your latest changes could not be saved online. You can try saving again or exit without saving.'**
  String get exitSaveFailedBody;

  /// No description provided for @saveAgain.
  ///
  /// In en, this message translates to:
  /// **'Save again'**
  String get saveAgain;

  /// No description provided for @exitWithoutSaving.
  ///
  /// In en, this message translates to:
  /// **'Exit without saving'**
  String get exitWithoutSaving;

  /// No description provided for @localSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Local save failed'**
  String get localSaveFailed;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @unfollow.
  ///
  /// In en, this message translates to:
  /// **'Unfollow'**
  String get unfollow;

  /// No description provided for @signInToContinueAction.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue.'**
  String get signInToContinueAction;

  /// No description provided for @followActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update follow: {error}'**
  String followActionFailed(String error);

  /// No description provided for @startedFollowingYou.
  ///
  /// In en, this message translates to:
  /// **'started following you.'**
  String get startedFollowingYou;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @chapterOverview.
  ///
  /// In en, this message translates to:
  /// **'Chapter overview'**
  String get chapterOverview;

  /// No description provided for @chapterCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chapter} other{{count} chapters}}'**
  String chapterCount(int count);

  /// No description provided for @addNewChapter.
  ///
  /// In en, this message translates to:
  /// **'Add new chapter'**
  String get addNewChapter;

  /// No description provided for @importFromDrafts.
  ///
  /// In en, this message translates to:
  /// **'Import from drafts'**
  String get importFromDrafts;

  /// No description provided for @importSelectedDrafts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Import 1 draft} other{Import {count} drafts}}'**
  String importSelectedDrafts(int count);

  /// No description provided for @noSingleChapterDraftsToImport.
  ///
  /// In en, this message translates to:
  /// **'No single-chapter drafts to import.'**
  String get noSingleChapterDraftsToImport;

  /// No description provided for @draftsImportedAsChapters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Draft imported as a chapter.} other{{count} drafts imported as chapters.}}'**
  String draftsImportedAsChapters(int count);

  /// No description provided for @couldNotImportDrafts.
  ///
  /// In en, this message translates to:
  /// **'Could not import drafts: {error}'**
  String couldNotImportDrafts(String error);

  /// No description provided for @moveChapterToDraftsTitle.
  ///
  /// In en, this message translates to:
  /// **'Move chapter to drafts?'**
  String get moveChapterToDraftsTitle;

  /// No description provided for @moveChapterToDraftsBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the chapter from this content and saves it as a single-chapter draft. Comments on this chapter will move with it.'**
  String get moveChapterToDraftsBody;

  /// No description provided for @moveToDrafts.
  ///
  /// In en, this message translates to:
  /// **'Move to drafts'**
  String get moveToDrafts;

  /// No description provided for @deleteChapterMoveBody.
  ///
  /// In en, this message translates to:
  /// **'This chapter will be removed from this content and moved to drafts as a single-chapter draft. Its comments will move with it.'**
  String get deleteChapterMoveBody;

  /// No description provided for @chapterMovedToDrafts.
  ///
  /// In en, this message translates to:
  /// **'Chapter moved to drafts.'**
  String get chapterMovedToDrafts;

  /// No description provided for @couldNotMoveChapterToDrafts.
  ///
  /// In en, this message translates to:
  /// **'Could not move chapter to drafts: {error}'**
  String couldNotMoveChapterToDrafts(String error);

  /// No description provided for @noContentYet.
  ///
  /// In en, this message translates to:
  /// **'No content yet'**
  String get noContentYet;

  /// No description provided for @editing.
  ///
  /// In en, this message translates to:
  /// **'Editing'**
  String get editing;

  /// No description provided for @wordCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 word} other{{count} words}}'**
  String wordCountLabel(int count);

  /// No description provided for @writerSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Save failed'**
  String get writerSaveFailed;

  /// No description provided for @untitledStory.
  ///
  /// In en, this message translates to:
  /// **'Untitled content'**
  String get untitledStory;

  /// No description provided for @publishedBookNotification.
  ///
  /// In en, this message translates to:
  /// **'published \"{title}\".'**
  String publishedBookNotification(String title);

  /// No description provided for @publishedChapterNotification.
  ///
  /// In en, this message translates to:
  /// **'published chapter \"{chapterTitle}\" to \"{contentTitle}\".'**
  String publishedChapterNotification(String chapterTitle, String contentTitle);

  /// No description provided for @repliedToYourBookComment.
  ///
  /// In en, this message translates to:
  /// **'replied to your content comment.'**
  String get repliedToYourBookComment;

  /// No description provided for @repliedToContentReviewNotification.
  ///
  /// In en, this message translates to:
  /// **'replied to your review on \"{title}\".'**
  String repliedToContentReviewNotification(String title);

  /// No description provided for @commentedOnYourContent.
  ///
  /// In en, this message translates to:
  /// **'commented on your content.'**
  String get commentedOnYourContent;

  /// No description provided for @commentedOnContentNotification.
  ///
  /// In en, this message translates to:
  /// **'commented on \"{title}\".'**
  String commentedOnContentNotification(String title);

  /// No description provided for @reviewedYourBook.
  ///
  /// In en, this message translates to:
  /// **'reviewed your content.'**
  String get reviewedYourBook;

  /// No description provided for @reviewedContentNotification.
  ///
  /// In en, this message translates to:
  /// **'reviewed \"{title}\".'**
  String reviewedContentNotification(String title);

  /// No description provided for @reviewedChapterNotification.
  ///
  /// In en, this message translates to:
  /// **'reviewed \"{chapterTitle}\" of \"{contentTitle}\".'**
  String reviewedChapterNotification(String chapterTitle, String contentTitle);

  /// No description provided for @updatedReviewOnYourBook.
  ///
  /// In en, this message translates to:
  /// **'updated a review on your content.'**
  String get updatedReviewOnYourBook;

  /// No description provided for @authorsCannotReviewOwnBook.
  ///
  /// In en, this message translates to:
  /// **'Authors cannot review their own content.'**
  String get authorsCannotReviewOwnBook;

  /// No description provided for @feedTypePost.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get feedTypePost;

  /// No description provided for @feedTypeComment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get feedTypeComment;

  /// No description provided for @feedTypeQuote.
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get feedTypeQuote;

  /// No description provided for @feedTypeReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get feedTypeReview;

  /// No description provided for @feedTypeTestimony.
  ///
  /// In en, this message translates to:
  /// **'Testimony'**
  String get feedTypeTestimony;

  /// No description provided for @feedTypeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get feedTypeAll;

  /// No description provided for @feedTypeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get feedTypeQuestion;

  /// No description provided for @noRatingsYet.
  ///
  /// In en, this message translates to:
  /// **'No ratings yet'**
  String get noRatingsYet;

  /// No description provided for @ratingMetric.
  ///
  /// In en, this message translates to:
  /// **'{rating} rating'**
  String ratingMetric(String rating);

  /// No description provided for @readsMetric.
  ///
  /// In en, this message translates to:
  /// **'{count} reads'**
  String readsMetric(String count);

  /// No description provided for @worksMetric.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 work} other{{count} works}}'**
  String worksMetric(int count);

  /// No description provided for @helpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpTitle;

  /// No description provided for @helpSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for help topics...'**
  String get helpSearchHint;

  /// No description provided for @helpCategoryReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get helpCategoryReading;

  /// No description provided for @helpCategoryWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get helpCategoryWriting;

  /// No description provided for @helpCategoryDiscovery.
  ///
  /// In en, this message translates to:
  /// **'Discovery'**
  String get helpCategoryDiscovery;

  /// No description provided for @helpCategoryCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get helpCategoryCommunity;

  /// No description provided for @helpCategoryAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get helpCategoryAccount;

  /// No description provided for @helpCategoryCollaboration.
  ///
  /// In en, this message translates to:
  /// **'Collaboration'**
  String get helpCategoryCollaboration;

  /// No description provided for @faqCustomizeReaderQ.
  ///
  /// In en, this message translates to:
  /// **'How do I customize the reader?'**
  String get faqCustomizeReaderQ;

  /// No description provided for @faqCustomizeReaderA.
  ///
  /// In en, this message translates to:
  /// **'Open any content and tap the \'Aa\' icon in the top toolbar. You can change the font size, switch between Serif and Sans fonts, and choose a theme (Light, Sepia, or Dark).'**
  String get faqCustomizeReaderA;

  /// No description provided for @faqOfflineReadingQ.
  ///
  /// In en, this message translates to:
  /// **'Can I read content offline?'**
  String get faqOfflineReadingQ;

  /// No description provided for @faqOfflineReadingA.
  ///
  /// In en, this message translates to:
  /// **'Yes! Tap the download icon on the content details page. Once downloaded, you can access it from your \'Saved\' tab even without an internet connection.'**
  String get faqOfflineReadingA;

  /// No description provided for @faqBookmarksQ.
  ///
  /// In en, this message translates to:
  /// **'How do bookmarks work?'**
  String get faqBookmarksQ;

  /// No description provided for @faqBookmarksA.
  ///
  /// In en, this message translates to:
  /// **'Wreadom automatically saves your progress as you read. To manually mark a specific spot, tap the bookmark icon in the reader\'s top toolbar.'**
  String get faqBookmarksA;

  /// No description provided for @faqQuoteCommentQ.
  ///
  /// In en, this message translates to:
  /// **'What is \'Quote & Comment\'?'**
  String get faqQuoteCommentQ;

  /// No description provided for @faqQuoteCommentA.
  ///
  /// In en, this message translates to:
  /// **'Highlight any text in content to see the selection menu. You can \'Quote & Comment\' to share your thoughts on a specific passage with the community.'**
  String get faqQuoteCommentA;

  /// No description provided for @faqStartStoryQ.
  ///
  /// In en, this message translates to:
  /// **'How do I start a new story?'**
  String get faqStartStoryQ;

  /// No description provided for @faqStartStoryA.
  ///
  /// In en, this message translates to:
  /// **'Go to the \'Writer Dashboard\' from your profile menu and tap the \'Add\' icon. This will open the Writer Pad where you can start drafting your first chapter.'**
  String get faqStartStoryA;

  /// No description provided for @faqAutoSaveQ.
  ///
  /// In en, this message translates to:
  /// **'Is there an auto-save feature?'**
  String get faqAutoSaveQ;

  /// No description provided for @faqAutoSaveA.
  ///
  /// In en, this message translates to:
  /// **'Yes, the Writer Pad automatically saves your drafts every 10 seconds. You can see the \'Last Saved\' status at the top of the editor. Chapter version history also keeps meaningful previous versions so you can review or restore earlier writing.'**
  String get faqAutoSaveA;

  /// No description provided for @faqPublishWorkQ.
  ///
  /// In en, this message translates to:
  /// **'How do I publish my work?'**
  String get faqPublishWorkQ;

  /// No description provided for @faqPublishWorkA.
  ///
  /// In en, this message translates to:
  /// **'Once your story is ready, tap \'Publish\' in the Writer Pad. You\'ll be asked to provide a title, synopsis, and relevant topics before it goes live for the community.'**
  String get faqPublishWorkA;

  /// No description provided for @faqOrganizeChaptersQ.
  ///
  /// In en, this message translates to:
  /// **'Can I organize chapters?'**
  String get faqOrganizeChaptersQ;

  /// No description provided for @faqOrganizeChaptersA.
  ///
  /// In en, this message translates to:
  /// **'Absolutely! Use the chapter menu (list icon) in the editor to add new chapters, switch between them, reorder your story structure, move a chapter out as a single-chapter draft, or import eligible drafts back into a book.'**
  String get faqOrganizeChaptersA;

  /// No description provided for @faqCollaborationQ.
  ///
  /// In en, this message translates to:
  /// **'How do collaborations work?'**
  String get faqCollaborationQ;

  /// No description provided for @faqCollaborationA.
  ///
  /// In en, this message translates to:
  /// **'In the Writer Pad, enable Collaboration and choose a user you follow as a co-author. They receive a request, and once accepted, both authors can edit the content and appear together on the content page.'**
  String get faqCollaborationA;

  /// No description provided for @faqFindBooksQ.
  ///
  /// In en, this message translates to:
  /// **'How do I find new content?'**
  String get faqFindBooksQ;

  /// No description provided for @faqFindBooksA.
  ///
  /// In en, this message translates to:
  /// **'Use the \'Discover\' tab to browse by trending genres like Fantasy, Romance, and Sci-Fi. You can also search specifically for titles or authors.'**
  String get faqFindBooksA;

  /// No description provided for @faqOriginalsQ.
  ///
  /// In en, this message translates to:
  /// **'What are \'Originals\'?'**
  String get faqOriginalsQ;

  /// No description provided for @faqOriginalsA.
  ///
  /// In en, this message translates to:
  /// **'Originals are stories written and published directly by authors within the Wreadom community.'**
  String get faqOriginalsA;

  /// No description provided for @faqInternetArchiveQ.
  ///
  /// In en, this message translates to:
  /// **'What is the Internet Archive integration?'**
  String get faqInternetArchiveQ;

  /// No description provided for @faqInternetArchiveA.
  ///
  /// In en, this message translates to:
  /// **'Wreadom connects to the Internet Archive to give you access to millions of classic books and public domain works alongside community originals.'**
  String get faqInternetArchiveA;

  /// No description provided for @faqDailyTopicQ.
  ///
  /// In en, this message translates to:
  /// **'What are Agaaz Topics?'**
  String get faqDailyTopicQ;

  /// No description provided for @faqDailyTopicA.
  ///
  /// In en, this message translates to:
  /// **'Agaaz Topics are writing prompts from the Agaaz Team. Tap the banner on the Home feed to participate and see what others are sharing.'**
  String get faqDailyTopicA;

  /// No description provided for @faqFollowAuthorQ.
  ///
  /// In en, this message translates to:
  /// **'How do I follow an author?'**
  String get faqFollowAuthorQ;

  /// No description provided for @faqFollowAuthorA.
  ///
  /// In en, this message translates to:
  /// **'Tap on an author\'s name or avatar to visit their public profile, then tap \'Follow\' to see their latest posts and story updates in your feed.'**
  String get faqFollowAuthorA;

  /// No description provided for @faqMessagingQ.
  ///
  /// In en, this message translates to:
  /// **'Can I message other users?'**
  String get faqMessagingQ;

  /// No description provided for @faqMessagingA.
  ///
  /// In en, this message translates to:
  /// **'Yes, you can start direct conversations with other users. Visit their profile or use the \'Messages\' icon on your navigation bar to manage chats, share content, and reply to message requests.'**
  String get faqMessagingA;

  /// No description provided for @faqChangeThemeQ.
  ///
  /// In en, this message translates to:
  /// **'How do I change the app theme?'**
  String get faqChangeThemeQ;

  /// No description provided for @faqChangeThemeA.
  ///
  /// In en, this message translates to:
  /// **'Go to Profile -> Menu (top-right) -> Theme. You can choose between Light, Dark, or System default modes.'**
  String get faqChangeThemeA;

  /// No description provided for @faqUpdateProfileQ.
  ///
  /// In en, this message translates to:
  /// **'How do I update my profile?'**
  String get faqUpdateProfileQ;

  /// No description provided for @faqUpdateProfileA.
  ///
  /// In en, this message translates to:
  /// **'In the \'Edit Profile\' section of your settings, you can update your display name, pen name, and bio.'**
  String get faqUpdateProfileA;

  /// No description provided for @faqNotificationsQ.
  ///
  /// In en, this message translates to:
  /// **'Where are my notifications?'**
  String get faqNotificationsQ;

  /// No description provided for @faqNotificationsA.
  ///
  /// In en, this message translates to:
  /// **'Tap the bell icon on the home screen or profile to see updates about likes, comments, replies, audio reviews, new followers, messages, and published content.'**
  String get faqNotificationsA;

  /// No description provided for @faqChangeLanguageQ.
  ///
  /// In en, this message translates to:
  /// **'How do I change the app language?'**
  String get faqChangeLanguageQ;

  /// No description provided for @faqChangeLanguageA.
  ///
  /// In en, this message translates to:
  /// **'Go to Settings -> Language to switch between English and Hindi.'**
  String get faqChangeLanguageA;

  /// No description provided for @faqWhatAreReadsQ.
  ///
  /// In en, this message translates to:
  /// **'What are \'Reads\'?'**
  String get faqWhatAreReadsQ;

  /// No description provided for @faqWhatAreReadsA.
  ///
  /// In en, this message translates to:
  /// **'Reads indicate how many times a story has been viewed. It updates automatically as the community explores your work.'**
  String get faqWhatAreReadsA;

  /// No description provided for @faqTapToSeekQ.
  ///
  /// In en, this message translates to:
  /// **'How does tap-to-seek work in Read Aloud?'**
  String get faqTapToSeekQ;

  /// No description provided for @faqTapToSeekA.
  ///
  /// In en, this message translates to:
  /// **'While \'Read Aloud\' is active, tap any paragraph to jump the voice directly to that section. On supported devices, the TTS player can also stay available from the notification bar so you can pause, resume, or stop listening outside the reader.'**
  String get faqTapToSeekA;

  /// No description provided for @faqShareQuoteImageQ.
  ///
  /// In en, this message translates to:
  /// **'Can I share quotes as images?'**
  String get faqShareQuoteImageQ;

  /// No description provided for @faqShareQuoteImageA.
  ///
  /// In en, this message translates to:
  /// **'Yes! Highlight any text and choose \'Share Quote\' to create a beautiful, shareable image of that passage.'**
  String get faqShareQuoteImageA;

  /// No description provided for @faqReportContentQ.
  ///
  /// In en, this message translates to:
  /// **'How do I report inappropriate content?'**
  String get faqReportContentQ;

  /// No description provided for @faqReportContentA.
  ///
  /// In en, this message translates to:
  /// **'Tap the three-dot menu on any post, comment, or content and select \'Report\'. Our team will review it promptly.'**
  String get faqReportContentA;

  /// No description provided for @faqPinUnpinQ.
  ///
  /// In en, this message translates to:
  /// **'Can I pin my favorite comments?'**
  String get faqPinUnpinQ;

  /// No description provided for @faqPinUnpinA.
  ///
  /// In en, this message translates to:
  /// **'Yes! If you are the author of a post, you can pin a comment to the top of the review by tapping the \'Pin\' option in its menu.'**
  String get faqPinUnpinA;

  /// No description provided for @faqMessagingRulesQ.
  ///
  /// In en, this message translates to:
  /// **'Are there rules for messaging?'**
  String get faqMessagingRulesQ;

  /// No description provided for @faqMessagingRulesA.
  ///
  /// In en, this message translates to:
  /// **'To prevent spam, you can only send one message to a new contact. Once they reply, you can chat freely.'**
  String get faqMessagingRulesA;

  /// No description provided for @faqDailyTopicsParticipationQ.
  ///
  /// In en, this message translates to:
  /// **'How do I participate in Agaaz Topics?'**
  String get faqDailyTopicsParticipationQ;

  /// No description provided for @faqDailyTopicsParticipationA.
  ///
  /// In en, this message translates to:
  /// **'Tap the Agaaz Topics banner on your home feed. You can read submissions or add your own response to the prompt.'**
  String get faqDailyTopicsParticipationA;

  /// No description provided for @faqFeedUpdatesQ.
  ///
  /// In en, this message translates to:
  /// **'What shows up in my Feed?'**
  String get faqFeedUpdatesQ;

  /// No description provided for @faqFeedUpdatesA.
  ///
  /// In en, this message translates to:
  /// **'Your Feed is a personalized stream of updates from authors you follow, including new posts, text and audio reviews, replies, and story chapters.'**
  String get faqFeedUpdatesA;

  /// No description provided for @faqMultiChapterWriterQ.
  ///
  /// In en, this message translates to:
  /// **'Can I write multiple chapters at once?'**
  String get faqMultiChapterWriterQ;

  /// No description provided for @faqMultiChapterWriterA.
  ///
  /// In en, this message translates to:
  /// **'Yes! In the Writer Pad, use the chapters list to create multiple segments of your story. You can save them all as a single draft before publishing.'**
  String get faqMultiChapterWriterA;

  /// No description provided for @faqProfilePicturesQ.
  ///
  /// In en, this message translates to:
  /// **'How do I update my profile and cover images?'**
  String get faqProfilePicturesQ;

  /// No description provided for @faqProfilePicturesA.
  ///
  /// In en, this message translates to:
  /// **'Visit your profile and tap on the camera icons on your avatar or cover photo to upload new images from your device.'**
  String get faqProfilePicturesA;

  /// No description provided for @stillNeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Still need help?'**
  String get stillNeedHelp;

  /// No description provided for @communitySupportAssist.
  ///
  /// In en, this message translates to:
  /// **'Our community team is here to assist.'**
  String get communitySupportAssist;

  /// No description provided for @shareReviewAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Share & Review Wreadom'**
  String get shareReviewAppTitle;

  /// No description provided for @shareReviewAppBody.
  ///
  /// In en, this message translates to:
  /// **'Enjoying Wreadom? Help us grow by sharing it with others or rating us on the Play Store!'**
  String get shareReviewAppBody;

  /// No description provided for @shareAppLink.
  ///
  /// In en, this message translates to:
  /// **'Share link'**
  String get shareAppLink;

  /// No description provided for @rateReviewApp.
  ///
  /// In en, this message translates to:
  /// **'Rate & review'**
  String get rateReviewApp;

  /// No description provided for @copyAppLink.
  ///
  /// In en, this message translates to:
  /// **'Copy app link'**
  String get copyAppLink;

  /// No description provided for @appLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'App link copied to clipboard!'**
  String get appLinkCopied;

  /// No description provided for @shareAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Read and listen to thousands of stories on Wreadom. Download now: {link}'**
  String shareAppMessage(String link);

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @emailSupport.
  ///
  /// In en, this message translates to:
  /// **'Email support'**
  String get emailSupport;

  /// No description provided for @noHelpTopicsFound.
  ///
  /// In en, this message translates to:
  /// **'No help topics found for \"{query}\"'**
  String noHelpTopicsFound(String query);

  /// No description provided for @authInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Check your email and password, then try again.'**
  String get authInvalidCredentials;

  /// No description provided for @authUnauthorizedDomain.
  ///
  /// In en, this message translates to:
  /// **'This domain is not authorized for sign-in. Please add it to your Firebase Console -> Authentication -> Settings -> Authorized domains.'**
  String get authUnauthorizedDomain;

  /// No description provided for @authActionFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not complete the sign-in action. Please try again.'**
  String get authActionFailed;

  /// No description provided for @networkRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Network connection failed. Please check your connection and try again.'**
  String get networkRequestFailed;

  /// No description provided for @tooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a moment and try again.'**
  String get tooManyRequests;

  /// No description provided for @permissionDeniedMessage.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to do that.'**
  String get permissionDeniedMessage;

  /// No description provided for @failedToLoadProfileSettings.
  ///
  /// In en, this message translates to:
  /// **'Could not load profile settings.'**
  String get failedToLoadProfileSettings;

  /// No description provided for @notificationPreferences.
  ///
  /// In en, this message translates to:
  /// **'Notification preferences'**
  String get notificationPreferences;

  /// No description provided for @notificationMessages.
  ///
  /// In en, this message translates to:
  /// **'Direct messages'**
  String get notificationMessages;

  /// No description provided for @notificationGroupMessages.
  ///
  /// In en, this message translates to:
  /// **'Group messages'**
  String get notificationGroupMessages;

  /// No description provided for @notificationComments.
  ///
  /// In en, this message translates to:
  /// **'Comments and reviews'**
  String get notificationComments;

  /// No description provided for @notificationReplies.
  ///
  /// In en, this message translates to:
  /// **'Replies'**
  String get notificationReplies;

  /// No description provided for @notificationFollowers.
  ///
  /// In en, this message translates to:
  /// **'New followers'**
  String get notificationFollowers;

  /// No description provided for @notificationTestimonials.
  ///
  /// In en, this message translates to:
  /// **'Testimonials'**
  String get notificationTestimonials;

  /// No description provided for @notificationLikes.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get notificationLikes;

  /// No description provided for @notificationFollowedAuthorPosts.
  ///
  /// In en, this message translates to:
  /// **'Followed author posts'**
  String get notificationFollowedAuthorPosts;

  /// No description provided for @notificationNewCreations.
  ///
  /// In en, this message translates to:
  /// **'New creations and chapters'**
  String get notificationNewCreations;

  /// No description provided for @notificationGroupConversations.
  ///
  /// In en, this message translates to:
  /// **'Conversations'**
  String get notificationGroupConversations;

  /// No description provided for @notificationGroupResponses.
  ///
  /// In en, this message translates to:
  /// **'Responses'**
  String get notificationGroupResponses;

  /// No description provided for @notificationGroupCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get notificationGroupCommunity;

  /// No description provided for @notificationGroupCreations.
  ///
  /// In en, this message translates to:
  /// **'Creations'**
  String get notificationGroupCreations;

  /// No description provided for @appUpdateAvailable.
  ///
  /// In en, this message translates to:
  /// **'A new Wreadom update is available.'**
  String get appUpdateAvailable;

  /// No description provided for @updateAction.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateAction;

  /// No description provided for @updateApp.
  ///
  /// In en, this message translates to:
  /// **'Update App'**
  String get updateApp;

  /// No description provided for @latestBuild.
  ///
  /// In en, this message translates to:
  /// **'Latest build {buildNumber}'**
  String latestBuild(int buildNumber);

  /// No description provided for @invalidUpdateLink.
  ///
  /// In en, this message translates to:
  /// **'Update link is not valid.'**
  String get invalidUpdateLink;

  /// No description provided for @couldNotOpenUpdateLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open update link.'**
  String get couldNotOpenUpdateLink;

  /// No description provided for @collaborationRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Collaboration request'**
  String get collaborationRequestTitle;

  /// No description provided for @collaborationRequestUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This request is no longer available.'**
  String get collaborationRequestUnavailable;

  /// No description provided for @collaborationRequestMessage.
  ///
  /// In en, this message translates to:
  /// **'{authorName} wants to collaborate with you.'**
  String collaborationRequestMessage(String authorName);

  /// No description provided for @draftPreview.
  ///
  /// In en, this message translates to:
  /// **'Draft preview'**
  String get draftPreview;

  /// No description provided for @decline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get decline;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @openBook.
  ///
  /// In en, this message translates to:
  /// **'Open content'**
  String get openBook;

  /// No description provided for @collaborationAccepted.
  ///
  /// In en, this message translates to:
  /// **'Collaboration accepted.'**
  String get collaborationAccepted;

  /// No description provided for @collaborationDeclined.
  ///
  /// In en, this message translates to:
  /// **'Collaboration declined.'**
  String get collaborationDeclined;

  /// No description provided for @couldNotUpdateCollaborationRequest.
  ///
  /// In en, this message translates to:
  /// **'Could not update the request. Please try again.'**
  String get couldNotUpdateCollaborationRequest;

  /// No description provided for @certificateUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Certificate unavailable'**
  String get certificateUnavailableTitle;

  /// No description provided for @certificateUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Certificates are not available in this app version yet.'**
  String get certificateUnavailableBody;

  /// No description provided for @competitionUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Competition unavailable'**
  String get competitionUnavailableTitle;

  /// No description provided for @certificateDateLabel.
  ///
  /// In en, this message translates to:
  /// **'DATE'**
  String get certificateDateLabel;

  /// No description provided for @certificateTitle.
  ///
  /// In en, this message translates to:
  /// **'CERTIFICATE'**
  String get certificateTitle;

  /// No description provided for @certificateParticipationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'OF PARTICIPATION'**
  String get certificateParticipationSubtitle;

  /// No description provided for @certificateCertifyThat.
  ///
  /// In en, this message translates to:
  /// **'This is to certify that'**
  String get certificateCertifyThat;

  /// No description provided for @certificateParticipatedIn.
  ///
  /// In en, this message translates to:
  /// **'has successfully participated in the'**
  String get certificateParticipatedIn;

  /// No description provided for @certificateAppreciationQuote.
  ///
  /// In en, this message translates to:
  /// **'\"We appreciate your participation and your contribution to the spirit of literature through your writing.\"'**
  String get certificateAppreciationQuote;

  /// No description provided for @certificateAgaazAdmin.
  ///
  /// In en, this message translates to:
  /// **'Agaaz Admin'**
  String get certificateAgaazAdmin;

  /// No description provided for @certificateWreadomAdmin.
  ///
  /// In en, this message translates to:
  /// **'Wreadom Admin'**
  String get certificateWreadomAdmin;

  /// No description provided for @certificateDefaultParticipant.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get certificateDefaultParticipant;

  /// No description provided for @competitionUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Competitions are not available in this app version yet.'**
  String get competitionUnavailableBody;

  /// No description provided for @readAloudFailed.
  ///
  /// In en, this message translates to:
  /// **'Read aloud failed. Please try again.'**
  String get readAloudFailed;

  /// No description provided for @noReadableTextSelected.
  ///
  /// In en, this message translates to:
  /// **'No readable text selected.'**
  String get noReadableTextSelected;

  /// No description provided for @noReadableTextInChapter.
  ///
  /// In en, this message translates to:
  /// **'No readable text in this chapter.'**
  String get noReadableTextInChapter;

  /// No description provided for @stopReadingBlock.
  ///
  /// In en, this message translates to:
  /// **'Stop (block {current}/{total})'**
  String stopReadingBlock(int current, int total);

  /// No description provided for @fontSizeValue.
  ///
  /// In en, this message translates to:
  /// **'Font size: {size}'**
  String fontSizeValue(String size);

  /// No description provided for @sepia.
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get sepia;

  /// No description provided for @hapticFeedback.
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback'**
  String get hapticFeedback;

  /// No description provided for @hapticFeedbackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vibrate on likes, shares, and actions'**
  String get hapticFeedbackSubtitle;

  /// No description provided for @disableAnimations.
  ///
  /// In en, this message translates to:
  /// **'Disable animations'**
  String get disableAnimations;

  /// No description provided for @disableAnimationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reduces transitions and visual effects for low-power devices'**
  String get disableAnimationsSubtitle;

  /// No description provided for @disableAnimationsSubtitleDisabled.
  ///
  /// In en, this message translates to:
  /// **'Animations reduced for performance. Turn OFF to enable rich visual effects.'**
  String get disableAnimationsSubtitleDisabled;

  /// No description provided for @disableAnimationsSubtitleEnabled.
  ///
  /// In en, this message translates to:
  /// **'Turn ON to speed up performance and fast experience on low power devices.'**
  String get disableAnimationsSubtitleEnabled;

  /// No description provided for @lowPowerAutoDisabledNotice.
  ///
  /// In en, this message translates to:
  /// **'Animations were automatically reduced for smoother speed. You can turn them back on in Profile settings anytime.'**
  String get lowPowerAutoDisabledNotice;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get openSettings;

  /// No description provided for @resendSuccess.
  ///
  /// In en, this message translates to:
  /// **'Verification email resent successfully.'**
  String get resendSuccess;

  /// No description provided for @verificationFailed.
  ///
  /// In en, this message translates to:
  /// **'Verification failed. Please check your email and try again.'**
  String get verificationFailed;

  /// No description provided for @emailVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get emailVerificationTitle;

  /// No description provided for @emailVerificationDesc.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a verification link to'**
  String get emailVerificationDesc;

  /// No description provided for @emailVerificationInstruction.
  ///
  /// In en, this message translates to:
  /// **'Please check your inbox (and spam folder) and click the link to verify your account.'**
  String get emailVerificationInstruction;

  /// No description provided for @checkVerificationStatus.
  ///
  /// In en, this message translates to:
  /// **'Check Verification Status'**
  String get checkVerificationStatus;

  /// No description provided for @resendCooldown.
  ///
  /// In en, this message translates to:
  /// **'Resend in {seconds}s'**
  String resendCooldown(int seconds);

  /// No description provided for @resendVerification.
  ///
  /// In en, this message translates to:
  /// **'Resend Verification'**
  String get resendVerification;

  /// No description provided for @appUpdateChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking for updates...'**
  String get appUpdateChecking;

  /// No description provided for @appUpdateNoUpdateFound.
  ///
  /// In en, this message translates to:
  /// **'No updates found.'**
  String get appUpdateNoUpdateFound;

  /// No description provided for @notificationDailyTopics.
  ///
  /// In en, this message translates to:
  /// **'Daily writing prompts'**
  String get notificationDailyTopics;

  /// No description provided for @notificationRecommendedContent.
  ///
  /// In en, this message translates to:
  /// **'Recommended content for you'**
  String get notificationRecommendedContent;

  /// No description provided for @notificationGroupDiscovery.
  ///
  /// In en, this message translates to:
  /// **'Discovery notifications'**
  String get notificationGroupDiscovery;

  /// No description provided for @leaf.
  ///
  /// In en, this message translates to:
  /// **'Leaf'**
  String get leaf;

  /// No description provided for @addLeaf.
  ///
  /// In en, this message translates to:
  /// **'Add Leaf'**
  String get addLeaf;

  /// No description provided for @leafNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get leafNote;

  /// No description provided for @leafQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get leafQuestion;

  /// No description provided for @leafImage.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get leafImage;

  /// No description provided for @leafLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get leafLink;

  /// No description provided for @leafAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get leafAudio;

  /// No description provided for @booksWithLeaves.
  ///
  /// In en, this message translates to:
  /// **'Books with Leaves'**
  String get booksWithLeaves;

  /// No description provided for @contentOnAgaazTopics.
  ///
  /// In en, this message translates to:
  /// **'Content on Agaaz Topics'**
  String get contentOnAgaazTopics;

  /// No description provided for @deleteLeaf.
  ///
  /// In en, this message translates to:
  /// **'Delete Leaf'**
  String get deleteLeaf;

  /// No description provided for @deleteLeafTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Leaf?'**
  String get deleteLeafTitle;

  /// No description provided for @deleteLeafBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the Leaf from the content.'**
  String get deleteLeafBody;

  /// No description provided for @leafAdded.
  ///
  /// In en, this message translates to:
  /// **'Leaf added.'**
  String get leafAdded;

  /// No description provided for @leafDeleted.
  ///
  /// In en, this message translates to:
  /// **'Leaf deleted.'**
  String get leafDeleted;

  /// No description provided for @leafMaxLimit.
  ///
  /// In en, this message translates to:
  /// **'This content can have up to {count} Leaves.'**
  String leafMaxLimit(int count);

  /// No description provided for @leafUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Leaf upload failed: {error}'**
  String leafUploadFailed(String error);

  /// No description provided for @leafInvalidLink.
  ///
  /// In en, this message translates to:
  /// **'This Leaf link is not supported.'**
  String get leafInvalidLink;

  /// No description provided for @answerLeafQuestion.
  ///
  /// In en, this message translates to:
  /// **'Answer question'**
  String get answerLeafQuestion;

  /// No description provided for @answers.
  ///
  /// In en, this message translates to:
  /// **'Answers'**
  String get answers;

  /// No description provided for @startMessaging.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation with someone you follow'**
  String get startMessaging;

  /// No description provided for @leafWriteNoteFirst.
  ///
  /// In en, this message translates to:
  /// **'Write a note first.'**
  String get leafWriteNoteFirst;

  /// No description provided for @leafWriteQuestionFirst.
  ///
  /// In en, this message translates to:
  /// **'Write a question first.'**
  String get leafWriteQuestionFirst;

  /// No description provided for @leafChooseImage.
  ///
  /// In en, this message translates to:
  /// **'Choose an image.'**
  String get leafChooseImage;

  /// No description provided for @leafRecordAudioFirst.
  ///
  /// In en, this message translates to:
  /// **'Record audio first.'**
  String get leafRecordAudioFirst;

  /// No description provided for @copyContent.
  ///
  /// In en, this message translates to:
  /// **'Copy content'**
  String get copyContent;

  /// No description provided for @chapterContentCopied.
  ///
  /// In en, this message translates to:
  /// **'Chapter content copied.'**
  String get chapterContentCopied;

  /// No description provided for @couldNotCopyContent.
  ///
  /// In en, this message translates to:
  /// **'Could not copy content.'**
  String get couldNotCopyContent;

  /// No description provided for @createDraft.
  ///
  /// In en, this message translates to:
  /// **'Create Draft Chapter'**
  String get createDraft;

  /// No description provided for @addToBook.
  ///
  /// In en, this message translates to:
  /// **'Add to book'**
  String get addToBook;

  /// No description provided for @selectBookForDraft.
  ///
  /// In en, this message translates to:
  /// **'Select a book'**
  String get selectBookForDraft;

  /// No description provided for @noPublishedBooksToAddDraft.
  ///
  /// In en, this message translates to:
  /// **'Publish a book before adding this draft to one.'**
  String get noPublishedBooksToAddDraft;

  /// No description provided for @draftAddedToBook.
  ///
  /// In en, this message translates to:
  /// **'Draft added to book.'**
  String get draftAddedToBook;

  /// No description provided for @couldNotAddDraftToBook.
  ///
  /// In en, this message translates to:
  /// **'Could not add draft to book: {error}'**
  String couldNotAddDraftToBook(String error);

  /// No description provided for @adminDailyTopicsTitle.
  ///
  /// In en, this message translates to:
  /// **'Agaaz Topics Admin'**
  String get adminDailyTopicsTitle;

  /// No description provided for @adminAccessRequired.
  ///
  /// In en, this message translates to:
  /// **'Admin access required.'**
  String get adminAccessRequired;

  /// No description provided for @manageDailyTopics.
  ///
  /// In en, this message translates to:
  /// **'Manage Agaaz Topics'**
  String get manageDailyTopics;

  /// No description provided for @newTopic.
  ///
  /// In en, this message translates to:
  /// **'New Topic'**
  String get newTopic;

  /// No description provided for @editTopic.
  ///
  /// In en, this message translates to:
  /// **'Edit Topic'**
  String get editTopic;

  /// No description provided for @topicName.
  ///
  /// In en, this message translates to:
  /// **'Topic name'**
  String get topicName;

  /// No description provided for @shortDescription.
  ///
  /// In en, this message translates to:
  /// **'Short description'**
  String get shortDescription;

  /// No description provided for @fullDescription.
  ///
  /// In en, this message translates to:
  /// **'Full description'**
  String get fullDescription;

  /// No description provided for @enabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get enabled;

  /// No description provided for @cover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get cover;

  /// No description provided for @uploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get uploading;

  /// No description provided for @saveTopic.
  ///
  /// In en, this message translates to:
  /// **'Save Topic'**
  String get saveTopic;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @topicNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Topic name is required.'**
  String get topicNameRequired;

  /// No description provided for @topicSaved.
  ///
  /// In en, this message translates to:
  /// **'Topic saved.'**
  String get topicSaved;

  /// No description provided for @deleteTopicTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete topic?'**
  String get deleteTopicTitle;

  /// No description provided for @deleteTopicBody.
  ///
  /// In en, this message translates to:
  /// **'This removes \"{topic}\" permanently.'**
  String deleteTopicBody(String topic);

  /// No description provided for @signInAgainToUploadImages.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to upload images.'**
  String get signInAgainToUploadImages;

  /// No description provided for @untitledTopic.
  ///
  /// In en, this message translates to:
  /// **'Untitled topic'**
  String get untitledTopic;

  /// No description provided for @noTopicsFound.
  ///
  /// In en, this message translates to:
  /// **'No topics found.'**
  String get noTopicsFound;

  /// No description provided for @loadMoreTopics.
  ///
  /// In en, this message translates to:
  /// **'Load more topics'**
  String get loadMoreTopics;

  /// No description provided for @myContent.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get myContent;

  /// No description provided for @seeMoreContent.
  ///
  /// In en, this message translates to:
  /// **'See more content'**
  String get seeMoreContent;

  /// No description provided for @chapterReviewPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'What did you think of \"{chapterTitle}\"?'**
  String chapterReviewPromptTitle(String chapterTitle);

  /// No description provided for @chapterReviewPromptBody.
  ///
  /// In en, this message translates to:
  /// **'Your review will encourage {authorName} to write more and grow.'**
  String chapterReviewPromptBody(String authorName);

  /// No description provided for @chapterReviewVoicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Rather say it aloud? Record a voice review.'**
  String get chapterReviewVoicePrompt;

  /// No description provided for @chapterReviewPromptHint.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts about this chapter'**
  String get chapterReviewPromptHint;

  /// No description provided for @chapterReviewTextOrVoiceRequired.
  ///
  /// In en, this message translates to:
  /// **'Write a few words or record a voice review to continue.'**
  String get chapterReviewTextOrVoiceRequired;

  /// No description provided for @recordVoiceReview.
  ///
  /// In en, this message translates to:
  /// **'Record voice review'**
  String get recordVoiceReview;

  /// No description provided for @stopRecording.
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get stopRecording;

  /// No description provided for @cancelRecording.
  ///
  /// In en, this message translates to:
  /// **'Cancel recording'**
  String get cancelRecording;

  /// No description provided for @deleteAudio.
  ///
  /// In en, this message translates to:
  /// **'Delete audio'**
  String get deleteAudio;

  /// No description provided for @microphonePermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is needed to record.'**
  String get microphonePermissionRequired;

  /// No description provided for @recordingAudioDuration.
  ///
  /// In en, this message translates to:
  /// **'Recording {duration}'**
  String recordingAudioDuration(String duration);

  /// No description provided for @newAudioDuration.
  ///
  /// In en, this message translates to:
  /// **'New audio {duration}'**
  String newAudioDuration(String duration);

  /// No description provided for @audioReviewDuration.
  ///
  /// In en, this message translates to:
  /// **'Audio review {duration}'**
  String audioReviewDuration(String duration);

  /// No description provided for @shareReview.
  ///
  /// In en, this message translates to:
  /// **'Share review'**
  String get shareReview;

  /// No description provided for @audioFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Audio file must be 10MB or smaller.'**
  String get audioFileTooLarge;

  /// No description provided for @audioUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Audio upload failed: {error}'**
  String audioUploadFailed(String error);

  /// No description provided for @recordingVoiceNote.
  ///
  /// In en, this message translates to:
  /// **'Recording voice note... {duration}'**
  String recordingVoiceNote(String duration);

  /// No description provided for @audioClipAttached.
  ///
  /// In en, this message translates to:
  /// **'Audio clip attached'**
  String get audioClipAttached;

  /// No description provided for @audioClipDetails.
  ///
  /// In en, this message translates to:
  /// **'Duration: {duration} • Size: {size}'**
  String audioClipDetails(String duration, String size);

  /// No description provided for @audioCoverArt.
  ///
  /// In en, this message translates to:
  /// **'Audio cover art'**
  String get audioCoverArt;

  /// No description provided for @referBook.
  ///
  /// In en, this message translates to:
  /// **'Refer book'**
  String get referBook;

  /// No description provided for @customCover.
  ///
  /// In en, this message translates to:
  /// **'Custom cover'**
  String get customCover;

  /// No description provided for @customCoverArt.
  ///
  /// In en, this message translates to:
  /// **'Custom cover art'**
  String get customCoverArt;

  /// No description provided for @usingBookCover.
  ///
  /// In en, this message translates to:
  /// **'Using book cover'**
  String get usingBookCover;

  /// No description provided for @customUploadedImage.
  ///
  /// In en, this message translates to:
  /// **'Custom uploaded image'**
  String get customUploadedImage;

  /// No description provided for @previewAudio.
  ///
  /// In en, this message translates to:
  /// **'Preview audio'**
  String get previewAudio;

  /// No description provided for @recordAudio.
  ///
  /// In en, this message translates to:
  /// **'Record audio'**
  String get recordAudio;

  /// No description provided for @addAudio.
  ///
  /// In en, this message translates to:
  /// **'Add audio'**
  String get addAudio;

  /// No description provided for @replaceAudio.
  ///
  /// In en, this message translates to:
  /// **'Replace audio'**
  String get replaceAudio;

  /// No description provided for @removeAudio.
  ///
  /// In en, this message translates to:
  /// **'Remove audio'**
  String get removeAudio;

  /// No description provided for @uploadAudio.
  ///
  /// In en, this message translates to:
  /// **'Upload audio'**
  String get uploadAudio;

  /// No description provided for @changeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Change question'**
  String get changeQuestion;

  /// No description provided for @answerQuestionAction.
  ///
  /// In en, this message translates to:
  /// **'Answer question'**
  String get answerQuestionAction;

  /// No description provided for @feedFilterEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No posts found for this filter'**
  String get feedFilterEmptyTitle;

  /// No description provided for @feedFilterEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try loading more posts or choosing another filter.'**
  String get feedFilterEmptyBody;

  /// No description provided for @postAudioHint.
  ///
  /// In en, this message translates to:
  /// **'Say something about this audio.'**
  String get postAudioHint;

  /// No description provided for @loadingFile.
  ///
  /// In en, this message translates to:
  /// **'Loading file...'**
  String get loadingFile;

  /// No description provided for @uploadingAudio.
  ///
  /// In en, this message translates to:
  /// **'Uploading audio...'**
  String get uploadingAudio;

  /// No description provided for @audioPosts.
  ///
  /// In en, this message translates to:
  /// **'Audio Posts'**
  String get audioPosts;

  /// No description provided for @newAuthors.
  ///
  /// In en, this message translates to:
  /// **'Popular Authors'**
  String get newAuthors;

  /// No description provided for @dragRecordToSeek.
  ///
  /// In en, this message translates to:
  /// **'Drag record to seek'**
  String get dragRecordToSeek;

  /// No description provided for @completeVideoAdToUnlockChapter.
  ///
  /// In en, this message translates to:
  /// **'Watch the complete video ad to unlock the chapter. Ads help keep this app free for you.'**
  String get completeVideoAdToUnlockChapter;

  /// No description provided for @tapToAnswerQuestion.
  ///
  /// In en, this message translates to:
  /// **'Tap to answer'**
  String get tapToAnswerQuestion;

  /// No description provided for @yourRating.
  ///
  /// In en, this message translates to:
  /// **'Your Rating:'**
  String get yourRating;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @shareExternally.
  ///
  /// In en, this message translates to:
  /// **'Share Externally'**
  String get shareExternally;

  /// No description provided for @shareImage.
  ///
  /// In en, this message translates to:
  /// **'Share Image'**
  String get shareImage;

  /// No description provided for @failedToShare.
  ///
  /// In en, this message translates to:
  /// **'Failed to share: {error}'**
  String failedToShare(String error);

  /// No description provided for @failedToShareToFeed.
  ///
  /// In en, this message translates to:
  /// **'Failed to share to feed: {error}'**
  String failedToShareToFeed(String error);

  /// No description provided for @pleaseEnterMessage.
  ///
  /// In en, this message translates to:
  /// **'Please enter a message to share'**
  String get pleaseEnterMessage;

  /// No description provided for @deleteLeafContent.
  ///
  /// In en, this message translates to:
  /// **'This removes the Leaf from the book.'**
  String get deleteLeafContent;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @viewAllAnswers.
  ///
  /// In en, this message translates to:
  /// **'View all answers'**
  String get viewAllAnswers;

  /// No description provided for @viewAllAnswersInFeed.
  ///
  /// In en, this message translates to:
  /// **'View all answers in feed'**
  String get viewAllAnswersInFeed;

  /// No description provided for @leaderboard.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get leaderboard;

  /// No description provided for @readers.
  ///
  /// In en, this message translates to:
  /// **'Readers'**
  String get readers;

  /// No description provided for @authors.
  ///
  /// In en, this message translates to:
  /// **'Authors'**
  String get authors;

  /// No description provided for @totalAllTime.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get totalAllTime;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @noRankingsPeriod.
  ///
  /// In en, this message translates to:
  /// **'No rankings for this period yet.'**
  String get noRankingsPeriod;

  /// No description provided for @startReadingAppear.
  ///
  /// In en, this message translates to:
  /// **'Start reading to appear here!'**
  String get startReadingAppear;

  /// No description provided for @aboutLeaderboardTiers.
  ///
  /// In en, this message translates to:
  /// **'About Leaderboard & Tiers'**
  String get aboutLeaderboardTiers;

  /// No description provided for @publishChaptersPoints.
  ///
  /// In en, this message translates to:
  /// **'Publishing Chapters: +50 Author Points per chapter.'**
  String get publishChaptersPoints;

  /// No description provided for @receiveCommentsPoints.
  ///
  /// In en, this message translates to:
  /// **'Receiving Comments: +5 Author Points per comment.'**
  String get receiveCommentsPoints;

  /// No description provided for @readBooksPoints.
  ///
  /// In en, this message translates to:
  /// **'Reading Books: +10 Reader Points per chapter.'**
  String get readBooksPoints;

  /// No description provided for @postCommentsPoints.
  ///
  /// In en, this message translates to:
  /// **'Posting Comments: +2 Reader Points per post.'**
  String get postCommentsPoints;

  /// No description provided for @tracksCalculations.
  ///
  /// In en, this message translates to:
  /// **'Tracks & Calculations'**
  String get tracksCalculations;

  /// No description provided for @tracksExplanation.
  ///
  /// In en, this message translates to:
  /// **'Your Author Points reflect your writing activity, and Reader Points measure your reading engagement. They progress independently.'**
  String get tracksExplanation;

  /// No description provided for @periodsExplanation.
  ///
  /// In en, this message translates to:
  /// **'Daily, Weekly, and Monthly leaderboards count points earned only in that specific time window. \'Total\' is your lifetime points.'**
  String get periodsExplanation;

  /// No description provided for @tierProgressionLadder.
  ///
  /// In en, this message translates to:
  /// **'Tier Progression Ladder'**
  String get tierProgressionLadder;

  /// No description provided for @ptsToNextTier.
  ///
  /// In en, this message translates to:
  /// **'{points} pts to next tier'**
  String ptsToNextTier(num points);

  /// No description provided for @maxLevelReached.
  ///
  /// In en, this message translates to:
  /// **'Max level reached ✨'**
  String get maxLevelReached;

  /// No description provided for @viewFullLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'View Full Leaderboard'**
  String get viewFullLeaderboard;

  /// No description provided for @authorStatus.
  ///
  /// In en, this message translates to:
  /// **'Author Status'**
  String get authorStatus;

  /// No description provided for @readerStatus.
  ///
  /// In en, this message translates to:
  /// **'Reader Status'**
  String get readerStatus;

  /// No description provided for @tier1ReaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Beginner Reader'**
  String get tier1ReaderTitle;

  /// No description provided for @tier1AuthorTitle.
  ///
  /// In en, this message translates to:
  /// **'Beginner Author'**
  String get tier1AuthorTitle;

  /// No description provided for @tier2ReaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Curious Reader'**
  String get tier2ReaderTitle;

  /// No description provided for @tier2AuthorTitle.
  ///
  /// In en, this message translates to:
  /// **'Storyteller'**
  String get tier2AuthorTitle;

  /// No description provided for @tier3ReaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Word Enthusiast'**
  String get tier3ReaderTitle;

  /// No description provided for @tier3AuthorTitle.
  ///
  /// In en, this message translates to:
  /// **'Wordsmith'**
  String get tier3AuthorTitle;

  /// No description provided for @tier4ReaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Story Lover'**
  String get tier4ReaderTitle;

  /// No description provided for @tier4AuthorTitle.
  ///
  /// In en, this message translates to:
  /// **'Word Sage'**
  String get tier4AuthorTitle;

  /// No description provided for @tier5ReaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Literature Devotee'**
  String get tier5ReaderTitle;

  /// No description provided for @wreadomRankSystem.
  ///
  /// In en, this message translates to:
  /// **'Wreadom Rank System'**
  String get wreadomRankSystem;

  /// No description provided for @howToEarnPoints.
  ///
  /// In en, this message translates to:
  /// **'How to Earn Points'**
  String get howToEarnPoints;

  /// No description provided for @tier5AuthorTitle.
  ///
  /// In en, this message translates to:
  /// **'Master Wordsmith'**
  String get tier5AuthorTitle;

  /// No description provided for @tier6ReaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Grand Reader'**
  String get tier6ReaderTitle;

  /// No description provided for @tier6AuthorTitle.
  ///
  /// In en, this message translates to:
  /// **'Grand Author'**
  String get tier6AuthorTitle;

  /// No description provided for @tier7ReaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Literary Connoisseur'**
  String get tier7ReaderTitle;

  /// No description provided for @tier7AuthorTitle.
  ///
  /// In en, this message translates to:
  /// **'Literary Sage'**
  String get tier7AuthorTitle;

  /// No description provided for @tier8ReaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Emperor of Words'**
  String get tier8ReaderTitle;

  /// No description provided for @tier8AuthorTitle.
  ///
  /// In en, this message translates to:
  /// **'Emperor of the Pen'**
  String get tier8AuthorTitle;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'YOU'**
  String get you;

  /// No description provided for @authorRankLabel.
  ///
  /// In en, this message translates to:
  /// **'Author rank'**
  String get authorRankLabel;

  /// No description provided for @readerRankLabel.
  ///
  /// In en, this message translates to:
  /// **'Reader rank'**
  String get readerRankLabel;

  /// No description provided for @notRankedYet.
  ///
  /// In en, this message translates to:
  /// **'Not ranked yet'**
  String get notRankedYet;

  /// No description provided for @pointsLabel.
  ///
  /// In en, this message translates to:
  /// **'points'**
  String get pointsLabel;

  /// No description provided for @placeLabel.
  ///
  /// In en, this message translates to:
  /// **'place'**
  String get placeLabel;

  /// No description provided for @tierLabel.
  ///
  /// In en, this message translates to:
  /// **'Tier'**
  String get tierLabel;

  /// No description provided for @currentTierMessage.
  ///
  /// In en, this message translates to:
  /// **'You are currently at this tier.'**
  String get currentTierMessage;

  /// No description provided for @completedTierMessage.
  ///
  /// In en, this message translates to:
  /// **'Completed tier'**
  String get completedTierMessage;

  /// No description provided for @lockedTierMessage.
  ///
  /// In en, this message translates to:
  /// **'Keep earning points to unlock this tier.'**
  String get lockedTierMessage;

  /// No description provided for @selectedProfile.
  ///
  /// In en, this message translates to:
  /// **'Selected profile'**
  String get selectedProfile;

  /// No description provided for @leaderboardLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the leaderboard.'**
  String get leaderboardLoadError;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @viewLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'View leaderboard'**
  String get viewLeaderboard;

  /// No description provided for @tierUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Tier unlocked!'**
  String get tierUpTitle;

  /// No description provided for @tierUpBody.
  ///
  /// In en, this message translates to:
  /// **'Your progress has reached a new tier.'**
  String get tierUpBody;

  /// No description provided for @authorPointsExplanation.
  ///
  /// In en, this message translates to:
  /// **'Author can earn points when they publish content, readers read the content or get review on the content.'**
  String get authorPointsExplanation;

  /// No description provided for @readerPointsExplanation.
  ///
  /// In en, this message translates to:
  /// **'Reader can earn point by reading content and reviewing content.'**
  String get readerPointsExplanation;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @moreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get moreActions;

  /// No description provided for @saveForLater.
  ///
  /// In en, this message translates to:
  /// **'Save for later'**
  String get saveForLater;

  /// No description provided for @copyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get copyLink;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied.'**
  String get linkCopied;

  /// No description provided for @contentUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Removed from saved content.'**
  String get contentUnsaved;

  /// No description provided for @downloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed: {error}'**
  String downloadFailed(String error);

  /// No description provided for @addToCollection.
  ///
  /// In en, this message translates to:
  /// **'Add to collection'**
  String get addToCollection;

  /// No description provided for @collections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get collections;

  /// No description provided for @newCollection.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newCollection;

  /// No description provided for @collection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collection;

  /// No description provided for @authorsWorks.
  ///
  /// In en, this message translates to:
  /// **'Author\'s works'**
  String get authorsWorks;

  /// No description provided for @collectionBookCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No books} =1{1 book} other{{count} books}}'**
  String collectionBookCount(int count);

  /// No description provided for @shareCollection.
  ///
  /// In en, this message translates to:
  /// **'Share collection'**
  String get shareCollection;

  /// No description provided for @addBooks.
  ///
  /// In en, this message translates to:
  /// **'Add books'**
  String get addBooks;

  /// No description provided for @deleteCollectionQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete collection?'**
  String get deleteCollectionQuestion;

  /// No description provided for @deleteCollectionWarning.
  ///
  /// In en, this message translates to:
  /// **'This permanently removes the collection and its book list.'**
  String get deleteCollectionWarning;

  /// No description provided for @collectionNotFound.
  ///
  /// In en, this message translates to:
  /// **'Collection not found.'**
  String get collectionNotFound;

  /// No description provided for @collectionEmpty.
  ///
  /// In en, this message translates to:
  /// **'This collection is empty.'**
  String get collectionEmpty;

  /// No description provided for @collectionLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load collection: {error}'**
  String collectionLoadFailed(String error);

  /// No description provided for @collectionBooksLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load books: {error}'**
  String collectionBooksLoadFailed(String error);

  /// No description provided for @createCollection.
  ///
  /// In en, this message translates to:
  /// **'Create collection'**
  String get createCollection;

  /// No description provided for @editCollection.
  ///
  /// In en, this message translates to:
  /// **'Edit collection'**
  String get editCollection;

  /// No description provided for @collectionName.
  ///
  /// In en, this message translates to:
  /// **'Collection name'**
  String get collectionName;

  /// No description provided for @descriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get descriptionOptional;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @createNewCollection.
  ///
  /// In en, this message translates to:
  /// **'Create new collection'**
  String get createNewCollection;

  /// No description provided for @saveSelection.
  ///
  /// In en, this message translates to:
  /// **'Save selection'**
  String get saveSelection;

  /// No description provided for @noCollectionsYet.
  ///
  /// In en, this message translates to:
  /// **'You have no collections yet.'**
  String get noCollectionsYet;

  /// No description provided for @collectionNameError.
  ///
  /// In en, this message translates to:
  /// **'Enter a collection name of 1–60 characters.'**
  String get collectionNameError;

  /// No description provided for @collectionDescriptionError.
  ///
  /// In en, this message translates to:
  /// **'Description must be 300 characters or fewer.'**
  String get collectionDescriptionError;

  /// No description provided for @searchBooksForCollection.
  ///
  /// In en, this message translates to:
  /// **'Search your books and public stories'**
  String get searchBooksForCollection;

  /// No description provided for @addSelectedBooks.
  ///
  /// In en, this message translates to:
  /// **'Add {count} selected'**
  String addSelectedBooks(int count);

  /// No description provided for @defineWord.
  ///
  /// In en, this message translates to:
  /// **'Define'**
  String get defineWord;

  /// No description provided for @dictionary.
  ///
  /// In en, this message translates to:
  /// **'Dictionary'**
  String get dictionary;

  /// No description provided for @dictionaryMeaning.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get dictionaryMeaning;

  /// No description provided for @dictionaryTranslation.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get dictionaryTranslation;

  /// No description provided for @dictionarySynonyms.
  ///
  /// In en, this message translates to:
  /// **'Synonyms'**
  String get dictionarySynonyms;

  /// No description provided for @dictionaryAntonyms.
  ///
  /// In en, this message translates to:
  /// **'Antonyms'**
  String get dictionaryAntonyms;

  /// No description provided for @dictionaryCached.
  ///
  /// In en, this message translates to:
  /// **'Cached'**
  String get dictionaryCached;

  /// No description provided for @dictionaryNotFound.
  ///
  /// In en, this message translates to:
  /// **'A definition is not available for this word.'**
  String get dictionaryNotFound;

  /// No description provided for @dictionaryRateLimited.
  ///
  /// In en, this message translates to:
  /// **'The dictionary is receiving too many requests. Try again later.'**
  String get dictionaryRateLimited;

  /// No description provided for @dictionaryOffline.
  ///
  /// In en, this message translates to:
  /// **'Connect to the internet to look up this word.'**
  String get dictionaryOffline;

  /// No description provided for @dictionaryTimeout.
  ///
  /// In en, this message translates to:
  /// **'The dictionary took too long to respond.'**
  String get dictionaryTimeout;

  /// No description provided for @dictionaryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The dictionary is temporarily unavailable.'**
  String get dictionaryUnavailable;

  /// No description provided for @dictionaryAttribution.
  ///
  /// In en, this message translates to:
  /// **'Dictionary data from Wiktionary via FreeDictionaryAPI.com (CC BY-SA 4.0).'**
  String get dictionaryAttribution;

  /// No description provided for @createTopicTag.
  ///
  /// In en, this message translates to:
  /// **'Create \"{tag}\"'**
  String createTopicTag(String tag);

  /// No description provided for @popularTopics.
  ///
  /// In en, this message translates to:
  /// **'Popular topics'**
  String get popularTopics;

  /// No description provided for @topicSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get topicSuggestions;

  /// No description provided for @openReelFeed.
  ///
  /// In en, this message translates to:
  /// **'Open reel feed'**
  String get openReelFeed;

  /// No description provided for @closeReelFeed.
  ///
  /// In en, this message translates to:
  /// **'Close reel feed'**
  String get closeReelFeed;

  /// No description provided for @refreshPublicPosts.
  ///
  /// In en, this message translates to:
  /// **'Refresh public posts'**
  String get refreshPublicPosts;

  /// No description provided for @beFirstToComment.
  ///
  /// In en, this message translates to:
  /// **'Be the first to comment'**
  String get beFirstToComment;

  /// No description provided for @reelSwipeHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe left for the next post and right for the previous post.'**
  String get reelSwipeHint;

  /// No description provided for @reelDoubleTapHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to like'**
  String get reelDoubleTapHint;

  /// No description provided for @failedToSend.
  ///
  /// In en, this message translates to:
  /// **'Failed to send'**
  String get failedToSend;

  /// No description provided for @retryFailed.
  ///
  /// In en, this message translates to:
  /// **'Retry failed: {error}'**
  String retryFailed(String error);

  /// No description provided for @postingReview.
  ///
  /// In en, this message translates to:
  /// **'Posting review...'**
  String get postingReview;

  /// No description provided for @failedToPost.
  ///
  /// In en, this message translates to:
  /// **'Failed to post'**
  String get failedToPost;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @publishNotice.
  ///
  /// In en, this message translates to:
  /// **'I confirm that I have the right to publish this work and agree to Wreadom\'s {terms} and {privacy}.'**
  String publishNotice(String terms, String privacy);

  /// No description provided for @feedFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get feedFilterLabel;

  /// No description provided for @feedFilterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter posts'**
  String get feedFilterTooltip;

  /// No description provided for @quoteFromBookSubject.
  ///
  /// In en, this message translates to:
  /// **'Quote from {title}'**
  String quoteFromBookSubject(String title);

  /// No description provided for @shareQuoteMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{quote}\"\n\nRead \"{title}\" by \"{authors}\" on Wreadom. Read thousands of stories on Wreadom. {link}'**
  String shareQuoteMessage(
    String quote,
    String title,
    String authors,
    String link,
  );

  /// No description provided for @hindiInputMode.
  ///
  /// In en, this message translates to:
  /// **'Hindi Input'**
  String get hindiInputMode;

  /// No description provided for @hindiInputModeEnabled.
  ///
  /// In en, this message translates to:
  /// **'Hindi input mode enabled'**
  String get hindiInputModeEnabled;

  /// No description provided for @hindiInputModeDisabled.
  ///
  /// In en, this message translates to:
  /// **'Hindi input mode disabled'**
  String get hindiInputModeDisabled;

  /// No description provided for @keepOriginalText.
  ///
  /// In en, this message translates to:
  /// **'Keep English'**
  String get keepOriginalText;

  /// No description provided for @hindiTransliterationSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Hindi Suggestion'**
  String get hindiTransliterationSuggestion;

  /// No description provided for @aboutWreadomTitle.
  ///
  /// In en, this message translates to:
  /// **'About Wreadom'**
  String get aboutWreadomTitle;

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'Read classic books and original stories, discover independent writers, and publish your own work.'**
  String get aboutDescription;

  /// No description provided for @aboutCreatedBy.
  ///
  /// In en, this message translates to:
  /// **'Proudly created by Sumit Menaria'**
  String get aboutCreatedBy;

  /// No description provided for @attributionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Attributions'**
  String get attributionsTitle;

  /// No description provided for @openSourceSoftwareLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source software licenses'**
  String get openSourceSoftwareLicenses;

  /// No description provided for @dictionaryAttributionCategory.
  ///
  /// In en, this message translates to:
  /// **'Dictionary Data'**
  String get dictionaryAttributionCategory;

  /// No description provided for @hindiTransliterationCategory.
  ///
  /// In en, this message translates to:
  /// **'Hindi Transliteration'**
  String get hindiTransliterationCategory;

  /// No description provided for @typographyCategory.
  ///
  /// In en, this message translates to:
  /// **'Typography & Fonts'**
  String get typographyCategory;

  /// No description provided for @mediaSourcesCategory.
  ///
  /// In en, this message translates to:
  /// **'Media & Content Discovery'**
  String get mediaSourcesCategory;

  /// No description provided for @softwarePackagesCategory.
  ///
  /// In en, this message translates to:
  /// **'Software Packages'**
  String get softwarePackagesCategory;

  /// No description provided for @readerFont.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get readerFont;

  /// No description provided for @readerFontNotoSansDevanagari.
  ///
  /// In en, this message translates to:
  /// **'Noto Sans Devanagari'**
  String get readerFontNotoSansDevanagari;

  /// No description provided for @readerFontTiroDevanagariHindi.
  ///
  /// In en, this message translates to:
  /// **'Tiro Devanagari Hindi'**
  String get readerFontTiroDevanagariHindi;

  /// No description provided for @readerFontNotoSerifDevanagari.
  ///
  /// In en, this message translates to:
  /// **'Noto Serif Devanagari'**
  String get readerFontNotoSerifDevanagari;

  /// No description provided for @readerFontEczar.
  ///
  /// In en, this message translates to:
  /// **'Eczar'**
  String get readerFontEczar;

  /// No description provided for @readerFontMartel.
  ///
  /// In en, this message translates to:
  /// **'Martel'**
  String get readerFontMartel;

  /// No description provided for @readerFontLaila.
  ///
  /// In en, this message translates to:
  /// **'Laila'**
  String get readerFontLaila;

  /// No description provided for @maintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Wreadom is being updated'**
  String get maintenanceTitle;

  /// No description provided for @maintenanceDefaultMessage.
  ///
  /// In en, this message translates to:
  /// **'We are making improvements. Saving is paused for a short while. Please check back soon.'**
  String get maintenanceDefaultMessage;

  /// No description provided for @updateRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'This version of Wreadom is no longer supported. Please update to continue.'**
  String get updateRequiredMessage;

  /// No description provided for @reloadAction.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get reloadAction;

  /// No description provided for @watchVideoAdTitle.
  ///
  /// In en, this message translates to:
  /// **'Watch Video Ad'**
  String get watchVideoAdTitle;

  /// No description provided for @videoAdStillLoading.
  ///
  /// In en, this message translates to:
  /// **'The video ad is still loading. Please try again in a moment.'**
  String get videoAdStillLoading;

  /// No description provided for @okLabel.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get okLabel;

  /// No description provided for @unableToLoadChapter.
  ///
  /// In en, this message translates to:
  /// **'Unable to load this chapter.'**
  String get unableToLoadChapter;

  /// No description provided for @backToBook.
  ///
  /// In en, this message translates to:
  /// **'Back to book'**
  String get backToBook;

  /// No description provided for @tryAnotherImage.
  ///
  /// In en, this message translates to:
  /// **'Try Another Image'**
  String get tryAnotherImage;

  /// No description provided for @findCover.
  ///
  /// In en, this message translates to:
  /// **'Find Cover'**
  String get findCover;

  /// No description provided for @bookChangedElsewhereTitle.
  ///
  /// In en, this message translates to:
  /// **'This book changed elsewhere'**
  String get bookChangedElsewhereTitle;

  /// No description provided for @bookChangedElsewhereBody.
  ///
  /// In en, this message translates to:
  /// **'It was edited on another device or by a co-author, so your latest edits are not saved to your account yet. They are kept on this device.'**
  String get bookChangedElsewhereBody;

  /// No description provided for @decideLater.
  ///
  /// In en, this message translates to:
  /// **'Decide later'**
  String get decideLater;

  /// No description provided for @loadLatestVersion.
  ///
  /// In en, this message translates to:
  /// **'Load latest version'**
  String get loadLatestVersion;

  /// No description provided for @keepMyVersion.
  ///
  /// In en, this message translates to:
  /// **'Keep my version'**
  String get keepMyVersion;

  /// No description provided for @bannerDetails.
  ///
  /// In en, this message translates to:
  /// **'Banner Details'**
  String get bannerDetails;

  /// No description provided for @bannerNotFound.
  ///
  /// In en, this message translates to:
  /// **'Banner not found'**
  String get bannerNotFound;

  /// No description provided for @couldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open link: {url}'**
  String couldNotOpenLink(String url);

  /// No description provided for @errorOpeningLink.
  ///
  /// In en, this message translates to:
  /// **'Error opening link'**
  String get errorOpeningLink;

  /// No description provided for @readerTapToTurnPages.
  ///
  /// In en, this message translates to:
  /// **'Tap sides to turn pages'**
  String get readerTapToTurnPages;

  /// No description provided for @readerTapToTurnPagesDescription.
  ///
  /// In en, this message translates to:
  /// **'Tap the left or right edge to move one screen.'**
  String get readerTapToTurnPagesDescription;

  /// No description provided for @readerPreviousScreen.
  ///
  /// In en, this message translates to:
  /// **'Previous screen'**
  String get readerPreviousScreen;

  /// No description provided for @readerNextScreen.
  ///
  /// In en, this message translates to:
  /// **'Next screen'**
  String get readerNextScreen;

  /// No description provided for @readerSwipeToScroll.
  ///
  /// In en, this message translates to:
  /// **'Swipe to scroll'**
  String get readerSwipeToScroll;

  /// No description provided for @readerGestureDismiss.
  ///
  /// In en, this message translates to:
  /// **'Tap anywhere to start reading'**
  String get readerGestureDismiss;

  /// No description provided for @readerGestureSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'You can turn this off in reader settings.'**
  String get readerGestureSettingsHint;

  /// No description provided for @readerTapToToggleControls.
  ///
  /// In en, this message translates to:
  /// **'Tap the center to hide or show controls'**
  String get readerTapToToggleControls;

  /// No description provided for @supportAuthor.
  ///
  /// In en, this message translates to:
  /// **'Support author'**
  String get supportAuthor;

  /// No description provided for @supportAuthorTitle.
  ///
  /// In en, this message translates to:
  /// **'Support {name}'**
  String supportAuthorTitle(String name);

  /// No description provided for @supportDirectNote.
  ///
  /// In en, this message translates to:
  /// **'100% of your support goes directly to the author through UPI. Wreadom takes no fee.'**
  String get supportDirectNote;

  /// No description provided for @supportChooseAmount.
  ///
  /// In en, this message translates to:
  /// **'Choose an amount'**
  String get supportChooseAmount;

  /// No description provided for @supportCustomAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount (₹)'**
  String get supportCustomAmount;

  /// No description provided for @supportPayWithUpi.
  ///
  /// In en, this message translates to:
  /// **'Pay with UPI app'**
  String get supportPayWithUpi;

  /// No description provided for @supportShowQr.
  ///
  /// In en, this message translates to:
  /// **'Show QR code'**
  String get supportShowQr;

  /// No description provided for @supportQrHint.
  ///
  /// In en, this message translates to:
  /// **'Scan this QR with any UPI app'**
  String get supportQrHint;

  /// No description provided for @supportCopyUpiId.
  ///
  /// In en, this message translates to:
  /// **'Copy UPI ID'**
  String get supportCopyUpiId;

  /// No description provided for @supportUpiIdCopied.
  ///
  /// In en, this message translates to:
  /// **'UPI ID copied'**
  String get supportUpiIdCopied;

  /// No description provided for @supportNoUpiApp.
  ///
  /// In en, this message translates to:
  /// **'No UPI app found. Use the QR code or copy the UPI ID.'**
  String get supportNoUpiApp;

  /// No description provided for @supportIPaid.
  ///
  /// In en, this message translates to:
  /// **'I\'ve paid'**
  String get supportIPaid;

  /// No description provided for @supportIPaidHint.
  ///
  /// In en, this message translates to:
  /// **'After paying, tap below so the author is notified and you appear in the supporters list.'**
  String get supportIPaidHint;

  /// No description provided for @supportUtrLabel.
  ///
  /// In en, this message translates to:
  /// **'UPI reference no. (optional)'**
  String get supportUtrLabel;

  /// No description provided for @supportUtrHelper.
  ///
  /// In en, this message translates to:
  /// **'12 digits. Helps the author confirm your payment.'**
  String get supportUtrHelper;

  /// No description provided for @supportInvalidUtr.
  ///
  /// In en, this message translates to:
  /// **'Enter a 12-digit reference number'**
  String get supportInvalidUtr;

  /// No description provided for @supportClaimSent.
  ///
  /// In en, this message translates to:
  /// **'Thank you! The author has been notified.'**
  String get supportClaimSent;

  /// No description provided for @supportClaimFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send. Please try again.'**
  String get supportClaimFailed;

  /// No description provided for @supportSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Receive support'**
  String get supportSettingsTitle;

  /// No description provided for @supportSettingsEnable.
  ///
  /// In en, this message translates to:
  /// **'Let readers support me via UPI'**
  String get supportSettingsEnable;

  /// No description provided for @supportUpiIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Your UPI ID'**
  String get supportUpiIdLabel;

  /// No description provided for @supportUpiIdHelper.
  ///
  /// In en, this message translates to:
  /// **'e.g. name@bank. Readers pay you directly; Wreadom takes no fee.'**
  String get supportUpiIdHelper;

  /// No description provided for @supportInvalidUpiId.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid UPI ID'**
  String get supportInvalidUpiId;

  /// No description provided for @supportMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Thank-you message (optional)'**
  String get supportMessageLabel;

  /// No description provided for @supportBusinessNote.
  ///
  /// In en, this message translates to:
  /// **'If you receive frequent payments, consider using a business UPI ID.'**
  String get supportBusinessNote;

  /// No description provided for @supportSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get supportSave;

  /// No description provided for @supportSaved.
  ///
  /// In en, this message translates to:
  /// **'Support settings saved'**
  String get supportSaved;

  /// No description provided for @supportersTitle.
  ///
  /// In en, this message translates to:
  /// **'Supporters'**
  String get supportersTitle;

  /// No description provided for @supporterVerified.
  ///
  /// In en, this message translates to:
  /// **'Confirmed by the author'**
  String get supporterVerified;

  /// No description provided for @supporterUnverified.
  ///
  /// In en, this message translates to:
  /// **'Awaiting author confirmation'**
  String get supporterUnverified;

  /// No description provided for @supportConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm received'**
  String get supportConfirm;

  /// No description provided for @supportHide.
  ///
  /// In en, this message translates to:
  /// **'Hide from list'**
  String get supportHide;

  /// No description provided for @supportConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Marked as received'**
  String get supportConfirmed;

  /// No description provided for @supportTagline.
  ///
  /// In en, this message translates to:
  /// **'100% of your support goes to the author through UPI. No fees.'**
  String get supportTagline;

  /// No description provided for @supportYourSupporters.
  ///
  /// In en, this message translates to:
  /// **'Your supporters'**
  String get supportYourSupporters;

  /// No description provided for @supportPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Needs your confirmation'**
  String get supportPendingTitle;

  /// No description provided for @supportReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get supportReceived;

  /// No description provided for @supportNotReceived.
  ///
  /// In en, this message translates to:
  /// **'Not received'**
  String get supportNotReceived;

  /// No description provided for @supportSaysPaid.
  ///
  /// In en, this message translates to:
  /// **'Says they paid'**
  String get supportSaysPaid;

  /// No description provided for @supportSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Let readers support your writing'**
  String get supportSetupTitle;

  /// No description provided for @supportSetupBody.
  ///
  /// In en, this message translates to:
  /// **'Add your UPI ID and readers can tip you directly. You keep 100%.'**
  String get supportSetupBody;

  /// No description provided for @supportSetupAction.
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get supportSetupAction;

  /// No description provided for @supportersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 supporter} other{{count} supporters}}'**
  String supportersCount(int count);

  /// No description provided for @supportConfirmedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} confirmed'**
  String supportConfirmedCount(int count);

  /// No description provided for @supportPendingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} pending'**
  String supportPendingCount(int count);

  /// No description provided for @supportUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get supportUndo;

  /// No description provided for @supportRemoveFromList.
  ///
  /// In en, this message translates to:
  /// **'Remove from list'**
  String get supportRemoveFromList;

  /// No description provided for @supportActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update: {error}'**
  String supportActionFailed(String error);

  /// No description provided for @supportMarkedNotReceived.
  ///
  /// In en, this message translates to:
  /// **'Marked as not received'**
  String get supportMarkedNotReceived;

  /// No description provided for @supportContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get supportContinue;

  /// No description provided for @supportStepAmountTitle.
  ///
  /// In en, this message translates to:
  /// **'How much would you like to give?'**
  String get supportStepAmountTitle;

  /// No description provided for @supportStepPayTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how to pay ₹{amount}'**
  String supportStepPayTitle(int amount);

  /// No description provided for @supportPaidPrompt.
  ///
  /// In en, this message translates to:
  /// **'Paid? Let the author know'**
  String get supportPaidPrompt;

  /// No description provided for @supportOpenedHint.
  ///
  /// In en, this message translates to:
  /// **'Finish the payment in your UPI app, then come back and tap \"I\'ve paid\".'**
  String get supportOpenedHint;

  /// No description provided for @supportMoreSupporters.
  ///
  /// In en, this message translates to:
  /// **'Show all supporters'**
  String get supportMoreSupporters;

  /// No description provided for @supportAuthorNote.
  ///
  /// In en, this message translates to:
  /// **'A thank-you note from {name}'**
  String supportAuthorNote(String name);

  /// No description provided for @supportStripTitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying {name}\'s writing?'**
  String supportStripTitle(String name);

  /// No description provided for @supportOnlyYouInfo.
  ///
  /// In en, this message translates to:
  /// **'Only you can see this for now. Your name will show to everyone once the author confirms your support.'**
  String get supportOnlyYouInfo;

  /// No description provided for @pressBackAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get pressBackAgainToExit;

  /// No description provided for @whatsappSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Publish from WhatsApp'**
  String get whatsappSettingsTitle;

  /// No description provided for @whatsappSettingsIntro.
  ///
  /// In en, this message translates to:
  /// **'Send or forward your story, poem or article on WhatsApp and the Wreadom bot saves it as a draft and helps you publish it.'**
  String get whatsappSettingsIntro;

  /// No description provided for @whatsappLinkedNumber.
  ///
  /// In en, this message translates to:
  /// **'Linked number'**
  String get whatsappLinkedNumber;

  /// No description provided for @whatsappLinkedSince.
  ///
  /// In en, this message translates to:
  /// **'Linked on {date}'**
  String whatsappLinkedSince(String date);

  /// No description provided for @whatsappNotLinked.
  ///
  /// In en, this message translates to:
  /// **'No number linked'**
  String get whatsappNotLinked;

  /// No description provided for @whatsappConnectSteps.
  ///
  /// In en, this message translates to:
  /// **'1. Tap the button. WhatsApp opens with the message \"जोड़ें\" — send it.\n2. The bot replies with a link. Open it and confirm with this account.'**
  String get whatsappConnectSteps;

  /// No description provided for @whatsappConnectButton.
  ///
  /// In en, this message translates to:
  /// **'Open chat with bot'**
  String get whatsappConnectButton;

  /// No description provided for @whatsappOpenButton.
  ///
  /// In en, this message translates to:
  /// **'Open WhatsApp'**
  String get whatsappOpenButton;

  /// No description provided for @whatsappRemoveButton.
  ///
  /// In en, this message translates to:
  /// **'Remove number'**
  String get whatsappRemoveButton;

  /// No description provided for @whatsappRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove WhatsApp number?'**
  String get whatsappRemoveTitle;

  /// No description provided for @whatsappRemoveMessage.
  ///
  /// In en, this message translates to:
  /// **'You will no longer be able to publish from this number. Your works and drafts stay safe, and you can link again any time.'**
  String get whatsappRemoveMessage;

  /// No description provided for @whatsappRemoved.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp number removed'**
  String get whatsappRemoved;

  /// No description provided for @whatsappRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove the number. Please try again.'**
  String get whatsappRemoveFailed;

  /// No description provided for @whatsappComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Publishing from WhatsApp is coming soon.'**
  String get whatsappComingSoon;

  /// No description provided for @whatsappDisclosure.
  ///
  /// In en, this message translates to:
  /// **'When you link a number it is saved to your account, and messages pass through Meta (WhatsApp).'**
  String get whatsappDisclosure;

  /// No description provided for @whatsappPrivacyLink.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get whatsappPrivacyLink;

  /// No description provided for @whatsappTermsLink.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get whatsappTermsLink;

  /// No description provided for @whatsappAddNumber.
  ///
  /// In en, this message translates to:
  /// **'Add WhatsApp number'**
  String get whatsappAddNumber;

  /// No description provided for @whatsappLinkButton.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get whatsappLinkButton;

  /// No description provided for @whatsappUnlinkButton.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get whatsappUnlinkButton;

  /// No description provided for @whatsappLinkScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Link WhatsApp'**
  String get whatsappLinkScreenTitle;

  /// No description provided for @whatsappLinkFor.
  ///
  /// In en, this message translates to:
  /// **'Link WhatsApp to {name}'**
  String whatsappLinkFor(String name);

  /// No description provided for @whatsappLinkNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'This number will be linked'**
  String get whatsappLinkNumberLabel;

  /// No description provided for @whatsappLinkWarning.
  ///
  /// In en, this message translates to:
  /// **'Continue only if you just messaged Wreadom on WhatsApp from this same number. If someone sent you this link, close it.'**
  String get whatsappLinkWarning;

  /// No description provided for @whatsappLinkConsent.
  ///
  /// In en, this message translates to:
  /// **'I agree that this WhatsApp number is saved to my Wreadom account and Wreadom may message me on it about my writing and account.'**
  String get whatsappLinkConsent;

  /// No description provided for @whatsappLinkConfirm.
  ///
  /// In en, this message translates to:
  /// **'Link number'**
  String get whatsappLinkConfirm;

  /// No description provided for @whatsappLinkDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Account linked'**
  String get whatsappLinkDoneTitle;

  /// No description provided for @whatsappLinkDoneMessage.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp number ••{last4} is now linked to your account. Return to WhatsApp — the bot has sent you the next step.'**
  String whatsappLinkDoneMessage(String last4);

  /// No description provided for @whatsappLinkReturn.
  ///
  /// In en, this message translates to:
  /// **'Return to WhatsApp'**
  String get whatsappLinkReturn;

  /// No description provided for @whatsappLinkInvalidTitle.
  ///
  /// In en, this message translates to:
  /// **'Link not valid'**
  String get whatsappLinkInvalidTitle;

  /// No description provided for @whatsappLinkInvalidHint.
  ///
  /// In en, this message translates to:
  /// **'Send any message to the WhatsApp bot to get a new link.'**
  String get whatsappLinkInvalidHint;

  /// No description provided for @whatsappLinkNotAllowedTitle.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get whatsappLinkNotAllowedTitle;

  /// No description provided for @whatsappLinkNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Publishing from WhatsApp is open to selected writers for now.'**
  String get whatsappLinkNotAllowed;

  /// No description provided for @whatsappLinkElsewhereTitle.
  ///
  /// In en, this message translates to:
  /// **'This number is linked to another account'**
  String get whatsappLinkElsewhereTitle;

  /// No description provided for @whatsappLinkElsewhere.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp number ••{last4} is already linked to another Wreadom account. One number can have only one account.\n\nTo link it here, first send \"अनलिंक\" from that number on WhatsApp, then get a new link.'**
  String whatsappLinkElsewhere(String last4);

  /// No description provided for @whatsappLinkHasOtherTitle.
  ///
  /// In en, this message translates to:
  /// **'A number is already linked'**
  String get whatsappLinkHasOtherTitle;

  /// No description provided for @whatsappLinkHasOther.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp number ••{oldLast4} is already linked to your Wreadom account. One account can have only one number.\n\nTo link the new number ••{newLast4}, unlink the old one first.'**
  String whatsappLinkHasOther(String oldLast4, String newLast4);

  /// No description provided for @whatsappLinkUnlinkOld.
  ///
  /// In en, this message translates to:
  /// **'Unlink old number ••{last4}'**
  String whatsappLinkUnlinkOld(String last4);

  /// No description provided for @whatsappLinkKeepOld.
  ///
  /// In en, this message translates to:
  /// **'Keep old number'**
  String get whatsappLinkKeepOld;

  /// No description provided for @whatsappLinkKeptOldTitle.
  ///
  /// In en, this message translates to:
  /// **'Old number stays linked'**
  String get whatsappLinkKeptOldTitle;

  /// No description provided for @whatsappLinkKeptOld.
  ///
  /// In en, this message translates to:
  /// **'Number ••{oldLast4} stays linked to your account. The new number ••{newLast4} was not linked.'**
  String whatsappLinkKeptOld(String oldLast4, String newLast4);

  /// No description provided for @whatsappLinkProblemTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get whatsappLinkProblemTitle;

  /// No description provided for @whatsappLinkCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not check this link. Please try again.'**
  String get whatsappLinkCheckFailed;

  /// No description provided for @whatsappLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not link the account. Please try again.'**
  String get whatsappLinkFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
