import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_am.dart';
import 'app_localizations_en.dart';
import 'app_localizations_om.dart';
import 'app_localizations_so.dart';
import 'app_localizations_ti.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('am'),
    Locale('en'),
    Locale('om'),
    Locale('so'),
    Locale('ti'),
  ];

  /// Application name
  ///
  /// In en, this message translates to:
  /// **'Barter Ethio'**
  String get appName;

  /// Slogan on login screen
  ///
  /// In en, this message translates to:
  /// **'Trade what you have for what you want.'**
  String get tagline;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Barter'**
  String get welcome;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue bartering.'**
  String get signInToContinue;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @orSignInWithEmail.
  ///
  /// In en, this message translates to:
  /// **'or sign in with email'**
  String get orSignInWithEmail;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'or continue with'**
  String get orContinueWith;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get emailHint;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get emailInvalid;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @passwordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Min 6 characters'**
  String get passwordMinLength;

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

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get signOut;

  /// No description provided for @facebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook'**
  String get facebook;

  /// No description provided for @apple.
  ///
  /// In en, this message translates to:
  /// **'Apple'**
  String get apple;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// Shown when tapping a not-yet-implemented login option
  ///
  /// In en, this message translates to:
  /// **'{provider} login is coming soon'**
  String comingSoon(String provider);

  /// No description provided for @testAccounts.
  ///
  /// In en, this message translates to:
  /// **'Test accounts (password: password123)'**
  String get testAccounts;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get loginFailed;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid credentials'**
  String get invalidCredentials;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your matches'**
  String get homeTitle;

  /// No description provided for @noMatchesYet.
  ///
  /// In en, this message translates to:
  /// **'No matches yet'**
  String get noMatchesYet;

  /// No description provided for @noMatchesMessage.
  ///
  /// In en, this message translates to:
  /// **'Post another product with more categories you want — matches appear here automatically.'**
  String get noMatchesMessage;

  /// No description provided for @findingMatches.
  ///
  /// In en, this message translates to:
  /// **'Finding matches...'**
  String get findingMatches;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @upgradeForMore.
  ///
  /// In en, this message translates to:
  /// **'upgrade for more'**
  String get upgradeForMore;

  /// No description provided for @matchesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No matches} =1{1 match} other{{count} matches}}'**
  String matchesCount(int count);

  /// No description provided for @chats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chats;

  /// No description provided for @noChatsYet.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get noChatsYet;

  /// No description provided for @noChatsMessage.
  ///
  /// In en, this message translates to:
  /// **'Send an offer from a match to start a conversation. All your active barter negotiations appear here.'**
  String get noChatsMessage;

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// No description provided for @sayHi.
  ///
  /// In en, this message translates to:
  /// **'Say hi and arrange the details.'**
  String get sayHi;

  /// No description provided for @writeMessage.
  ///
  /// In en, this message translates to:
  /// **'Write a message...'**
  String get writeMessage;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @postProduct.
  ///
  /// In en, this message translates to:
  /// **'Post product'**
  String get postProduct;

  /// No description provided for @postYourFirstProduct.
  ///
  /// In en, this message translates to:
  /// **'Post your first product'**
  String get postYourFirstProduct;

  /// No description provided for @postProductTitle.
  ///
  /// In en, this message translates to:
  /// **'Post a product'**
  String get postProductTitle;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @titleHint.
  ///
  /// In en, this message translates to:
  /// **'iPhone 15 Pro'**
  String get titleHint;

  /// No description provided for @titleMinLength.
  ///
  /// In en, this message translates to:
  /// **'Min 3 characters'**
  String get titleMinLength;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @descriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Condition, age, extras...'**
  String get descriptionHint;

  /// No description provided for @descriptionMinLength.
  ///
  /// In en, this message translates to:
  /// **'Min 10 characters'**
  String get descriptionMinLength;

  /// No description provided for @condition.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get condition;

  /// No description provided for @conditionNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get conditionNew;

  /// No description provided for @conditionLikeNew.
  ///
  /// In en, this message translates to:
  /// **'Like new'**
  String get conditionLikeNew;

  /// No description provided for @conditionGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get conditionGood;

  /// No description provided for @conditionFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get conditionFair;

  /// No description provided for @estimatedValue.
  ///
  /// In en, this message translates to:
  /// **'Estimated value (ETB)'**
  String get estimatedValue;

  /// No description provided for @estimatedValueHint.
  ///
  /// In en, this message translates to:
  /// **'12000'**
  String get estimatedValueHint;

  /// No description provided for @invalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a number'**
  String get invalidNumber;

  /// No description provided for @categoryPrompt.
  ///
  /// In en, this message translates to:
  /// **'What category is your item?'**
  String get categoryPrompt;

  /// No description provided for @wantedPrompt.
  ///
  /// In en, this message translates to:
  /// **'What do you want in exchange?'**
  String get wantedPrompt;

  /// No description provided for @selectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get selectCategory;

  /// No description provided for @selectCategoryError.
  ///
  /// In en, this message translates to:
  /// **'Select what category your item is'**
  String get selectCategoryError;

  /// No description provided for @selectWantedError.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one category you want'**
  String get selectWantedError;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add a photo'**
  String get addPhoto;

  /// No description provided for @offer.
  ///
  /// In en, this message translates to:
  /// **'Offer'**
  String get offer;

  /// No description provided for @sendOffer.
  ///
  /// In en, this message translates to:
  /// **'Send offer'**
  String get sendOffer;

  /// No description provided for @acceptOffer.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptOffer;

  /// No description provided for @declineOffer.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get declineOffer;

  /// No description provided for @cancelOffer.
  ///
  /// In en, this message translates to:
  /// **'Cancel offer'**
  String get cancelOffer;

  /// No description provided for @completeSwap.
  ///
  /// In en, this message translates to:
  /// **'Mark as completed'**
  String get completeSwap;

  /// No description provided for @offerAccepted.
  ///
  /// In en, this message translates to:
  /// **'Offer accepted'**
  String get offerAccepted;

  /// No description provided for @offerDeclined.
  ///
  /// In en, this message translates to:
  /// **'Offer declined'**
  String get offerDeclined;

  /// No description provided for @offerCancelled.
  ///
  /// In en, this message translates to:
  /// **'Offer cancelled'**
  String get offerCancelled;

  /// No description provided for @swapCompleted.
  ///
  /// In en, this message translates to:
  /// **'Swap completed'**
  String get swapCompleted;

  /// No description provided for @offerSent.
  ///
  /// In en, this message translates to:
  /// **'Offer sent! The owner will be notified.'**
  String get offerSent;

  /// No description provided for @youGive.
  ///
  /// In en, this message translates to:
  /// **'You give'**
  String get youGive;

  /// No description provided for @youGet.
  ///
  /// In en, this message translates to:
  /// **'You get'**
  String get youGet;

  /// No description provided for @barterDeal.
  ///
  /// In en, this message translates to:
  /// **'Barter deal'**
  String get barterDeal;

  /// No description provided for @aboutProduct.
  ///
  /// In en, this message translates to:
  /// **'About: {title}'**
  String aboutProduct(String title);

  /// No description provided for @fromPerson.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String fromPerson(String name);

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @declined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get declined;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @swapped.
  ///
  /// In en, this message translates to:
  /// **'Swapped'**
  String get swapped;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorGeneric;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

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

  /// No description provided for @amharic.
  ///
  /// In en, this message translates to:
  /// **'አማርኛ'**
  String get amharic;

  /// No description provided for @declineOfferConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Decline offer?'**
  String get declineOfferConfirmTitle;

  /// No description provided for @declineOfferConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'The offer will be closed and both products unlocked.'**
  String get declineOfferConfirmMessage;

  /// No description provided for @acceptOfferConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Accept offer?'**
  String get acceptOfferConfirmTitle;

  /// No description provided for @acceptOfferConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Ownership of both products will transfer immediately. Meet the other person to physically exchange items.'**
  String get acceptOfferConfirmMessage;

  /// No description provided for @cancelOfferConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel offer?'**
  String get cancelOfferConfirmTitle;

  /// No description provided for @cancelOfferConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'The offer will be withdrawn. Both products unlock.'**
  String get cancelOfferConfirmMessage;

  /// No description provided for @completeSwapConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark swap complete?'**
  String get completeSwapConfirmTitle;

  /// No description provided for @completeSwapConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Only do this after you have physically exchanged items.'**
  String get completeSwapConfirmMessage;

  /// No description provided for @chatClosedCompleted.
  ///
  /// In en, this message translates to:
  /// **'Swap completed — chat is closed.'**
  String get chatClosedCompleted;

  /// No description provided for @chatClosedOther.
  ///
  /// In en, this message translates to:
  /// **'This offer is {status}. Chat is closed.'**
  String chatClosedOther(String status);

  /// Fallback when name is missing
  ///
  /// In en, this message translates to:
  /// **'Someone'**
  String get someone;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// No description provided for @loadingConversations.
  ///
  /// In en, this message translates to:
  /// **'Loading conversations...'**
  String get loadingConversations;

  /// No description provided for @sender.
  ///
  /// In en, this message translates to:
  /// **'Sender'**
  String get sender;

  /// No description provided for @receiver.
  ///
  /// In en, this message translates to:
  /// **'Receiver'**
  String get receiver;

  /// No description provided for @newOffer.
  ///
  /// In en, this message translates to:
  /// **'New offer'**
  String get newOffer;

  /// No description provided for @attachment.
  ///
  /// In en, this message translates to:
  /// **'📎 Message'**
  String get attachment;

  /// No description provided for @timeNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get timeNow;

  /// No description provided for @timeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count}m'**
  String timeMinutes(int count);

  /// No description provided for @timeHours.
  ///
  /// In en, this message translates to:
  /// **'{count}h'**
  String timeHours(int count);

  /// No description provided for @timeDays.
  ///
  /// In en, this message translates to:
  /// **'{count}d'**
  String timeDays(int count);

  /// No description provided for @productTitle.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get productTitle;

  /// No description provided for @matchPercentBadge.
  ///
  /// In en, this message translates to:
  /// **'{score}% match'**
  String matchPercentBadge(int score);

  /// No description provided for @untitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get untitled;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @noDescription.
  ///
  /// In en, this message translates to:
  /// **'No description'**
  String get noDescription;

  /// No description provided for @ownerWantsInExchange.
  ///
  /// In en, this message translates to:
  /// **'Owner wants in exchange'**
  String get ownerWantsInExchange;

  /// No description provided for @lookingFor.
  ///
  /// In en, this message translates to:
  /// **'Looking for: {kw}'**
  String lookingFor(String kw);

  /// No description provided for @listedBy.
  ///
  /// In en, this message translates to:
  /// **'Listed by'**
  String get listedBy;

  /// No description provided for @productUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This product is {status} — you can no longer send an offer.'**
  String productUnavailable(String status);

  /// No description provided for @categoryFallback.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryFallback;

  /// AppBar title of CreateRequestScreen
  ///
  /// In en, this message translates to:
  /// **'Post a request'**
  String get postARequest;

  /// Section label for title field
  ///
  /// In en, this message translates to:
  /// **'What do you need?'**
  String get whatDoYouNeed;

  /// Hint text for Create Request title field
  ///
  /// In en, this message translates to:
  /// **'e.g. iPhone 12, 40GB storage, 6GB RAM'**
  String get requestTitleHint;

  /// Section label for description
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// Hint for Create Request description field
  ///
  /// In en, this message translates to:
  /// **'Condition, color, extra requirements…'**
  String get requestDescriptionHint;

  /// Category section label
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// Error when categories fail
  ///
  /// In en, this message translates to:
  /// **'Could not load categories'**
  String get couldNotLoadCategories;

  /// Payment type section label
  ///
  /// In en, this message translates to:
  /// **'How will you pay?'**
  String get howWillYouPay;

  /// Cash payment type
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// Barter payment type
  ///
  /// In en, this message translates to:
  /// **'Barter'**
  String get barter;

  /// Either cash or barter
  ///
  /// In en, this message translates to:
  /// **'Either'**
  String get either;

  /// Budget section label
  ///
  /// In en, this message translates to:
  /// **'Budget (ETB, optional)'**
  String get budgetEthOptional;

  /// Minimum label
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get min;

  /// Maximum label
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get max;

  /// Specifications section label
  ///
  /// In en, this message translates to:
  /// **'Specifications (optional)'**
  String get specificationsOptional;

  /// Add button
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// Spec key input hint
  ///
  /// In en, this message translates to:
  /// **'Key (e.g. storage)'**
  String get specKeyHint;

  /// Spec value input hint
  ///
  /// In en, this message translates to:
  /// **'Value (e.g. 40GB)'**
  String get specValueHint;

  /// Location section label
  ///
  /// In en, this message translates to:
  /// **'Pickup location (optional)'**
  String get pickupLocationOptional;

  /// Spinner message while GPS is fetching
  ///
  /// In en, this message translates to:
  /// **'Getting your location…'**
  String get gettingYourLocation;

  /// Location button when already captured
  ///
  /// In en, this message translates to:
  /// **'Update my location'**
  String get updateMyLocation;

  /// Location button before capture
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get useMyCurrentLocation;

  /// Chip showing captured coordinates
  ///
  /// In en, this message translates to:
  /// **'GPS captured · {lat}, {lng}'**
  String gpsCaptured(String lat, String lng);

  /// Location name text field hint
  ///
  /// In en, this message translates to:
  /// **'e.g. Addis Ababa, Bole'**
  String get locationNameHint;

  /// Hint shown under the location field when GPS is captured
  ///
  /// In en, this message translates to:
  /// **'Tap the field to edit the text label — GPS coordinates stay attached.'**
  String get locationEditHint;

  /// Hint shown under the location field when no GPS yet
  ///
  /// In en, this message translates to:
  /// **'Tap the button above to attach GPS, or type a location manually.'**
  String get locationAttachHint;

  /// Post request button and FAB label
  ///
  /// In en, this message translates to:
  /// **'Post request'**
  String get postRequest;

  /// Validation error snackbar
  ///
  /// In en, this message translates to:
  /// **'Title must be at least 3 characters'**
  String get titleTooShort;

  /// Validation error snackbar
  ///
  /// In en, this message translates to:
  /// **'Please add a short description'**
  String get addDescriptionPrompt;

  /// Validation error snackbar
  ///
  /// In en, this message translates to:
  /// **'Pick a category'**
  String get pickCategoryPrompt;

  /// Validation error snackbar
  ///
  /// In en, this message translates to:
  /// **'Min budget cannot exceed max budget'**
  String get budgetRangeInvalid;

  /// Success snackbar after posting a request
  ///
  /// In en, this message translates to:
  /// **'Request posted — matching sellers notified ✅'**
  String get requestPostedSuccess;

  /// Location service disabled snackbar
  ///
  /// In en, this message translates to:
  /// **'Please turn on your device location, then try again.'**
  String get turnOnLocation;

  /// Permission denied snackbar
  ///
  /// In en, this message translates to:
  /// **'Location permission denied.'**
  String get locationPermissionDenied;

  /// Permission permanently denied snackbar
  ///
  /// In en, this message translates to:
  /// **'Location permission blocked. Enable it in app settings.'**
  String get locationPermissionBlocked;

  /// Success snackbar after GPS capture
  ///
  /// In en, this message translates to:
  /// **'Location captured 📍'**
  String get locationCaptured;

  /// Geolocator exception snackbar
  ///
  /// In en, this message translates to:
  /// **'Location services are disabled.'**
  String get locationServicesDisabled;

  /// GPS timeout snackbar
  ///
  /// In en, this message translates to:
  /// **'Could not get location in time. Move to an open area and retry.'**
  String get locationTimeout;

  /// Permission exception snackbar
  ///
  /// In en, this message translates to:
  /// **'Permission denied. Location was not captured.'**
  String get locationDeniedByUser;

  /// Generic location error snackbar
  ///
  /// In en, this message translates to:
  /// **'Location error: {error}'**
  String locationError(String error);

  /// Title of WantedBoardScreen
  ///
  /// In en, this message translates to:
  /// **'Wanted board'**
  String get wantedBoard;

  /// Subtitle of WantedBoardScreen
  ///
  /// In en, this message translates to:
  /// **'See what people are looking for'**
  String get wantedBoardSubtitle;

  /// Browse tab label
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get browse;

  /// My Requests tab label
  ///
  /// In en, this message translates to:
  /// **'My Requests'**
  String get myRequests;

  /// My Replies tab label
  ///
  /// In en, this message translates to:
  /// **'My Replies'**
  String get myReplies;

  /// Loading message
  ///
  /// In en, this message translates to:
  /// **'Loading requests…'**
  String get loadingRequests;

  /// Empty state title
  ///
  /// In en, this message translates to:
  /// **'No requests yet'**
  String get noRequestsYet;

  /// Empty state title
  ///
  /// In en, this message translates to:
  /// **'No replies yet'**
  String get noRepliesYet;

  /// Empty state title
  ///
  /// In en, this message translates to:
  /// **'Nobody is asking yet'**
  String get nobodyAskingYet;

  /// Empty state hint for My Requests
  ///
  /// In en, this message translates to:
  /// **'Tap “Post request” to tell sellers what you need.'**
  String get tapPostRequestHint;

  /// Empty state hint for My Replies
  ///
  /// In en, this message translates to:
  /// **'Browse the board and respond to open requests.'**
  String get browseBoardHint;

  /// Empty state hint for Browse
  ///
  /// In en, this message translates to:
  /// **'The board is quiet. Be the first to post.'**
  String get boardQuietHint;

  /// AppBar title of RequestDetailScreen
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get request;

  /// Accept confirmation title
  ///
  /// In en, this message translates to:
  /// **'Accept this reply?'**
  String get acceptThisReply;

  /// Accept confirmation body
  ///
  /// In en, this message translates to:
  /// **'The other person will be notified and a chat will open so you can finalize the deal.'**
  String get acceptReplyBody;

  /// Accept button label
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// Success snackbar after accepting a reply
  ///
  /// In en, this message translates to:
  /// **'Reply accepted — starting chat 🎉'**
  String get replyAcceptedSuccess;

  /// Success snackbar after withdrawing reply
  ///
  /// In en, this message translates to:
  /// **'Reply withdrawn'**
  String get replyWithdrawn;

  /// Primary CTA for non-author
  ///
  /// In en, this message translates to:
  /// **'Respond to this request'**
  String get respondToRequest;

  /// Header above replies for author
  ///
  /// In en, this message translates to:
  /// **'Pick the best offer'**
  String get pickBestOffer;

  /// Reply count with plural
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No replies yet} =1{1 reply} other{{count} replies}}'**
  String replyCount(int count);

  /// Empty replies hint for author
  ///
  /// In en, this message translates to:
  /// **'No replies yet. Matching sellers were notified — pull down to refresh.'**
  String get noRepliesPullToRefresh;

  /// Section label for own reply
  ///
  /// In en, this message translates to:
  /// **'Your reply'**
  String get yourReply;

  /// Banner for closed request
  ///
  /// In en, this message translates to:
  /// **'A reply was accepted — deal is in progress.'**
  String get replyAcceptedBanner;

  /// Button to withdraw own reply
  ///
  /// In en, this message translates to:
  /// **'Withdraw my reply'**
  String get withdrawMyReply;

  /// Reply bottom sheet title
  ///
  /// In en, this message translates to:
  /// **'Reply to request'**
  String get replyToRequest;

  /// Reply bottom sheet subtitle
  ///
  /// In en, this message translates to:
  /// **'The requester will be notified.'**
  String get requesterWillBeNotified;

  /// Product picker label
  ///
  /// In en, this message translates to:
  /// **'Attach a product (optional)'**
  String get attachProductOptional;

  /// Hint when user has no available products
  ///
  /// In en, this message translates to:
  /// **'No available products — reply will be message-only.'**
  String get noAvailableProductsMessage;

  /// Price field hint
  ///
  /// In en, this message translates to:
  /// **'Ask price (ETB, optional)'**
  String get askPriceOptional;

  /// Message field hint in reply sheet
  ///
  /// In en, this message translates to:
  /// **'Write your message…'**
  String get replyMessageHint;

  /// Send button in reply sheet
  ///
  /// In en, this message translates to:
  /// **'Send reply'**
  String get sendReply;

  /// Generic loading
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// Label for attached product in a reply
  ///
  /// In en, this message translates to:
  /// **'Offers: {title}'**
  String offers(String title);

  /// Success snackbar after replying
  ///
  /// In en, this message translates to:
  /// **'Reply sent ✅'**
  String get replySentSuccess;

  /// Author byline
  ///
  /// In en, this message translates to:
  /// **'by {name}'**
  String postedBy(String name);

  /// ETB amount label
  ///
  /// In en, this message translates to:
  /// **'ETB {amount}'**
  String etbAmount(String amount);

  /// Budget range
  ///
  /// In en, this message translates to:
  /// **'ETB {min} – {max}'**
  String etbRange(String min, String max);

  /// Minimum budget
  ///
  /// In en, this message translates to:
  /// **'ETB {min}+'**
  String etbMinPlus(String min);

  /// Maximum budget
  ///
  /// In en, this message translates to:
  /// **'up to ETB {max}'**
  String etbUpTo(String max);

  /// Request status OPEN
  ///
  /// In en, this message translates to:
  /// **'OPEN'**
  String get statusOpen;

  /// Request status CLOSED
  ///
  /// In en, this message translates to:
  /// **'CLOSED'**
  String get statusClosed;

  /// Request status FULFILLED
  ///
  /// In en, this message translates to:
  /// **'FULFILLED'**
  String get statusFulfilled;

  /// Request status EXPIRED
  ///
  /// In en, this message translates to:
  /// **'EXPIRED'**
  String get statusExpired;

  /// Request status CANCELLED
  ///
  /// In en, this message translates to:
  /// **'CANCELLED'**
  String get statusCancelled;

  /// Reply status PENDING
  ///
  /// In en, this message translates to:
  /// **'PENDING'**
  String get replyPendingStatus;

  /// Reply status ACCEPTED
  ///
  /// In en, this message translates to:
  /// **'ACCEPTED'**
  String get replyAcceptedStatus;

  /// Reply status REJECTED
  ///
  /// In en, this message translates to:
  /// **'REJECTED'**
  String get replyRejectedStatus;

  /// Reply status WITHDRAWN
  ///
  /// In en, this message translates to:
  /// **'WITHDRAWN'**
  String get replyWithdrawnStatus;

  /// No description provided for @premiumUpgradeTitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrade your plan'**
  String get premiumUpgradeTitle;

  /// No description provided for @premiumPickSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick the plan that fits your posting needs.'**
  String get premiumPickSubtitle;

  /// No description provided for @premiumSectionDaily.
  ///
  /// In en, this message translates to:
  /// **'Quick top-up'**
  String get premiumSectionDaily;

  /// No description provided for @premiumSectionCredits.
  ///
  /// In en, this message translates to:
  /// **'Post packs'**
  String get premiumSectionCredits;

  /// No description provided for @premiumSectionPro.
  ///
  /// In en, this message translates to:
  /// **'PRO membership'**
  String get premiumSectionPro;

  /// No description provided for @premiumMaybeLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get premiumMaybeLater;

  /// No description provided for @premiumFallbackBanner.
  ///
  /// In en, this message translates to:
  /// **'Showing default prices — connect to refresh.'**
  String get premiumFallbackBanner;

  /// No description provided for @planDailyPass.
  ///
  /// In en, this message translates to:
  /// **'Daily Pass'**
  String get planDailyPass;

  /// No description provided for @planDailyPassDesc.
  ///
  /// In en, this message translates to:
  /// **'10 posts today · expires at midnight'**
  String get planDailyPassDesc;

  /// No description provided for @planCredit100.
  ///
  /// In en, this message translates to:
  /// **'100 Posts'**
  String get planCredit100;

  /// No description provided for @planCredit100Desc.
  ///
  /// In en, this message translates to:
  /// **'never expires · max 2/day'**
  String get planCredit100Desc;

  /// No description provided for @planCredit500.
  ///
  /// In en, this message translates to:
  /// **'500 Posts'**
  String get planCredit500;

  /// No description provided for @planCredit500Desc.
  ///
  /// In en, this message translates to:
  /// **'never expires · max 2/day'**
  String get planCredit500Desc;

  /// No description provided for @planCredit1000.
  ///
  /// In en, this message translates to:
  /// **'1000 Posts'**
  String get planCredit1000;

  /// No description provided for @planCredit1000Desc.
  ///
  /// In en, this message translates to:
  /// **'never expires · max 2/day'**
  String get planCredit1000Desc;

  /// No description provided for @planMonthlyPro.
  ///
  /// In en, this message translates to:
  /// **'PRO · 30 days'**
  String get planMonthlyPro;

  /// No description provided for @planMonthlyProDesc.
  ///
  /// In en, this message translates to:
  /// **'60 posts · max 2/day'**
  String get planMonthlyProDesc;

  /// No description provided for @planYearlyPro.
  ///
  /// In en, this message translates to:
  /// **'PRO · 1 year'**
  String get planYearlyPro;

  /// No description provided for @planYearlyProDesc.
  ///
  /// In en, this message translates to:
  /// **'720 posts · max 2/day'**
  String get planYearlyProDesc;

  /// No description provided for @badgeSave20.
  ///
  /// In en, this message translates to:
  /// **'SAVE 20%'**
  String get badgeSave20;

  /// No description provided for @badgeSave16.
  ///
  /// In en, this message translates to:
  /// **'SAVE 16%'**
  String get badgeSave16;

  /// No description provided for @badgeBestValue.
  ///
  /// In en, this message translates to:
  /// **'BEST VALUE'**
  String get badgeBestValue;

  /// No description provided for @premiumCompletePayment.
  ///
  /// In en, this message translates to:
  /// **'Complete your payment'**
  String get premiumCompletePayment;

  /// No description provided for @premiumUpdatesAutomatically.
  ///
  /// In en, this message translates to:
  /// **'This screen updates automatically once paid.'**
  String get premiumUpdatesAutomatically;

  /// No description provided for @premiumScanWith.
  ///
  /// In en, this message translates to:
  /// **'Scan with Telebirr, CBE, or Chapa'**
  String get premiumScanWith;

  /// No description provided for @premiumOpenCheckout.
  ///
  /// In en, this message translates to:
  /// **'Open Chapa checkout'**
  String get premiumOpenCheckout;

  /// No description provided for @premiumCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy payment link'**
  String get premiumCopyLink;

  /// No description provided for @premiumLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Payment link copied'**
  String get premiumLinkCopied;

  /// No description provided for @premiumWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for payment…'**
  String get premiumWaiting;

  /// No description provided for @premiumStep1.
  ///
  /// In en, this message translates to:
  /// **'Open Telebirr or Chapa on another phone'**
  String get premiumStep1;

  /// No description provided for @premiumStep2.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR above, or tap Open checkout'**
  String get premiumStep2;

  /// No description provided for @premiumStep3.
  ///
  /// In en, this message translates to:
  /// **'Confirm payment — this screen updates itself'**
  String get premiumStep3;

  /// No description provided for @premiumPaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment confirmed!'**
  String get premiumPaidTitle;

  /// No description provided for @premiumPaidSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your plan is now active on your account.'**
  String get premiumPaidSubtitle;

  /// No description provided for @premiumFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get premiumFailedTitle;

  /// No description provided for @premiumExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'QR expired'**
  String get premiumExpiredTitle;

  /// No description provided for @premiumWindowExpired.
  ///
  /// In en, this message translates to:
  /// **'The payment window has expired.'**
  String get premiumWindowExpired;

  /// No description provided for @premiumTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get premiumTryAgain;

  /// No description provided for @premiumChooseAnotherPlan.
  ///
  /// In en, this message translates to:
  /// **'Choose another plan'**
  String get premiumChooseAnotherPlan;

  /// No description provided for @premiumClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get premiumClose;

  /// No description provided for @limitToMyArea.
  ///
  /// In en, this message translates to:
  /// **'Limit replies to my area'**
  String get limitToMyArea;

  /// No description provided for @limitToMyAreaHint.
  ///
  /// In en, this message translates to:
  /// **'Only people within ~50 km of this location will be able to reply.'**
  String get limitToMyAreaHint;

  /// No description provided for @locationRequiredToReply.
  ///
  /// In en, this message translates to:
  /// **'This request is limited to a specific area. Please enable location access to reply.'**
  String get locationRequiredToReply;

  /// No description provided for @locationWillBeShared.
  ///
  /// In en, this message translates to:
  /// **'Your approximate location will be shared with the requester so they can verify you\'re nearby.'**
  String get locationWillBeShared;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @introDiscoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover things to trade'**
  String get introDiscoverTitle;

  /// No description provided for @introDiscoverBody.
  ///
  /// In en, this message translates to:
  /// **'Browse local items and find a match for something you already own.'**
  String get introDiscoverBody;

  /// No description provided for @introWantedTitle.
  ///
  /// In en, this message translates to:
  /// **'Say what you need'**
  String get introWantedTitle;

  /// No description provided for @introWantedBody.
  ///
  /// In en, this message translates to:
  /// **'Post a wanted request or browse nearby requests to find the right swap.'**
  String get introWantedBody;

  /// No description provided for @introChatTitle.
  ///
  /// In en, this message translates to:
  /// **'Chat and make a swap'**
  String get introChatTitle;

  /// No description provided for @introChatBody.
  ///
  /// In en, this message translates to:
  /// **'Talk through the details, agree on an exchange, and meet to swap safely.'**
  String get introChatBody;

  /// No description provided for @introSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get introSkip;

  /// No description provided for @introNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get introNext;

  /// No description provided for @introStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get introStart;

  /// No description provided for @plansAndPayments.
  ///
  /// In en, this message translates to:
  /// **'Plans & payments'**
  String get plansAndPayments;

  /// No description provided for @getMoreFromBarter.
  ///
  /// In en, this message translates to:
  /// **'Get more from Barter'**
  String get getMoreFromBarter;

  /// No description provided for @managePlan.
  ///
  /// In en, this message translates to:
  /// **'Manage plan'**
  String get managePlan;

  /// No description provided for @paymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Payment history'**
  String get paymentHistory;

  /// No description provided for @noPaymentsYet.
  ///
  /// In en, this message translates to:
  /// **'No payments yet'**
  String get noPaymentsYet;

  /// No description provided for @paymentHistoryEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your completed and pending plan purchases will appear here.'**
  String get paymentHistoryEmptyMessage;

  /// No description provided for @explorePlans.
  ///
  /// In en, this message translates to:
  /// **'Explore plans'**
  String get explorePlans;

  /// No description provided for @currentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get currentPlan;

  /// No description provided for @dateUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Date unavailable'**
  String get dateUnavailable;

  /// No description provided for @deletePostConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this post?'**
  String get deletePostConfirm;

  /// No description provided for @deletePostBody.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" will be permanently removed.'**
  String deletePostBody(String title);

  /// No description provided for @postDeleted.
  ///
  /// In en, this message translates to:
  /// **'Post deleted'**
  String get postDeleted;

  /// No description provided for @myPosts.
  ///
  /// In en, this message translates to:
  /// **'My posts'**
  String get myPosts;

  /// No description provided for @allPosts.
  ///
  /// In en, this message translates to:
  /// **'All posts'**
  String get allPosts;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @viewMatches.
  ///
  /// In en, this message translates to:
  /// **'View matches'**
  String get viewMatches;

  /// No description provided for @matched.
  ///
  /// In en, this message translates to:
  /// **'Matched'**
  String get matched;

  /// No description provided for @matchesFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 match found} other{{count} matches found}}'**
  String matchesFound(int count);

  /// No description provided for @editDeleteAvailableHint.
  ///
  /// In en, this message translates to:
  /// **'Editing and deleting are available only for available posts.'**
  String get editDeleteAvailableHint;

  /// No description provided for @noPostsYet.
  ///
  /// In en, this message translates to:
  /// **'No posts yet'**
  String get noPostsYet;

  /// No description provided for @myPostsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your items and their match activity will appear here.'**
  String get myPostsEmptyMessage;

  /// No description provided for @postCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 post} other{{count} posts}}'**
  String postCount(int count);

  /// No description provided for @availableForMatching.
  ///
  /// In en, this message translates to:
  /// **'{count} available for matching'**
  String availableForMatching(int count);

  /// No description provided for @matchActivityLoadError.
  ///
  /// In en, this message translates to:
  /// **'Match activity could not be loaded: {error}'**
  String matchActivityLoadError(String error);

  /// No description provided for @matchActivityUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Match activity is unavailable. Try again above.'**
  String get matchActivityUnavailable;

  /// No description provided for @noMatchesForPosts.
  ///
  /// In en, this message translates to:
  /// **'No matches for your available posts yet.'**
  String get noMatchesForPosts;

  /// No description provided for @noPostsToShow.
  ///
  /// In en, this message translates to:
  /// **'No posts to show.'**
  String get noPostsToShow;

  /// No description provided for @untitledPost.
  ///
  /// In en, this message translates to:
  /// **'Untitled post'**
  String get untitledPost;

  /// No description provided for @searchChatsHint.
  ///
  /// In en, this message translates to:
  /// **'Search people, items, or messages'**
  String get searchChatsHint;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @allItems.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allItems;

  /// No description provided for @unread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get unread;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @closed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get closed;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @unlockAllMatches.
  ///
  /// In en, this message translates to:
  /// **'Unlock all matches'**
  String get unlockAllMatches;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @photoNumber.
  ///
  /// In en, this message translates to:
  /// **'Photo {number}'**
  String photoNumber(int number);

  /// No description provided for @offerTradeForProduct.
  ///
  /// In en, this message translates to:
  /// **'Trade your product for \"{title}\"'**
  String offerTradeForProduct(String title);

  /// No description provided for @chooseProductToOffer.
  ///
  /// In en, this message translates to:
  /// **'Choose which product to offer'**
  String get chooseProductToOffer;

  /// No description provided for @loadMyProductsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your products: {error}'**
  String loadMyProductsFailed(String error);

  /// No description provided for @messageOptional.
  ///
  /// In en, this message translates to:
  /// **'Message (optional)'**
  String get messageOptional;

  /// No description provided for @offerNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note for the other person...'**
  String get offerNoteHint;

  /// No description provided for @noProductsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No products available'**
  String get noProductsAvailable;

  /// No description provided for @needProductToOffer.
  ///
  /// In en, this message translates to:
  /// **'You need at least one available product to make an offer.'**
  String get needProductToOffer;

  /// No description provided for @cancelPayment.
  ///
  /// In en, this message translates to:
  /// **'Cancel payment'**
  String get cancelPayment;

  /// No description provided for @checkoutLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load checkout'**
  String get checkoutLoadFailed;

  /// No description provided for @checkInternetAndRetry.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get checkInternetAndRetry;

  /// No description provided for @imageLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load image'**
  String get imageLoadFailed;

  /// No description provided for @yourAccount.
  ///
  /// In en, this message translates to:
  /// **'YOUR ACCOUNT'**
  String get yourAccount;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'EXPLORE'**
  String get explore;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'SETTINGS'**
  String get settings;

  /// No description provided for @matchedItemsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See items matched to your posts'**
  String get matchedItemsSubtitle;

  /// No description provided for @upgradeToPostAnotherItem.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to post another item'**
  String get upgradeToPostAnotherItem;

  /// No description provided for @shareSwapItem.
  ///
  /// In en, this message translates to:
  /// **'Share something you want to swap'**
  String get shareSwapItem;

  /// No description provided for @managePostsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your listings and matches'**
  String get managePostsSubtitle;

  /// No description provided for @seeWantedRequests.
  ///
  /// In en, this message translates to:
  /// **'See what people are looking for'**
  String get seeWantedRequests;

  /// No description provided for @activeConversations.
  ///
  /// In en, this message translates to:
  /// **'Your active barter conversations'**
  String get activeConversations;

  /// No description provided for @viewPlanPaymentHistory.
  ///
  /// In en, this message translates to:
  /// **'View your plan and payment history'**
  String get viewPlanPaymentHistory;

  /// No description provided for @syncMatchesProfile.
  ///
  /// In en, this message translates to:
  /// **'Sync your matches and profile'**
  String get syncMatchesProfile;

  /// No description provided for @themeSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save theme setting: {error}'**
  String themeSaveFailed(String error);

  /// No description provided for @otpCheckEmail.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get otpCheckEmail;

  /// No description provided for @otpCodeSentTo.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to\n{email}'**
  String otpCodeSentTo(String email);

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get verificationCode;

  /// No description provided for @verifyContinue.
  ///
  /// In en, this message translates to:
  /// **'Verify & continue'**
  String get verifyContinue;

  /// No description provided for @devOtpHint.
  ///
  /// In en, this message translates to:
  /// **'Dev mode: no code is actually sent. Use any 6 digits.'**
  String get devOtpHint;

  /// No description provided for @invalidOtpCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code'**
  String get invalidOtpCode;

  /// No description provided for @loadingBarter.
  ///
  /// In en, this message translates to:
  /// **'Loading your barter'**
  String get loadingBarter;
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
      <String>['am', 'en', 'om', 'so', 'ti'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'am':
      return AppLocalizationsAm();
    case 'en':
      return AppLocalizationsEn();
    case 'om':
      return AppLocalizationsOm();
    case 'so':
      return AppLocalizationsSo();
    case 'ti':
      return AppLocalizationsTi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
