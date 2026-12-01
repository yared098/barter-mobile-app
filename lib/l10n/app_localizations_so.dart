// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Somali (`so`).
class AppLocalizationsSo extends AppLocalizations {
  AppLocalizationsSo([String locale = 'so']) : super(locale);

  @override
  String get appName => 'Barter Ethio';

  @override
  String get tagline => 'Sii aad haysato waxa aad rabto ku beddel.';

  @override
  String get welcome => 'Ku soo dhawow Barter';

  @override
  String get signInToContinue => 'Soo gal si aad u sii wadato dilaalinta.';

  @override
  String get continueWithGoogle => 'Ku sii wad Google';

  @override
  String get orSignInWithEmail => 'ama ku soo gal iimaylka';

  @override
  String get orContinueWith => 'ama ku sii wad';

  @override
  String get email => 'Iimayl';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get emailRequired => 'Iimaylka waa loo baahan yahay';

  @override
  String get emailInvalid => 'Geli iimayl sax ah';

  @override
  String get password => 'Erayga sirta ah';

  @override
  String get passwordHint => 'Geli eraygaaga sirta ah';

  @override
  String get passwordRequired => 'Erayga sirta ah waa loo baahan yahay';

  @override
  String get passwordMinLength => 'Ugu yaraan 6 xarfood';

  @override
  String get showPassword => 'Muuji erayga sirta ah';

  @override
  String get hidePassword => 'Qari erayga sirta ah';

  @override
  String get signIn => 'Soo gal';

  @override
  String get signOut => 'Ka bax';

  @override
  String get facebook => 'Facebook';

  @override
  String get apple => 'Apple';

  @override
  String get phone => 'Telefoon';

  @override
  String comingSoon(String provider) {
    return 'Soo gelida $provider dhowaan ayaa la heli doonaa';
  }

  @override
  String get testAccounts =>
      'Akoonnada tijaabada ah (erayga sirta ah: password123)';

  @override
  String get loginFailed => 'Soo gelidda way fashilantay';

  @override
  String get invalidCredentials => 'Xogta gelinta waa khaldan tahay';

  @override
  String get homeTitle => 'Iswaafajiyaashaaga';

  @override
  String get noMatchesYet => 'Weli iswaafajin ma jiro';

  @override
  String get noMatchesMessage =>
      'Soo geli badeecad kale oo leh qaybaha aad rabto ee dheeraad ah — iswaafajiyaasha halkan ayay si otomaatig ah uga soo muuqanayaan.';

  @override
  String get findingMatches => 'Iswaafajiyaasha waa la raadinayaa...';

  @override
  String get refresh => 'Cusboonaysii';

  @override
  String get upgradeForMore => 'kor u qaad si aad wax badan u hesho';

  @override
  String matchesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count iswaafajin',
      one: '1 iswaafajin',
      zero: 'Iswaafajin ma jiro',
    );
    return '$_temp0';
  }

  @override
  String get chats => 'Wadahadal';

  @override
  String get noChatsYet => 'Weli wadahadallo ma jiraan';

  @override
  String get noChatsMessage =>
      'U dir dalab iswaafajin si aad wadahadal u bilowdo. Dhammaan wada xaajoodyadaada Barter ee firfircoon halkan ayay ka muuqdaan.';

  @override
  String get noMessagesYet => 'Weli fariin ma jirto';

  @override
  String get sayHi => '\"Hi\" dheh, adigoo heshiinaya faahfaahinta.';

  @override
  String get writeMessage => 'Qor fariin...';

  @override
  String get send => 'Dir';

  @override
  String get postProduct => 'Soo geli badeeco';

  @override
  String get postYourFirstProduct => 'Soo geli badeecadaada ugu horraysa';

  @override
  String get postProductTitle => 'Soo geli badeeco';

  @override
  String get title => 'Cinwaan';

  @override
  String get titleHint => 'iPhone 15 Pro';

  @override
  String get titleMinLength => 'Ugu yaraan 3 xarfood';

  @override
  String get description => 'Sharaxaad';

  @override
  String get descriptionHint => 'Xaaladda, da’dii, waxyaabaha dheeraadka ah...';

  @override
  String get descriptionMinLength => 'Ugu yaraan 10 xarfood';

  @override
  String get condition => 'Xaalad';

  @override
  String get conditionNew => 'Cusub';

  @override
  String get conditionLikeNew => 'Sidii cusub';

  @override
  String get conditionGood => 'Fiican';

  @override
  String get conditionFair => 'Dhexdhexaad';

  @override
  String get estimatedValue => 'Qiimaha la qiyaasay (ETB)';

  @override
  String get estimatedValueHint => '12000';

  @override
  String get invalidNumber => 'Geli tiro';

  @override
  String get categoryPrompt => 'Badeecadaadu waa noocee?';

  @override
  String get wantedPrompt => 'Maxaad ku bedelaysaa?';

  @override
  String get selectCategory => 'Dooro qaybta';

  @override
  String get selectCategoryError => 'Dooro qaybta badeecadaada';

  @override
  String get selectWantedError => 'Dooro ugu yaraan hal qayb oo aad rabto';

  @override
  String get addPhoto => 'Ku dar sawir';

  @override
  String get offer => 'Dalab';

  @override
  String get sendOffer => 'Dir dalab';

  @override
  String get acceptOffer => 'Aqbal';

  @override
  String get declineOffer => 'Diid';

  @override
  String get cancelOffer => 'Jooji dalabka';

  @override
  String get completeSwap => 'U calaamadee sidii la dhammeeyey';

  @override
  String get offerAccepted => 'Dalabka waa la aqbalay';

  @override
  String get offerDeclined => 'Dalabka waa la diiday';

  @override
  String get offerCancelled => 'Dalabka waa la joojiyey';

  @override
  String get swapCompleted => 'Sarrifka waa la dhammeeyey';

  @override
  String get offerSent =>
      'Dalabka waa la diray! Lahaanshaha waa la ogeysiin doonaa.';

  @override
  String get youGive => 'Waxaad bixisaa';

  @override
  String get youGet => 'Waxaad helaysaa';

  @override
  String get barterDeal => 'Heshiis dilaalid';

  @override
  String aboutProduct(String title) {
    return 'Ku saabsan: $title';
  }

  @override
  String fromPerson(String name) {
    return 'Ka yimid $name';
  }

  @override
  String get pending => 'La sugayo';

  @override
  String get accepted => 'La aqbalay';

  @override
  String get completed => 'La dhammeeyey';

  @override
  String get declined => 'La diiday';

  @override
  String get cancelled => 'La joojiyey';

  @override
  String get available => 'La heli karo';

  @override
  String get swapped => 'La beddelay';

  @override
  String get errorGeneric => 'Waxbaa khaldamay';

  @override
  String get tryAgain => 'Isku day mar kale';

  @override
  String get cancel => 'Jooji';

  @override
  String get confirm => 'Xaqiiji';

  @override
  String get gotIt => 'Waan fahmay';

  @override
  String get back => 'Dib';

  @override
  String get done => 'La dhammeeyey';

  @override
  String get language => 'Luuqadda';

  @override
  String get english => 'English';

  @override
  String get amharic => 'አማርኛ';

  @override
  String get declineOfferConfirmTitle => 'Ma diidaysaa dalabka?';

  @override
  String get declineOfferConfirmMessage =>
      'Dalabka waa la xidhayaa labada badeecadoodna waa la furayaa.';

  @override
  String get acceptOfferConfirmTitle => 'Ma aqbalaysaa dalabka?';

  @override
  String get acceptOfferConfirmMessage =>
      'Lahaanshaha labada badeecadood isla markiiba waa la wareejinayaa. La kulma qofka kale si aad si jireed ugu kala beddeshaan alaabta.';

  @override
  String get cancelOfferConfirmTitle => 'Ma joojisaa dalabka?';

  @override
  String get cancelOfferConfirmMessage =>
      'Dalabka waa laga noqonayaa. Labada badeecadoodna waa la furaa.';

  @override
  String get completeSwapConfirmTitle =>
      'Ma u calaamadaynaa sarrifka inuu dhammaaday?';

  @override
  String get completeSwapConfirmMessage =>
      'Tani samee kaliya ka dib marka aad si jireed isugu beddeshaan alaabta.';

  @override
  String get chatClosedCompleted =>
      'Sarrifka waa la dhammeeyey — wada hadalka waa la xidhay.';

  @override
  String chatClosedOther(String status) {
    return 'Dalabkan waa $status. Wada hadalka waa la xidhay.';
  }

  @override
  String get someone => 'Qof';

  @override
  String get product => 'Badeeco';

  @override
  String get loadingConversations => 'Wadahadalada waa la soo rarayaa...';

  @override
  String get sender => 'Diraha';

  @override
  String get receiver => 'Qaataha';

  @override
  String get newOffer => 'Dalab cusub';

  @override
  String get attachment => '📎 Fariin';

  @override
  String get timeNow => 'hadda';

  @override
  String timeMinutes(int count) {
    return '$count daq';
  }

  @override
  String timeHours(int count) {
    return '$count saac';
  }

  @override
  String timeDays(int count) {
    return '$count maalm';
  }

  @override
  String get productTitle => 'Badeeco';

  @override
  String matchPercentBadge(int score) {
    return '$score% iswaafajin';
  }

  @override
  String get untitled => 'Cinwaan la’aan';

  @override
  String get categoryLabel => 'Qaybta';

  @override
  String get noDescription => 'Sharaxaad ma jirto';

  @override
  String get ownerWantsInExchange => 'Lahaanshaha waxa uu ku beddelaa';

  @override
  String lookingFor(String kw) {
    return 'Raadinta: $kw';
  }

  @override
  String get listedBy => 'Waxaa soo geliyey';

  @override
  String productUnavailable(String status) {
    return 'Badeecadan waa $status — mar dambe dalab ma diri kartid.';
  }

  @override
  String get categoryFallback => 'Qaybta';

  @override
  String get postARequest => 'Soo geli codsi';

  @override
  String get whatDoYouNeed => 'Maxaad u baahan tahay?';

  @override
  String get requestTitleHint => 'tusaale iPhone 12, kayd 40GB, RAM 6GB';

  @override
  String get details => 'Faahfaahin';

  @override
  String get requestDescriptionHint => 'Xaalad, midab, shuruudo dheeraad ah…';

  @override
  String get category => 'Qaybta';

  @override
  String get couldNotLoadCategories => 'Qaybaha lama soo dejin karin';

  @override
  String get howWillYouPay => 'Sidee ayaad ku bixinaysaa?';

  @override
  String get cash => 'Lacag';

  @override
  String get barter => 'Sarrif';

  @override
  String get either => 'Midkood';

  @override
  String get budgetEthOptional => 'Miisaaniyad (ETB, ikhtiyaari)';

  @override
  String get min => 'Ugu yar';

  @override
  String get max => 'Ugu badnaan';

  @override
  String get specificationsOptional => 'Tilmaamo (ikhtiyaari)';

  @override
  String get add => 'Ku dar';

  @override
  String get specKeyHint => 'Furaha (tusaale kayd)';

  @override
  String get specValueHint => 'Qiimaha (tusaale 40GB)';

  @override
  String get pickupLocationOptional => 'Goobta laga soo qaado (ikhtiyaari)';

  @override
  String get gettingYourLocation => 'Goobtaada waa la helayaa…';

  @override
  String get updateMyLocation => 'Cusboonaysii goobtaada';

  @override
  String get useMyCurrentLocation => 'Isticmaal goobtaada hadda';

  @override
  String gpsCaptured(String lat, String lng) {
    return 'GPS waa la qabtay · $lat, $lng';
  }

  @override
  String get locationNameHint => 'tusaale Muqdisho, Hamar Weyne';

  @override
  String get locationEditHint =>
      'Taabo goobta si aad u tafatirto magaca — isku-duwayaasha GPS-da way ku sii jiraan.';

  @override
  String get locationAttachHint =>
      'Taabo badhanka kore si aad GPS u lifaaqdo, ama gacanta ku qor goobta.';

  @override
  String get postRequest => 'Soo geli codsi';

  @override
  String get titleTooShort => 'Cinwaanku waa inuu ahaadaa ugu yaraan 3 xarfood';

  @override
  String get addDescriptionPrompt => 'Fadlan ku dar sharaxaad gaaban';

  @override
  String get pickCategoryPrompt => 'Dooro qayb';

  @override
  String get budgetRangeInvalid =>
      'Miisaaniyadda ugu yar kama badnaan karto tan ugu badan';

  @override
  String get requestPostedSuccess =>
      'Codsiga waa la soo geliyey — iibiyeyaasha iswaafajiya waa la ogeysiiyey ✅';

  @override
  String get turnOnLocation =>
      'Fadlan daar adeegga goobta ee qalabkaaga, ka dibna isku day mar kale.';

  @override
  String get locationPermissionDenied => 'Ogolaanshaha goobta waa la diiday.';

  @override
  String get locationPermissionBlocked =>
      'Ogolaanshaha goobta waa la xannibay. Ka daa furaha dejinta app-ka.';

  @override
  String get locationCaptured => 'Goobta waa la qabtay 📍';

  @override
  String get locationServicesDisabled => 'Adeegyada goobta waa naafo.';

  @override
  String get locationTimeout =>
      'Waqtiga ku jira lama heli karin goobta. U dhaqaaq meel furan oo mar kale isku day.';

  @override
  String get locationDeniedByUser =>
      'Ogolaanshaha waa la diiday. Goobta lama qaban.';

  @override
  String locationError(String error) {
    return 'Cilad goob: $error';
  }

  @override
  String get wantedBoard => 'Looxa la doonayo';

  @override
  String get wantedBoardSubtitle => 'Eeg waxa dadka ay raadinayaan';

  @override
  String get browse => 'Baadh';

  @override
  String get myRequests => 'Codsiyadayda';

  @override
  String get myReplies => 'Jawaabahayga';

  @override
  String get loadingRequests => 'Codsiyada waa la soo rarayaa…';

  @override
  String get noRequestsYet => 'Weli codsi ma jiro';

  @override
  String get noRepliesYet => 'Weli jawaab ma jirto';

  @override
  String get nobodyAskingYet => 'Weli qof wax ma weyddiin';

  @override
  String get tapPostRequestHint =>
      'Taabo “Soo geli codsi” si aad u sheegto iibiyeyaasha waxa aad u baahan tahay.';

  @override
  String get browseBoardHint => 'Baadh looxa oo ka jawaab codsiyada furan.';

  @override
  String get boardQuietHint =>
      'Looxu waa deggan yahay. Noqo kii ugu horreeyey ee soo geliya.';

  @override
  String get request => 'Codsi';

  @override
  String get acceptThisReply => 'Ma aqbalaysaa jawaabtan?';

  @override
  String get acceptReplyBody =>
      'Qofka kale waa la ogeysiinayaa, wada hadalkuna wuu furmi doonaa si aad heshiiska u dhammaystiraan.';

  @override
  String get accept => 'Aqbal';

  @override
  String get replyAcceptedSuccess =>
      'Jawaabta waa la aqbalay — wada hadalka waa la furayaa 🎉';

  @override
  String get replyWithdrawn => 'Jawaabta waa laga noqday';

  @override
  String get respondToRequest => 'Ka jawaab codsigan';

  @override
  String get pickBestOffer => 'Dooro dalabka ugu fiican';

  @override
  String replyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jawaab',
      one: '1 jawaab',
      zero: 'Weli jawaab ma jirto',
    );
    return '$_temp0';
  }

  @override
  String get noRepliesPullToRefresh =>
      'Weli jawaab ma jirto. Iibiyeyaasha iswaafajiya waa la ogeysiiyey — hoos u jiid si aad u cusboonaysiiso.';

  @override
  String get yourReply => 'Jawaabtaada';

  @override
  String get replyAcceptedBanner =>
      'Jawaab waa la aqbalay — heshiisku wuu socdaa.';

  @override
  String get withdrawMyReply => 'Ka noqo jawaabtayda';

  @override
  String get replyToRequest => 'Ka jawaab codsiga';

  @override
  String get requesterWillBeNotified => 'Codsadaha waa la ogeysiin doonaa.';

  @override
  String get attachProductOptional => 'Lifaaq badeeco (ikhtiyaari)';

  @override
  String get noAvailableProductsMessage =>
      'Badeecooyin la heli karo ma jiraan — jawaabtu waxay noqonaysaa fariin keliya.';

  @override
  String get askPriceOptional => 'Qiimaha la waydiiyo (ETB, ikhtiyaari)';

  @override
  String get replyMessageHint => 'Qor fariintaada…';

  @override
  String get sendReply => 'Dir jawaab';

  @override
  String get loading => 'Soo raraya…';

  @override
  String offers(String title) {
    return 'Dalabyo: $title';
  }

  @override
  String get replySentSuccess => 'Jawaabta waa la diray ✅';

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
    return 'ilaa ETB $max';
  }

  @override
  String get statusOpen => 'FURAN';

  @override
  String get statusClosed => 'LA XIRAY';

  @override
  String get statusFulfilled => 'LA DHAMMEYEY';

  @override
  String get statusExpired => 'WAKHTIGEEDA DHAMMAADAY';

  @override
  String get statusCancelled => 'LA JOOJIYEY';

  @override
  String get replyPendingStatus => 'LA SUGAYO';

  @override
  String get replyAcceptedStatus => 'LA AQBALAY';

  @override
  String get replyRejectedStatus => 'LA DIIDAY';

  @override
  String get replyWithdrawnStatus => 'LA JOOJIYEY';

  @override
  String get premiumUpgradeTitle => 'Kor u qaad qorshahaaga';

  @override
  String get premiumPickSubtitle =>
      'Dooro qorshaha ku habboon baahidaada soo gelinta.';

  @override
  String get premiumSectionDaily => 'Dareen degdeg ah';

  @override
  String get premiumSectionCredits => 'Xirmooyinka soo gelinta';

  @override
  String get premiumSectionPro => 'Xubinimada PRO';

  @override
  String get premiumMaybeLater => 'Waxaa laga yaabaa goor dambe';

  @override
  String get premiumFallbackBanner =>
      'Qiimaha caadiga ah ayaa la muujiyaa — ku xir si aad u cusboonaysiiso.';

  @override
  String get planDailyPass => 'Kaarka Maalinta';

  @override
  String get planDailyPassDesc =>
      '10 qoraal maanta · saacda dhexe ayay dhacaysaa';

  @override
  String get planCredit100 => '100 Qoraal';

  @override
  String get planCredit100Desc =>
      'waligeed ma dhacdo · ugu badnaan 2 maalintii';

  @override
  String get planCredit500 => '500 Qoraal';

  @override
  String get planCredit500Desc =>
      'waligeed ma dhacdo · ugu badnaan 2 maalintii';

  @override
  String get planCredit1000 => '1000 Qoraal';

  @override
  String get planCredit1000Desc =>
      'waligeed ma dhacdo · ugu badnaan 2 maalintii';

  @override
  String get planMonthlyPro => 'PRO · 30 maalmood';

  @override
  String get planMonthlyProDesc => '60 qoraal · ugu badnaan 2 maalintii';

  @override
  String get planYearlyPro => 'PRO · 1 sano';

  @override
  String get planYearlyProDesc => '720 qoraal · ugu badnaan 2 maalintii';

  @override
  String get badgeSave20 => 'KEYDI 20%';

  @override
  String get badgeSave16 => 'KEYDI 16%';

  @override
  String get badgeBestValue => 'QIIMAHII UGU WANAGSANAA';

  @override
  String get premiumCompletePayment => 'Dhammayso lacag bixintaada';

  @override
  String get premiumUpdatesAutomatically =>
      'Shaashadani si otomaatig ah ayey u cusboonaysiinaysaa marka la bixiyo.';

  @override
  String get premiumScanWith => 'Ku sawir Telebirr, CBE, ama Chapa';

  @override
  String get premiumOpenCheckout => 'Fur bixinta Chapa';

  @override
  String get premiumCopyLink => 'Nuqul ka samee xiriirka lacag bixinta';

  @override
  String get premiumLinkCopied => 'Xiriirka lacag bixinta waa la nuqulay';

  @override
  String get premiumWaiting => 'Lacagta ayaa la sugayaa…';

  @override
  String get premiumStep1 => 'Telebirr ama Chapa ku fur telefoon kale';

  @override
  String get premiumStep2 => 'Sawir QR-ka sare, ama taabo “Fur bixinta”';

  @override
  String get premiumStep3 =>
      'Xaqiiji lacag bixinta — shaashadani way is cusboonaysiinaysaa';

  @override
  String get premiumPaidTitle => 'Lacag bixinta waa la xaqiijiyey!';

  @override
  String get premiumPaidSubtitle =>
      'Qorshahaaga hadda waa firfircoon akoonkaaga.';

  @override
  String get premiumFailedTitle => 'Lacag bixinta way fashilantay';

  @override
  String get premiumExpiredTitle => 'QR-ka waqtigiisa wuu dhacay';

  @override
  String get premiumWindowExpired => 'Mudada lacag bixinta waa dhammaatay.';

  @override
  String get premiumTryAgain => 'Isku day mar kale';

  @override
  String get premiumChooseAnotherPlan => 'Dooro qorshe kale';

  @override
  String get premiumClose => 'Xir';

  @override
  String get limitToMyArea => 'Ku xaddid jawaabaha aaggaaga';

  @override
  String get limitToMyAreaHint =>
      'Kaliya dadka ku dhex jira ~50 km goobtan ayay jawaab ka bixin karaan.';

  @override
  String get locationRequiredToReply =>
      'Codsigan waxaa lagu xaddiday goob gaar ah. Fadlan dhaqaaji helitaanka goobta si aad uga jawaabto.';

  @override
  String get locationWillBeShared =>
      'Goobtaada ku dhow ayaa lala wadaagi doonaa codsadaha si ay u xaqiijiyaan inaad agto tahay.';

  @override
  String get loadMore => 'Soo rar wax dheeraad ah';

  @override
  String get introDiscoverTitle => 'Hel waxyaabaha aad isweydaarsan karto';

  @override
  String get introDiscoverBody =>
      'Baadh badeecooyinka deegaanka oo hel wax kula iswaafaqaya oo aad hore u haysatay.';

  @override
  String get introWantedTitle => 'Sheeg waxa aad u baahan tahay';

  @override
  String get introWantedBody =>
      'Soo geli codsi aad wax u doonayso ama baadh codsiyada kuugu dhow si aad u hesho sarrif sax ah.';

  @override
  String get introChatTitle => 'Wada hadal una samee sarrif';

  @override
  String get introChatBody =>
      'Faahfaahinta ka wada hadla, ku heshii isweydaarsiga, una kulma si badbaado leh.';

  @override
  String get introSkip => 'Ka bood';

  @override
  String get introNext => 'Xiga';

  @override
  String get introStart => 'Bilow';

  @override
  String get plansAndPayments => 'Qorshooyinka iyo lacag-bixinta';

  @override
  String get getMoreFromBarter => 'Wax badan ka faa’iidayso Barter';

  @override
  String get managePlan => 'Maamul qorshaha';

  @override
  String get paymentHistory => 'Taariikhda lacag-bixinta';

  @override
  String get noPaymentsYet => 'Weli lacag-bixin ma jirto';

  @override
  String get paymentHistoryEmptyMessage =>
      'Taariikhdaada lacag-bixinta halkan ayay ka muuqan doontaa.';

  @override
  String get explorePlans => 'Sahami qorshayaasha';

  @override
  String get currentPlan => 'Qorshaha hadda jira';

  @override
  String get dateUnavailable => 'Taariikh lama heli karo';

  @override
  String get deletePostConfirm => 'Ma rabtaa inaad tirtirto qoraalkan?';

  @override
  String deletePostBody(String title) {
    return '\"$title\" si joogto ah ayaa loo tirtiri doonaa.';
  }

  @override
  String get postDeleted => 'Qoraalka waa la tirtiray';

  @override
  String get myPosts => 'Qoraalladayda';

  @override
  String get allPosts => 'Dhammaan qoraallada';

  @override
  String get edit => 'Tafatir';

  @override
  String get delete => 'Tirtir';

  @override
  String get viewMatches => 'Eeg iswaafajiyaasha';

  @override
  String get matched => 'Iswaafajiyey';

  @override
  String matchesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count iswaafajin ayaa la helay',
      one: '1 iswaafajin ayaa la helay',
    );
    return '$_temp0';
  }

  @override
  String get editDeleteAvailableHint =>
      'Tafatirka iyo tirtirka waxaa la heli karaa oo keliya qoraallada la heli karo.';

  @override
  String get noPostsYet => 'Weli qoraallo ma jiraan';

  @override
  String get myPostsEmptyMessage =>
      'Badeecooyinkaaga iyo dhaqdhaqaaqa iswaafajinta halkan ayay ka muuqan doonaan.';

  @override
  String postCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count qoraal',
      one: '1 qoraal',
    );
    return '$_temp0';
  }

  @override
  String availableForMatching(int count) {
    return '$count oo iswaafajin u diyaar ah';
  }

  @override
  String matchActivityLoadError(String error) {
    return 'Lama soo dejin karin dhaqdhaqaaqa iswaafajinta: $error';
  }

  @override
  String get matchActivityUnavailable =>
      'Dhaqdhaqaaqa iswaafajinta lama heli karo';

  @override
  String get noMatchesForPosts => 'Qoraalladaan iswaafajin looma helin';

  @override
  String get noPostsToShow => 'Ma jiraan qoraallo la tusi karo';

  @override
  String get untitledPost => 'Qoraal aan cinwaan lahayn';

  @override
  String get searchChatsHint => 'Raadi wadahadalada';

  @override
  String get clearSearch => 'Nadiifi raadinta';

  @override
  String get allItems => 'Dhammaan alaabta';

  @override
  String get unread => 'Aan la akhriyin';

  @override
  String get active => 'Firfircoon';

  @override
  String get closed => 'La xiray';

  @override
  String get menu => 'Menu';

  @override
  String get unlockAllMatches => 'Fur dhammaan iswaafajiyaasha';

  @override
  String get resendCode => 'Dib u dir lambarka';

  @override
  String photoNumber(int number) {
    return 'Sawirka $number';
  }

  @override
  String offerTradeForProduct(String title) {
    return 'U bixi $title si aad u beddesho';
  }

  @override
  String get chooseProductToOffer => 'Dooro badeeco aad dalab ku bixiso';

  @override
  String loadMyProductsFailed(String error) {
    return 'Lama soo dejin karin badeecooyinkayga: $error';
  }

  @override
  String get messageOptional => 'Fariin (ikhtiyaari)';

  @override
  String get offerNoteHint => 'Ku dar faahfaahin ama shuruud (ikhtiyaari)';

  @override
  String get noProductsAvailable => 'Badeecooyin la heli karo ma jiraan';

  @override
  String get needProductToOffer =>
      'Waxaad u baahan tahay badeeco si aad dalab u soo gudbiso';

  @override
  String get cancelPayment => 'Jooji lacag-bixinta';

  @override
  String get checkoutLoadFailed => 'Lama soo dejin karin bogga lacag-bixinta';

  @override
  String get checkInternetAndRetry => 'Hubi internetkaaga oo mar kale isku day';

  @override
  String get imageLoadFailed => 'Sawirka lama soo dejin karin';

  @override
  String get yourAccount => 'Akoonkaaga';

  @override
  String get explore => 'Sahami';

  @override
  String get settings => 'Dejinta';

  @override
  String get matchedItemsSubtitle => 'Waxyaabaha aad ku beddelanayso';

  @override
  String get upgradeToPostAnotherItem =>
      'Kor u qaad si aad u soo geliso badeeco kale';

  @override
  String get shareSwapItem => 'La wadaag badeecada sarrifka';

  @override
  String get managePostsSubtitle => 'Maamul qoraaladaada iyo iswaafajiyaasha';

  @override
  String get seeWantedRequests => 'Eeg codsiyada la doonayo';

  @override
  String get activeConversations => 'Wadahadallo firfircoon';

  @override
  String get viewPlanPaymentHistory =>
      'Eeg taariikhda qorshaha iyo lacag-bixinta';

  @override
  String get syncMatchesProfile => 'Iswaafaji profile-kaaga';

  @override
  String themeSaveFailed(String error) {
    return 'Lama kaydin karin mawduuca: $error';
  }

  @override
  String get otpCheckEmail => 'Hubi iimaylkaaga';

  @override
  String otpCodeSentTo(String email) {
    return 'Waxaan kood 6-god ah u dirnay\n$email';
  }

  @override
  String get verificationCode => 'Koodhka xaqiijinta';

  @override
  String get verifyContinue => 'Xaqiiji oo sii wad';

  @override
  String get devOtpHint =>
      'Habka horumarinta: koodh dhab ah lama dirinayo. Isticmaal 6 lambar oo kasta.';

  @override
  String get invalidOtpCode => 'Geli koodhka 6-da lambar ah';

  @override
  String get loadingBarter => 'Barter-kaaga waa la soo rarayaa';
}
