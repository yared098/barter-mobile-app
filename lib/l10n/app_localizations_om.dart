// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oromo (`om`).
class AppLocalizationsOm extends AppLocalizations {
  AppLocalizationsOm([String locale = 'om']) : super(locale);

  @override
  String get appName => 'Barter Ethio';

  @override
  String get tagline => 'Wanti qabdu waan barbaaddu waliin jijjiiri.';

  @override
  String get welcome => 'Baga Nagaan Barter dhuftan';

  @override
  String get signInToContinue => 'Wal jijjiirraa itti fufuuf seeni.';

  @override
  String get continueWithGoogle => 'Google waliin itti fufi';

  @override
  String get orSignInWithEmail => 'yookaan imeelii dhaan seeni';

  @override
  String get orContinueWith => 'yookaan itti fufi';

  @override
  String get email => 'Imeelii';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get emailRequired => 'Imeelii barbaachisa';

  @override
  String get emailInvalid => 'Imeelii sirrii galchi';

  @override
  String get password => 'Jecha iccitii';

  @override
  String get passwordHint => 'Jecha iccitii kee galchi';

  @override
  String get passwordRequired => 'Jecha iccitii barbaachisa';

  @override
  String get passwordMinLength => 'Yoo xiqqaate arfiilee 6';

  @override
  String get showPassword => 'Jecha iccitii mulʼisi';

  @override
  String get hidePassword => 'Jecha iccitii dhoksi';

  @override
  String get signIn => 'Seeni';

  @override
  String get signOut => 'Baʼi';

  @override
  String get facebook => 'Facebook';

  @override
  String get apple => 'Apple';

  @override
  String get phone => 'Bilbila';

  @override
  String comingSoon(String provider) {
    return 'Seensa $provider dhufuu irra jira';
  }

  @override
  String get testAccounts =>
      'Akkaawuntii qormaataa (jecha iccitii: password123)';

  @override
  String get loginFailed => 'Seensaan hin milkoofne';

  @override
  String get invalidCredentials => 'Ragaan seensaa sirrii miti';

  @override
  String get homeTitle => 'Walitti dhufeenya kee';

  @override
  String get noMatchesYet => 'Walitti dhufeenyi hin jiru ammatti';

  @override
  String get noMatchesMessage =>
      'Meeshaa biraa fi gareewwan barbaaddu dabaltee galchi — walitti dhufeenyi asuma ofumaan mulʼata.';

  @override
  String get findingMatches => 'Walitti dhufeenya barbaadaa…';

  @override
  String get refresh => 'Haaromsi';

  @override
  String get upgradeForMore => 'Baayʼina caaluuf fooyyessi';

  @override
  String matchesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Walitti dhufeenya $count',
      one: 'Walitti dhufeenya 1',
      zero: 'Walitti dhufeenyi hin jiru',
    );
    return '$_temp0';
  }

  @override
  String get chats => 'Haasaawwan';

  @override
  String get noChatsYet => 'Haasaan hin jiru ammatti';

  @override
  String get noChatsMessage =>
      'Walitti dhufeenya irraa dhiyeessa ergiin haasaa jalqabi. Mariin wal jijjiirraa kee hojiirra jiru hundi asitti mulʼata.';

  @override
  String get noMessagesYet => 'Ergaan hin jiru ammatti';

  @override
  String get sayHi => 'Nagaa jedhi; odeeffannoo walii mariʼadhaa.';

  @override
  String get writeMessage => 'Ergaa barreessi…';

  @override
  String get send => 'Ergi';

  @override
  String get postProduct => 'Meeshaa galchi';

  @override
  String get postYourFirstProduct => 'Meeshaa kee jalqabaa galchi';

  @override
  String get postProductTitle => 'Meeshaa galchi';

  @override
  String get title => 'Mataduree';

  @override
  String get titleHint => 'iPhone 15 Pro';

  @override
  String get titleMinLength => 'Yoo xiqqaate arfiilee 3';

  @override
  String get description => 'Ibsa';

  @override
  String get descriptionHint => 'Haala, umurii, dabalataa…';

  @override
  String get descriptionMinLength => 'Yoo xiqqaate arfiilee 10';

  @override
  String get condition => 'Haala';

  @override
  String get conditionNew => 'Haaraa';

  @override
  String get conditionLikeNew => 'Akka haaraa';

  @override
  String get conditionGood => 'Gaarii';

  @override
  String get conditionFair => 'Giddu galeessa';

  @override
  String get estimatedValue => 'Gatii tilmaamaa (ETB)';

  @override
  String get estimatedValueHint => '12000';

  @override
  String get invalidNumber => 'Lakkoofsa galchi';

  @override
  String get categoryPrompt => 'Meeshaan kee garee kamii?';

  @override
  String get wantedPrompt => 'Waan wal jijjiirraaf barbaaddu maali?';

  @override
  String get selectCategory => 'Garee filadhu';

  @override
  String get selectCategoryError =>
      'Meeshaan kee garee kam keessa akka jiru filadhu';

  @override
  String get selectWantedError => 'Yoo xiqqaate garee tokko barbaaddu filadhu';

  @override
  String get addPhoto => 'Suuraa dabali';

  @override
  String get offer => 'Dhiyeessa';

  @override
  String get sendOffer => 'Dhiyeessa ergi';

  @override
  String get acceptOffer => 'Fudhadhu';

  @override
  String get declineOffer => 'Didi';

  @override
  String get cancelOffer => 'Dhiyeessa haqi';

  @override
  String get completeSwap => 'Raawwatameetti mallatteessi';

  @override
  String get offerAccepted => 'Dhiyeessi fudhatame';

  @override
  String get offerDeclined => 'Dhiyeessi dide';

  @override
  String get offerCancelled => 'Dhiyeessi haqame';

  @override
  String get swapCompleted => 'Wal jijjiirraan raawwatame';

  @override
  String get offerSent =>
      'Dhiyeessi ergame! Abbaa meeshaichaa beeksisa argata.';

  @override
  String get youGive => 'Ati kennita';

  @override
  String get youGet => 'Ati argatta';

  @override
  String get barterDeal => 'Waliigaltee wal jijjiirraa';

  @override
  String aboutProduct(String title) {
    return 'Waaʼee: $title';
  }

  @override
  String fromPerson(String name) {
    return 'Kan $name';
  }

  @override
  String get pending => 'Eeggataa jira';

  @override
  String get accepted => 'Fudhatame';

  @override
  String get completed => 'Xumurame';

  @override
  String get declined => 'Dide';

  @override
  String get cancelled => 'Haqame';

  @override
  String get available => 'Argama';

  @override
  String get swapped => 'Jijjiirame';

  @override
  String get errorGeneric => 'Wanti tokko dogoggora taʼe';

  @override
  String get tryAgain => 'Ammas yaali';

  @override
  String get cancel => 'Haqi';

  @override
  String get confirm => 'Mirkaneessi';

  @override
  String get gotIt => 'Naaf gale';

  @override
  String get back => 'Duubatti';

  @override
  String get done => 'Xumurame';

  @override
  String get language => 'Afaan';

  @override
  String get english => 'English';

  @override
  String get amharic => 'አማርኛ';

  @override
  String get declineOfferConfirmTitle => 'Dhiyeessa diduu?';

  @override
  String get declineOfferConfirmMessage =>
      'Dhiyeessi ni cufa; meeshaan lamaanuu bifa bilisaa deebiʼu.';

  @override
  String get acceptOfferConfirmTitle => 'Dhiyeessa fudhachuu?';

  @override
  String get acceptOfferConfirmMessage =>
      'Abbummaan meeshaa lamaanii yerootti ni jijjiirama. Meeshaawwan qaamaan jijjiiruuf namicha biraa waliin wal argi.';

  @override
  String get cancelOfferConfirmTitle => 'Dhiyeessa haquu?';

  @override
  String get cancelOfferConfirmMessage =>
      'Dhiyeessi ni haqama; meeshaan lamaanuu bifa bilisaa deebiʼu.';

  @override
  String get completeSwapConfirmTitle =>
      'Wal jijjiirraa raawwatameetti mallatteessuu?';

  @override
  String get completeSwapConfirmMessage =>
      'Meeshaawwan erga qaamaan wal jijjiirratanii booda qofa kana taasisi.';

  @override
  String get chatClosedCompleted =>
      'Wal jijjiirraan xumurame — haasaan cufameera.';

  @override
  String chatClosedOther(String status) {
    return 'Dhiyeessi kun $status. Haasaan cufameera.';
  }

  @override
  String get someone => 'Namni tokko';

  @override
  String get product => 'Meeshaa';

  @override
  String get loadingConversations => 'Haasaawwan feʼamaa jiru…';

  @override
  String get sender => 'Ergaa ergee';

  @override
  String get receiver => 'Ergaa fudhate';

  @override
  String get newOffer => 'Dhiyeessa haaraa';

  @override
  String get attachment => '📎 Ergaa';

  @override
  String get timeNow => 'amma';

  @override
  String timeMinutes(int count) {
    return '$count daq';
  }

  @override
  String timeHours(int count) {
    return '$count saʼ';
  }

  @override
  String timeDays(int count) {
    return '${count}g';
  }

  @override
  String get productTitle => 'Meeshaa';

  @override
  String matchPercentBadge(int score) {
    return 'Walitti dhufeenya $score%';
  }

  @override
  String get untitled => 'Mataduree hin qabu';

  @override
  String get categoryLabel => 'Garee';

  @override
  String get noDescription => 'Ibsa hin qabu';

  @override
  String get ownerWantsInExchange =>
      'Abbaa meeshaichaa waan wal jijjiirraaf barbaadu';

  @override
  String lookingFor(String kw) {
    return 'Barbaadaa: $kw';
  }

  @override
  String get listedBy => 'Kan galmeesse';

  @override
  String productUnavailable(String status) {
    return 'Meeshaan kun $status — siʼachi dhiyeessa hin ergisiif.';
  }

  @override
  String get categoryFallback => 'Garee';

  @override
  String get postARequest => 'Gaaffii galchi';

  @override
  String get whatDoYouNeed => 'Waan barbaaddu maali?';

  @override
  String get requestTitleHint => 'fakkeenyaaf iPhone 12, kuusaa 40GB, RAM 6GB';

  @override
  String get details => 'Balʼinaan';

  @override
  String get requestDescriptionHint => 'Haala, halluu, fedhii dabalataa…';

  @override
  String get category => 'Garee';

  @override
  String get couldNotLoadCategories => 'Gareewwan feʼuun hin dandaʼamne';

  @override
  String get howWillYouPay => 'Akkaamiin kaffalta?';

  @override
  String get cash => 'Maallaqa';

  @override
  String get barter => 'Wal jijjiirraa';

  @override
  String get either => 'Lamaanuu';

  @override
  String get budgetEthOptional => 'Bajata (ETB, filannoo)';

  @override
  String get min => 'Xiqqaa';

  @override
  String get max => 'Guddaa';

  @override
  String get specificationsOptional => 'Ibsama (filannoo)';

  @override
  String get add => 'Dabali';

  @override
  String get specKeyHint => 'Maqaa (fakkeenyaaf kuusaa)';

  @override
  String get specValueHint => 'Gatii (fakkeenyaaf 40GB)';

  @override
  String get pickupLocationOptional => 'Bakka walargii (filannoo)';

  @override
  String get gettingYourLocation => 'Bakka kee argachaa jira…';

  @override
  String get updateMyLocation => 'Bakka koo haaromsi';

  @override
  String get useMyCurrentLocation => 'Bakka koo amma jiruu fayyadami';

  @override
  String gpsCaptured(String lat, String lng) {
    return 'GPS qabame · $lat, $lng';
  }

  @override
  String get locationNameHint => 'fakkeenyaaf Finfinnee, Bole';

  @override
  String get locationEditHint =>
      'Galtee gulaaluuf dirree kana cuqaasi — Koordineetii GPS waliin hafee jira.';

  @override
  String get locationAttachHint =>
      'GPS qabachuuf qabduu ol jiru cuqaasi yookaan bakka harkaatiin barreessi.';

  @override
  String get postRequest => 'Gaaffii galchi';

  @override
  String get titleTooShort =>
      'Matadureen yoo xiqqaate arfiilee 3 qabaachuu qaba';

  @override
  String get addDescriptionPrompt => 'Mee ibsa gabaabaa dabali';

  @override
  String get pickCategoryPrompt => 'Garee filadhu';

  @override
  String get budgetRangeInvalid => 'Bajata xiqqaan bajata guddaa hin caalu';

  @override
  String get requestPostedSuccess =>
      'Gaaffiin galmeeffame — gurgurtoonni wal-fakkaatan beeksifaman ✅';

  @override
  String get turnOnLocation =>
      'Mee meeshaa kee irratti tajaajila bakka banuu; itti aanu ammas yaali.';

  @override
  String get locationPermissionDenied => 'Hayyamni bakka hin kenname.';

  @override
  String get locationPermissionBlocked =>
      'Hayyamni bakka dhaabameera. Seetii appii keessatti banaa.';

  @override
  String get locationCaptured => 'Bakka qabame 📍';

  @override
  String get locationServicesDisabled => 'Tajaajilli bakka cufameera.';

  @override
  String get locationTimeout =>
      'Bakka yeroo kenname keessa argachuu hin dandaʼamne. Bakka banaatti deebiʼiitii yaali.';

  @override
  String get locationDeniedByUser => 'Hayyamni dhorkame; bakka hin qabanne.';

  @override
  String locationError(String error) {
    return 'Dogoggora bakka: $error';
  }

  @override
  String get wantedBoard => 'Gabatee barbaachaa';

  @override
  String get wantedBoardSubtitle => 'Namoonni maal akka barbaadan ilaali';

  @override
  String get browse => 'Daawwadhu';

  @override
  String get myRequests => 'Gaaffiiwwan koo';

  @override
  String get myReplies => 'Deebiiwwan koo';

  @override
  String get loadingRequests => 'Gaaffiiwwan feʼamaa jiru…';

  @override
  String get noRequestsYet => 'Gaaffiin hin jiru ammatti';

  @override
  String get noRepliesYet => 'Deebiin hin jiru ammatti';

  @override
  String get nobodyAskingYet => 'Ammaatti eenyu gaaffii hin galchine';

  @override
  String get tapPostRequestHint =>
      'Waan barbaaddu gurgurtootaaf ibsuuf “Gaaffii galchi” cuqaasi.';

  @override
  String get browseBoardHint =>
      'Gabatee daawwadhu; gaaffiiwwan banaaf deebii kenni.';

  @override
  String get boardQuietHint => 'Gabateen callisaa dha. Duraan galchi.';

  @override
  String get request => 'Gaaffii';

  @override
  String get acceptThisReply => 'Deebii kana fudhachuu?';

  @override
  String get acceptReplyBody =>
      'Namni biraan beeksisa argata; waliigaltee xumuruuf haasaan ni bana.';

  @override
  String get accept => 'Fudhadhu';

  @override
  String get replyAcceptedSuccess => 'Deebiin fudhatame — haasaan eegala 🎉';

  @override
  String get replyWithdrawn => 'Deebiin haqame';

  @override
  String get respondToRequest => 'Gaaffii kanaaf deebii kenni';

  @override
  String get pickBestOffer => 'Dhiyeessa caalu filadhu';

  @override
  String replyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deebii $count',
      one: 'Deebii 1',
      zero: 'Deebiin hin jiru ammatti',
    );
    return '$_temp0';
  }

  @override
  String get noRepliesPullToRefresh =>
      'Deebiin hin jiru ammatti. Gurgurtoonni wal-fakkaatan beeksifaman — haaromsuuf gadi buusi.';

  @override
  String get yourReply => 'Deebii kee';

  @override
  String get replyAcceptedBanner =>
      'Deebiin fudhatame — waliigalteen adeemsa irra jira.';

  @override
  String get withdrawMyReply => 'Deebii koo haqi';

  @override
  String get replyToRequest => 'Gaaffii kanaaf deebii kenni';

  @override
  String get requesterWillBeNotified => 'Gaafataan beeksisa argata.';

  @override
  String get attachProductOptional => 'Meeshaa walitti hidhii (filannoo)';

  @override
  String get noAvailableProductsMessage =>
      'Meeshaan hin jiru — deebiin ergaa qofa taʼa.';

  @override
  String get askPriceOptional => 'Gatii gaafadhu (ETB, filannoo)';

  @override
  String get replyMessageHint => 'Ergaa kee barreessi…';

  @override
  String get sendReply => 'Deebii ergi';

  @override
  String get loading => 'Feʼamaa jira…';

  @override
  String offers(String title) {
    return 'Dhiyeessa: $title';
  }

  @override
  String get replySentSuccess => 'Deebiin ergame ✅';

  @override
  String postedBy(String name) {
    return 'kan $name';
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
    return 'ETB $max hanga';
  }

  @override
  String get statusOpen => 'BANAME';

  @override
  String get statusClosed => 'CUFAME';

  @override
  String get statusFulfilled => 'RAAWATAME';

  @override
  String get statusExpired => 'YEROON DARBE';

  @override
  String get statusCancelled => 'HAQAME';

  @override
  String get replyPendingStatus => 'EGGADAA JIRA';

  @override
  String get replyAcceptedStatus => 'FUDHATAME';

  @override
  String get replyRejectedStatus => 'DIDE';

  @override
  String get replyWithdrawnStatus => 'HAQAME';

  @override
  String get premiumUpgradeTitle => 'Pilaanii kee fooyyessi';

  @override
  String get premiumPickSubtitle =>
      'Pilaanni fedhii maxxansuu kee waliin walqabatu filadhu.';

  @override
  String get premiumSectionDaily => 'Dabalata ariifataa';

  @override
  String get premiumSectionCredits => 'Paakeejii maxxansaa';

  @override
  String get premiumSectionPro => 'Miseensummaa PRO';

  @override
  String get premiumMaybeLater => 'Tarii booda';

  @override
  String get premiumFallbackBanner =>
      'Gatiin durii agarsiifame — haaromsuuf walitti hidhi.';

  @override
  String get planDailyPass => 'Paasii Guyyaa';

  @override
  String get planDailyPassDesc =>
      'Harʼa maxxansa 10 · halkanii walakkaatti xumurama';

  @override
  String get planCredit100 => 'Maxxansa 100';

  @override
  String get planCredit100Desc => 'Yeroon hin xumuramtu · guyyaatti 2 ol miti';

  @override
  String get planCredit500 => 'Maxxansa 500';

  @override
  String get planCredit500Desc => 'Yeroon hin xumuramtu · guyyaatti 2 ol miti';

  @override
  String get planCredit1000 => 'Maxxansa 1000';

  @override
  String get planCredit1000Desc => 'Yeroon hin xumuramtu · guyyaatti 2 ol miti';

  @override
  String get planMonthlyPro => 'PRO · Guyyaa 30';

  @override
  String get planMonthlyProDesc => 'Maxxansa 60 · guyyaatti 2 ol miti';

  @override
  String get planYearlyPro => 'PRO · Waggaa 1';

  @override
  String get planYearlyProDesc => 'Maxxansa 720 · guyyaatti 2 ol miti';

  @override
  String get badgeSave20 => '20% TINSII';

  @override
  String get badgeSave16 => '16% TINSII';

  @override
  String get badgeBestValue => 'GATIIN CAALU';

  @override
  String get premiumCompletePayment => 'Kaffaltii xumuri';

  @override
  String get premiumUpdatesAutomatically =>
      'Erga kaffalamee booda fuulli kun ofumaan haaromfa.';

  @override
  String get premiumScanWith => 'Telebirr, CBE, ykn Chapa wajjin scan godhi';

  @override
  String get premiumOpenCheckout => 'Kaffaltii Chapa bani';

  @override
  String get premiumCopyLink => 'Hidhaa kaffaltii waraabi';

  @override
  String get premiumLinkCopied => 'Hidhaan kaffaltii waraabame';

  @override
  String get premiumWaiting => 'Kaffaltii eegamaa jira…';

  @override
  String get premiumStep1 => 'Bilbila bira irratti Telebirr ykn Chapa bani';

  @override
  String get premiumStep2 =>
      'QR ol jiru scan godhi yookaan “Kaffaltii Chapa bani” cuqaasi';

  @override
  String get premiumStep3 =>
      'Kaffaltii mirkaneessi — fuulli kun ofumaan haaromfa';

  @override
  String get premiumPaidTitle => 'Kaffaltiin mirkanaaʼe!';

  @override
  String get premiumPaidSubtitle =>
      'Pilaanni kee amma akkaawuntii kee irratti hojiirra jira.';

  @override
  String get premiumFailedTitle => 'Kaffaltiin hin milkoofne';

  @override
  String get premiumExpiredTitle => 'Yeroon QR darbe';

  @override
  String get premiumWindowExpired => 'Yeroon kaffaltii darbeera.';

  @override
  String get premiumTryAgain => 'Ammas yaali';

  @override
  String get premiumChooseAnotherPlan => 'Pilaanii biraa filadhu';

  @override
  String get premiumClose => 'Cufi';

  @override
  String get limitToMyArea => 'Deebiiwwan naannoo koo qofaaf daangessi';

  @override
  String get limitToMyAreaHint =>
      'Namoonni bakka kana irraa kiilomeetira ~50 keessatti jiran qofa deebii kennuu dandaʼu.';

  @override
  String get locationRequiredToReply =>
      'Gaaffiin kun naannoo murtaaʼeef daangeffame. Deebii kennuuf hayyama bakka banaa.';

  @override
  String get locationWillBeShared =>
      'Bakka kee tilmaamaan gaafataaf raabsama akka dhiyeenya kee mirkaneessuuf.';

  @override
  String get loadMore => 'Dabalata feʼi';

  @override
  String get introDiscoverTitle => 'Wantoota wal jijjiiramanii argadhu';

  @override
  String get introDiscoverBody =>
      'Miʼoota naannoo kee jiran daawwadhu; waan duruu qabduf walitti dhufeenya argadhu.';

  @override
  String get introWantedTitle => 'Waan barbaaddu himi';

  @override
  String get introWantedBody =>
      'Gaaffii barbaachaa galchi yookaan gaaffiiwwan naannoo jiran daawwadhu; wal jijjiirraa sirrii argadhu.';

  @override
  String get introChatTitle => 'Haasaaʼii wal jijjiiri';

  @override
  String get introChatBody =>
      'Ibsa irratti mariʼadhu, walii galtii fi nagaan wal argiitii wal jijjiiri.';

  @override
  String get introSkip => 'Darbi';

  @override
  String get introNext => 'Itti aanu';

  @override
  String get introStart => 'Eegali';

  @override
  String get plansAndPayments => 'Pilaanoowwan fi kaffaltiiwwan';

  @override
  String get getMoreFromBarter => 'Barter irraa dabalata argadhu';

  @override
  String get managePlan => 'Pilaanii kee bulchi';

  @override
  String get paymentHistory => 'Seenaa kaffaltii';

  @override
  String get noPaymentsYet => 'Kaffaltiin hin jiru ammatti';

  @override
  String get paymentHistoryEmptyMessage =>
      'Kaffaltiiwwan pilaanii xumuramanii fi eegaman asitti mulʼatu.';

  @override
  String get explorePlans => 'Pilaanoowwan ilaali';

  @override
  String get currentPlan => 'Pilaanii amma jiru';

  @override
  String get dateUnavailable => 'Guyyaan hin argamu';

  @override
  String get deletePostConfirm => 'Maxxansa kana haquu?';

  @override
  String deletePostBody(String title) {
    return '“$title” haala dhaabbataatti ni haqama.';
  }

  @override
  String get postDeleted => 'Maxxansi haqame';

  @override
  String get myPosts => 'Maxxansawwan koo';

  @override
  String get allPosts => 'Maxxansawwan hundaa';

  @override
  String get edit => 'Gulaali';

  @override
  String get delete => 'Haqi';

  @override
  String get viewMatches => 'Walitti dhufeenya ilaali';

  @override
  String get matched => 'Walitti dhufe';

  @override
  String matchesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Walitti dhufeenya $count argaman',
      one: 'Walitti dhufeenya 1 argame',
      zero: 'Walitti dhufeenyi hin jiru',
    );
    return '$_temp0';
  }

  @override
  String get editDeleteAvailableHint =>
      'Gulaaluu fi haquu maxxansawwan jiru qofaaf ni dandaʼama.';

  @override
  String get noPostsYet => 'Maxxansi hin jiru ammatti';

  @override
  String get myPostsEmptyMessage =>
      'Miʼoonni kee fi sochii walitti dhufeenya isaanii asitti mulʼatu.';

  @override
  String postCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maxxansawwan $count',
      one: 'Maxxansa 1',
      zero: 'Maxxansawwan 0',
    );
    return '$_temp0';
  }

  @override
  String availableForMatching(int count) {
    return 'Walitti dhufeenyaaf $count argama';
  }

  @override
  String matchActivityLoadError(String error) {
    return 'Sochii walitti dhufeenyaa feʼuun hin dandaʼamne: $error';
  }

  @override
  String get matchActivityUnavailable =>
      'Sochii walitti dhufeenyaa hin argamu. Olitti irra deebiʼii yaali.';

  @override
  String get noMatchesForPosts =>
      'Ammaatti maxxansawwan kee jiranif walitti dhufeenyi hin jiru.';

  @override
  String get noPostsToShow => 'Agarsiisuuf maxxansi hin jiru.';

  @override
  String get untitledPost => 'Maxxansa mataduree hin qabne';

  @override
  String get searchChatsHint => 'Namoota, meeshaawwan, ykn ergaa barbaadi';

  @override
  String get clearSearch => 'Barbaacha qulqulleessi';

  @override
  String get allItems => 'Hunda';

  @override
  String get unread => 'Hin dubbifamne';

  @override
  String get active => 'Hojiirra jiru';

  @override
  String get closed => 'Cufame';

  @override
  String get menu => 'Meenuu';

  @override
  String get unlockAllMatches => 'Walitti dhufeenya hundaa bani';

  @override
  String get resendCode => 'Koodii irra deebiʼii ergi';

  @override
  String photoNumber(int number) {
    return 'Suuraa $number';
  }

  @override
  String offerTradeForProduct(String title) {
    return 'Meeshaa kee “$title” waliin jijjiiri';
  }

  @override
  String get chooseProductToOffer => 'Meeshaa dhiyeessuuf filadhu';

  @override
  String loadMyProductsFailed(String error) {
    return 'Meeshaawwan kee feʼuun hin dandaʼamne: $error';
  }

  @override
  String get messageOptional => 'Ergaa (filannoo)';

  @override
  String get offerNoteHint => 'Namicha biraaf yaada dabali…';

  @override
  String get noProductsAvailable => 'Meeshaan hin argamu';

  @override
  String get needProductToOffer =>
      'Dhiyeessa kennuuf yoo xiqqaate meeshaa tokkicha qabaachuu qabda.';

  @override
  String get cancelPayment => 'Kaffaltii haqi';

  @override
  String get checkoutLoadFailed => 'Fuula kaffaltii feʼuun hin dandaʼamne';

  @override
  String get checkInternetAndRetry =>
      'Qunnamtii interneetii kee mirkaneessii ammas yaali.';

  @override
  String get imageLoadFailed => 'Suuraa feʼuun hin milkoofne';

  @override
  String get yourAccount => 'AKKAAWUNTII KEETII';

  @override
  String get explore => 'DAAWADHU';

  @override
  String get settings => 'SAAGANTAAWAA';

  @override
  String get matchedItemsSubtitle =>
      'Meeshaawwan maxxansaawwan kee waliin walitti dhufan ilaali';

  @override
  String get upgradeToPostAnotherItem => 'Meeshaa biraa galchuuf fooyyessi';

  @override
  String get shareSwapItem => 'Waan wal jijjiirruuf barbaaddu qooddii';

  @override
  String get managePostsSubtitle => 'Galmee fi walitti dhufeenya kee bulchi';

  @override
  String get seeWantedRequests => 'Namoonni maal akka barbaadan ilaali';

  @override
  String get activeConversations =>
      'Haasaawwan wal jijjiirraa kee hojii irra jiran';

  @override
  String get viewPlanPaymentHistory =>
      'Pilaanii fi seenaa kaffaltii kee ilaali';

  @override
  String get syncMatchesProfile =>
      'Walitti dhufeenya fi piroofaalii kee haaromsi';

  @override
  String themeSaveFailed(String error) {
    return 'Qindaaʼina bifa olkaaʼuun hin dandaʼamne: $error';
  }

  @override
  String get otpCheckEmail => 'Imeelii kee ilaali';

  @override
  String otpCodeSentTo(String email) {
    return 'Koodii lakkoofsa 6 $email\nti ergame';
  }

  @override
  String get verificationCode => 'Koodii mirkaneessaa';

  @override
  String get verifyContinue => 'Mirkaneessi; itti fufi';

  @override
  String get devOtpHint =>
      'Haala misoomaa: koodiin dhugumaan hin ergamtu. Lakkoofsa 6 kamiyyuu fayyadami.';

  @override
  String get invalidOtpCode => 'Koodii lakkoofsa 6 galchi';

  @override
  String get loadingBarter => 'Wal jijjiirraa kee feʼamaa jira';
}
