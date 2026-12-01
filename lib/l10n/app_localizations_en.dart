// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Barter Ethio';

  @override
  String get tagline => 'Trade what you have for what you want.';

  @override
  String get welcome => 'Welcome to Barter';

  @override
  String get signInToContinue => 'Sign in to continue bartering.';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get orSignInWithEmail => 'or sign in with email';

  @override
  String get orContinueWith => 'or continue with';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get emailRequired => 'Email is required';

  @override
  String get emailInvalid => 'Enter a valid email';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordMinLength => 'Min 6 characters';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signOut => 'Log out';

  @override
  String get facebook => 'Facebook';

  @override
  String get apple => 'Apple';

  @override
  String get phone => 'Phone';

  @override
  String comingSoon(String provider) {
    return '$provider login is coming soon';
  }

  @override
  String get testAccounts => 'Test accounts (password: password123)';

  @override
  String get loginFailed => 'Login failed';

  @override
  String get invalidCredentials => 'Invalid credentials';

  @override
  String get homeTitle => 'Your matches';

  @override
  String get noMatchesYet => 'No matches yet';

  @override
  String get noMatchesMessage =>
      'Post another product with more categories you want — matches appear here automatically.';

  @override
  String get findingMatches => 'Finding matches...';

  @override
  String get refresh => 'Refresh';

  @override
  String get upgradeForMore => 'upgrade for more';

  @override
  String matchesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches',
      one: '1 match',
      zero: 'No matches',
    );
    return '$_temp0';
  }

  @override
  String get chats => 'Chats';

  @override
  String get noChatsYet => 'No conversations yet';

  @override
  String get noChatsMessage =>
      'Send an offer from a match to start a conversation. All your active barter negotiations appear here.';

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get sayHi => 'Say hi and arrange the details.';

  @override
  String get writeMessage => 'Write a message...';

  @override
  String get send => 'Send';

  @override
  String get postProduct => 'Post product';

  @override
  String get postYourFirstProduct => 'Post your first product';

  @override
  String get postProductTitle => 'Post a product';

  @override
  String get title => 'Title';

  @override
  String get titleHint => 'iPhone 15 Pro';

  @override
  String get titleMinLength => 'Min 3 characters';

  @override
  String get description => 'Description';

  @override
  String get descriptionHint => 'Condition, age, extras...';

  @override
  String get descriptionMinLength => 'Min 10 characters';

  @override
  String get condition => 'Condition';

  @override
  String get conditionNew => 'New';

  @override
  String get conditionLikeNew => 'Like new';

  @override
  String get conditionGood => 'Good';

  @override
  String get conditionFair => 'Fair';

  @override
  String get estimatedValue => 'Estimated value (ETB)';

  @override
  String get estimatedValueHint => '12000';

  @override
  String get invalidNumber => 'Enter a number';

  @override
  String get categoryPrompt => 'What category is your item?';

  @override
  String get wantedPrompt => 'What do you want in exchange?';

  @override
  String get selectCategory => 'Select category';

  @override
  String get selectCategoryError => 'Select what category your item is';

  @override
  String get selectWantedError => 'Pick at least one category you want';

  @override
  String get addPhoto => 'Add a photo';

  @override
  String get offer => 'Offer';

  @override
  String get sendOffer => 'Send offer';

  @override
  String get acceptOffer => 'Accept';

  @override
  String get declineOffer => 'Decline';

  @override
  String get cancelOffer => 'Cancel offer';

  @override
  String get completeSwap => 'Mark as completed';

  @override
  String get offerAccepted => 'Offer accepted';

  @override
  String get offerDeclined => 'Offer declined';

  @override
  String get offerCancelled => 'Offer cancelled';

  @override
  String get swapCompleted => 'Swap completed';

  @override
  String get offerSent => 'Offer sent! The owner will be notified.';

  @override
  String get youGive => 'You give';

  @override
  String get youGet => 'You get';

  @override
  String get barterDeal => 'Barter deal';

  @override
  String aboutProduct(String title) {
    return 'About: $title';
  }

  @override
  String fromPerson(String name) {
    return 'From $name';
  }

  @override
  String get pending => 'Pending';

  @override
  String get accepted => 'Accepted';

  @override
  String get completed => 'Completed';

  @override
  String get declined => 'Declined';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get available => 'Available';

  @override
  String get swapped => 'Swapped';

  @override
  String get errorGeneric => 'Something went wrong';

  @override
  String get tryAgain => 'Try again';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get gotIt => 'Got it';

  @override
  String get back => 'Back';

  @override
  String get done => 'Done';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get amharic => 'አማርኛ';

  @override
  String get declineOfferConfirmTitle => 'Decline offer?';

  @override
  String get declineOfferConfirmMessage =>
      'The offer will be closed and both products unlocked.';

  @override
  String get acceptOfferConfirmTitle => 'Accept offer?';

  @override
  String get acceptOfferConfirmMessage =>
      'Ownership of both products will transfer immediately. Meet the other person to physically exchange items.';

  @override
  String get cancelOfferConfirmTitle => 'Cancel offer?';

  @override
  String get cancelOfferConfirmMessage =>
      'The offer will be withdrawn. Both products unlock.';

  @override
  String get completeSwapConfirmTitle => 'Mark swap complete?';

  @override
  String get completeSwapConfirmMessage =>
      'Only do this after you have physically exchanged items.';

  @override
  String get chatClosedCompleted => 'Swap completed — chat is closed.';

  @override
  String chatClosedOther(String status) {
    return 'This offer is $status. Chat is closed.';
  }

  @override
  String get someone => 'Someone';

  @override
  String get product => 'Product';

  @override
  String get loadingConversations => 'Loading conversations...';

  @override
  String get sender => 'Sender';

  @override
  String get receiver => 'Receiver';

  @override
  String get newOffer => 'New offer';

  @override
  String get attachment => '📎 Message';

  @override
  String get timeNow => 'now';

  @override
  String timeMinutes(int count) {
    return '${count}m';
  }

  @override
  String timeHours(int count) {
    return '${count}h';
  }

  @override
  String timeDays(int count) {
    return '${count}d';
  }

  @override
  String get productTitle => 'Product';

  @override
  String matchPercentBadge(int score) {
    return '$score% match';
  }

  @override
  String get untitled => 'Untitled';

  @override
  String get categoryLabel => 'Category';

  @override
  String get noDescription => 'No description';

  @override
  String get ownerWantsInExchange => 'Owner wants in exchange';

  @override
  String lookingFor(String kw) {
    return 'Looking for: $kw';
  }

  @override
  String get listedBy => 'Listed by';

  @override
  String productUnavailable(String status) {
    return 'This product is $status — you can no longer send an offer.';
  }

  @override
  String get categoryFallback => 'Category';

  @override
  String get postARequest => 'Post a request';

  @override
  String get whatDoYouNeed => 'What do you need?';

  @override
  String get requestTitleHint => 'e.g. iPhone 12, 40GB storage, 6GB RAM';

  @override
  String get details => 'Details';

  @override
  String get requestDescriptionHint => 'Condition, color, extra requirements…';

  @override
  String get category => 'Category';

  @override
  String get couldNotLoadCategories => 'Could not load categories';

  @override
  String get howWillYouPay => 'How will you pay?';

  @override
  String get cash => 'Cash';

  @override
  String get barter => 'Barter';

  @override
  String get either => 'Either';

  @override
  String get budgetEthOptional => 'Budget (ETB, optional)';

  @override
  String get min => 'Min';

  @override
  String get max => 'Max';

  @override
  String get specificationsOptional => 'Specifications (optional)';

  @override
  String get add => 'Add';

  @override
  String get specKeyHint => 'Key (e.g. storage)';

  @override
  String get specValueHint => 'Value (e.g. 40GB)';

  @override
  String get pickupLocationOptional => 'Pickup location (optional)';

  @override
  String get gettingYourLocation => 'Getting your location…';

  @override
  String get updateMyLocation => 'Update my location';

  @override
  String get useMyCurrentLocation => 'Use my current location';

  @override
  String gpsCaptured(String lat, String lng) {
    return 'GPS captured · $lat, $lng';
  }

  @override
  String get locationNameHint => 'e.g. Addis Ababa, Bole';

  @override
  String get locationEditHint =>
      'Tap the field to edit the text label — GPS coordinates stay attached.';

  @override
  String get locationAttachHint =>
      'Tap the button above to attach GPS, or type a location manually.';

  @override
  String get postRequest => 'Post request';

  @override
  String get titleTooShort => 'Title must be at least 3 characters';

  @override
  String get addDescriptionPrompt => 'Please add a short description';

  @override
  String get pickCategoryPrompt => 'Pick a category';

  @override
  String get budgetRangeInvalid => 'Min budget cannot exceed max budget';

  @override
  String get requestPostedSuccess =>
      'Request posted — matching sellers notified ✅';

  @override
  String get turnOnLocation =>
      'Please turn on your device location, then try again.';

  @override
  String get locationPermissionDenied => 'Location permission denied.';

  @override
  String get locationPermissionBlocked =>
      'Location permission blocked. Enable it in app settings.';

  @override
  String get locationCaptured => 'Location captured 📍';

  @override
  String get locationServicesDisabled => 'Location services are disabled.';

  @override
  String get locationTimeout =>
      'Could not get location in time. Move to an open area and retry.';

  @override
  String get locationDeniedByUser =>
      'Permission denied. Location was not captured.';

  @override
  String locationError(String error) {
    return 'Location error: $error';
  }

  @override
  String get wantedBoard => 'Wanted board';

  @override
  String get wantedBoardSubtitle => 'See what people are looking for';

  @override
  String get browse => 'Browse';

  @override
  String get myRequests => 'My Requests';

  @override
  String get myReplies => 'My Replies';

  @override
  String get loadingRequests => 'Loading requests…';

  @override
  String get noRequestsYet => 'No requests yet';

  @override
  String get noRepliesYet => 'No replies yet';

  @override
  String get nobodyAskingYet => 'Nobody is asking yet';

  @override
  String get tapPostRequestHint =>
      'Tap “Post request” to tell sellers what you need.';

  @override
  String get browseBoardHint =>
      'Browse the board and respond to open requests.';

  @override
  String get boardQuietHint => 'The board is quiet. Be the first to post.';

  @override
  String get request => 'Request';

  @override
  String get acceptThisReply => 'Accept this reply?';

  @override
  String get acceptReplyBody =>
      'The other person will be notified and a chat will open so you can finalize the deal.';

  @override
  String get accept => 'Accept';

  @override
  String get replyAcceptedSuccess => 'Reply accepted — starting chat 🎉';

  @override
  String get replyWithdrawn => 'Reply withdrawn';

  @override
  String get respondToRequest => 'Respond to this request';

  @override
  String get pickBestOffer => 'Pick the best offer';

  @override
  String replyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replies',
      one: '1 reply',
      zero: 'No replies yet',
    );
    return '$_temp0';
  }

  @override
  String get noRepliesPullToRefresh =>
      'No replies yet. Matching sellers were notified — pull down to refresh.';

  @override
  String get yourReply => 'Your reply';

  @override
  String get replyAcceptedBanner =>
      'A reply was accepted — deal is in progress.';

  @override
  String get withdrawMyReply => 'Withdraw my reply';

  @override
  String get replyToRequest => 'Reply to request';

  @override
  String get requesterWillBeNotified => 'The requester will be notified.';

  @override
  String get attachProductOptional => 'Attach a product (optional)';

  @override
  String get noAvailableProductsMessage =>
      'No available products — reply will be message-only.';

  @override
  String get askPriceOptional => 'Ask price (ETB, optional)';

  @override
  String get replyMessageHint => 'Write your message…';

  @override
  String get sendReply => 'Send reply';

  @override
  String get loading => 'Loading…';

  @override
  String offers(String title) {
    return 'Offers: $title';
  }

  @override
  String get replySentSuccess => 'Reply sent ✅';

  @override
  String postedBy(String name) {
    return 'by $name';
  }

  @override
  String etbAmount(String amount) {
    return 'ETB $amount';
  }

  @override
  String etbRange(String min, String max) {
    return 'ETB $min – $max';
  }

  @override
  String etbMinPlus(String min) {
    return 'ETB $min+';
  }

  @override
  String etbUpTo(String max) {
    return 'up to ETB $max';
  }

  @override
  String get statusOpen => 'OPEN';

  @override
  String get statusClosed => 'CLOSED';

  @override
  String get statusFulfilled => 'FULFILLED';

  @override
  String get statusExpired => 'EXPIRED';

  @override
  String get statusCancelled => 'CANCELLED';

  @override
  String get replyPendingStatus => 'PENDING';

  @override
  String get replyAcceptedStatus => 'ACCEPTED';

  @override
  String get replyRejectedStatus => 'REJECTED';

  @override
  String get replyWithdrawnStatus => 'WITHDRAWN';

  @override
  String get premiumUpgradeTitle => 'Upgrade your plan';

  @override
  String get premiumPickSubtitle =>
      'Pick the plan that fits your posting needs.';

  @override
  String get premiumSectionDaily => 'Quick top-up';

  @override
  String get premiumSectionCredits => 'Post packs';

  @override
  String get premiumSectionPro => 'PRO membership';

  @override
  String get premiumMaybeLater => 'Maybe later';

  @override
  String get premiumFallbackBanner =>
      'Showing default prices — connect to refresh.';

  @override
  String get planDailyPass => 'Daily Pass';

  @override
  String get planDailyPassDesc => '10 posts today · expires at midnight';

  @override
  String get planCredit100 => '100 Posts';

  @override
  String get planCredit100Desc => 'never expires · max 2/day';

  @override
  String get planCredit500 => '500 Posts';

  @override
  String get planCredit500Desc => 'never expires · max 2/day';

  @override
  String get planCredit1000 => '1000 Posts';

  @override
  String get planCredit1000Desc => 'never expires · max 2/day';

  @override
  String get planMonthlyPro => 'PRO · 30 days';

  @override
  String get planMonthlyProDesc => '60 posts · max 2/day';

  @override
  String get planYearlyPro => 'PRO · 1 year';

  @override
  String get planYearlyProDesc => '720 posts · max 2/day';

  @override
  String get badgeSave20 => 'SAVE 20%';

  @override
  String get badgeSave16 => 'SAVE 16%';

  @override
  String get badgeBestValue => 'BEST VALUE';

  @override
  String get premiumCompletePayment => 'Complete your payment';

  @override
  String get premiumUpdatesAutomatically =>
      'This screen updates automatically once paid.';

  @override
  String get premiumScanWith => 'Scan with Telebirr, CBE, or Chapa';

  @override
  String get premiumOpenCheckout => 'Open Chapa checkout';

  @override
  String get premiumCopyLink => 'Copy payment link';

  @override
  String get premiumLinkCopied => 'Payment link copied';

  @override
  String get premiumWaiting => 'Waiting for payment…';

  @override
  String get premiumStep1 => 'Open Telebirr or Chapa on another phone';

  @override
  String get premiumStep2 => 'Scan the QR above, or tap Open checkout';

  @override
  String get premiumStep3 => 'Confirm payment — this screen updates itself';

  @override
  String get premiumPaidTitle => 'Payment confirmed!';

  @override
  String get premiumPaidSubtitle => 'Your plan is now active on your account.';

  @override
  String get premiumFailedTitle => 'Payment failed';

  @override
  String get premiumExpiredTitle => 'QR expired';

  @override
  String get premiumWindowExpired => 'The payment window has expired.';

  @override
  String get premiumTryAgain => 'Try again';

  @override
  String get premiumChooseAnotherPlan => 'Choose another plan';

  @override
  String get premiumClose => 'Close';

  @override
  String get limitToMyArea => 'Limit replies to my area';

  @override
  String get limitToMyAreaHint =>
      'Only people within ~50 km of this location will be able to reply.';

  @override
  String get locationRequiredToReply =>
      'This request is limited to a specific area. Please enable location access to reply.';

  @override
  String get locationWillBeShared =>
      'Your approximate location will be shared with the requester so they can verify you\'re nearby.';

  @override
  String get loadMore => 'Load more';

  @override
  String get introDiscoverTitle => 'Discover things to trade';

  @override
  String get introDiscoverBody =>
      'Browse local items and find a match for something you already own.';

  @override
  String get introWantedTitle => 'Say what you need';

  @override
  String get introWantedBody =>
      'Post a wanted request or browse nearby requests to find the right swap.';

  @override
  String get introChatTitle => 'Chat and make a swap';

  @override
  String get introChatBody =>
      'Talk through the details, agree on an exchange, and meet to swap safely.';

  @override
  String get introSkip => 'Skip';

  @override
  String get introNext => 'Next';

  @override
  String get introStart => 'Get started';

  @override
  String get plansAndPayments => 'Plans & payments';

  @override
  String get getMoreFromBarter => 'Get more from Barter';

  @override
  String get managePlan => 'Manage plan';

  @override
  String get paymentHistory => 'Payment history';

  @override
  String get noPaymentsYet => 'No payments yet';

  @override
  String get paymentHistoryEmptyMessage =>
      'Your completed and pending plan purchases will appear here.';

  @override
  String get explorePlans => 'Explore plans';

  @override
  String get currentPlan => 'Current plan';

  @override
  String get dateUnavailable => 'Date unavailable';

  @override
  String get deletePostConfirm => 'Delete this post?';

  @override
  String deletePostBody(String title) {
    return '\"$title\" will be permanently removed.';
  }

  @override
  String get postDeleted => 'Post deleted';

  @override
  String get myPosts => 'My posts';

  @override
  String get allPosts => 'All posts';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get viewMatches => 'View matches';

  @override
  String get matched => 'Matched';

  @override
  String matchesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches found',
      one: '1 match found',
    );
    return '$_temp0';
  }

  @override
  String get editDeleteAvailableHint =>
      'Editing and deleting are available only for available posts.';

  @override
  String get noPostsYet => 'No posts yet';

  @override
  String get myPostsEmptyMessage =>
      'Your items and their match activity will appear here.';

  @override
  String postCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posts',
      one: '1 post',
    );
    return '$_temp0';
  }

  @override
  String availableForMatching(int count) {
    return '$count available for matching';
  }

  @override
  String matchActivityLoadError(String error) {
    return 'Match activity could not be loaded: $error';
  }

  @override
  String get matchActivityUnavailable =>
      'Match activity is unavailable. Try again above.';

  @override
  String get noMatchesForPosts => 'No matches for your available posts yet.';

  @override
  String get noPostsToShow => 'No posts to show.';

  @override
  String get untitledPost => 'Untitled post';

  @override
  String get searchChatsHint => 'Search people, items, or messages';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get allItems => 'All';

  @override
  String get unread => 'Unread';

  @override
  String get active => 'Active';

  @override
  String get closed => 'Closed';

  @override
  String get menu => 'Menu';

  @override
  String get unlockAllMatches => 'Unlock all matches';

  @override
  String get resendCode => 'Resend code';

  @override
  String photoNumber(int number) {
    return 'Photo $number';
  }

  @override
  String offerTradeForProduct(String title) {
    return 'Trade your product for \"$title\"';
  }

  @override
  String get chooseProductToOffer => 'Choose which product to offer';

  @override
  String loadMyProductsFailed(String error) {
    return 'Could not load your products: $error';
  }

  @override
  String get messageOptional => 'Message (optional)';

  @override
  String get offerNoteHint => 'Add a note for the other person...';

  @override
  String get noProductsAvailable => 'No products available';

  @override
  String get needProductToOffer =>
      'You need at least one available product to make an offer.';

  @override
  String get cancelPayment => 'Cancel payment';

  @override
  String get checkoutLoadFailed => 'Could not load checkout';

  @override
  String get checkInternetAndRetry =>
      'Check your internet connection and try again.';

  @override
  String get imageLoadFailed => 'Failed to load image';

  @override
  String get yourAccount => 'YOUR ACCOUNT';

  @override
  String get explore => 'EXPLORE';

  @override
  String get settings => 'SETTINGS';

  @override
  String get matchedItemsSubtitle => 'See items matched to your posts';

  @override
  String get upgradeToPostAnotherItem => 'Upgrade to post another item';

  @override
  String get shareSwapItem => 'Share something you want to swap';

  @override
  String get managePostsSubtitle => 'Manage your listings and matches';

  @override
  String get seeWantedRequests => 'See what people are looking for';

  @override
  String get activeConversations => 'Your active barter conversations';

  @override
  String get viewPlanPaymentHistory => 'View your plan and payment history';

  @override
  String get syncMatchesProfile => 'Sync your matches and profile';

  @override
  String themeSaveFailed(String error) {
    return 'Could not save theme setting: $error';
  }

  @override
  String get otpCheckEmail => 'Check your email';

  @override
  String otpCodeSentTo(String email) {
    return 'We sent a 6-digit code to\n$email';
  }

  @override
  String get verificationCode => 'Verification code';

  @override
  String get verifyContinue => 'Verify & continue';

  @override
  String get devOtpHint =>
      'Dev mode: no code is actually sent. Use any 6 digits.';

  @override
  String get invalidOtpCode => 'Enter the 6-digit code';

  @override
  String get loadingBarter => 'Loading your barter';
}
