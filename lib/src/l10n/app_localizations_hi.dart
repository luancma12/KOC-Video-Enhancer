// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get openMovie => 'वीडियो खोलें';

  @override
  String get undoTooltip => 'पूर्ववत करें';

  @override
  String get redoTooltip => 'फिर से करें';

  @override
  String get openAnotherMovie => 'दूसरा वीडियो खोलें';

  @override
  String get openAnotherMovieTooltip =>
      'जब आप दूसरा वीडियो खोलकर सेट करते हैं, तब भी निर्यात चलता रहता है';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate फ़्रेम प्रति सेकंड';
  }

  @override
  String get addToExportQueue => 'निर्यात कतार में जोड़ें';

  @override
  String get exportEnhancedMovie => 'बेहतर वीडियो निर्यात करें';

  @override
  String get aboutTooltip => 'Open Video Enhancer के बारे में';

  @override
  String get language => 'भाषा';

  @override
  String get languageSystemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String exportFileName(String name) {
    return '$name बेहतर';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'MIT लाइसेंस के तहत मुफ़्त और ओपन सोर्स। साथ आने वाले टूल अपने-अपने लाइसेंस के तहत हैं, जो \"$viewLicenses\" में दिए गए हैं।';
  }

  @override
  String aboutMadeBy(String author) {
    return '$author द्वारा बनाया गया';
  }

  @override
  String get aboutWebsite => 'वेबसाइट';

  @override
  String get aboutSourceCode => 'सोर्स कोड';

  @override
  String get welcomeTitle => 'वीडियो यहाँ छोड़ें';

  @override
  String get welcomeDescription =>
      'फ़िल्म या VHS से ट्रांसफ़र किया गया वीडियो हो या फ़ोन की रिकॉर्डिंग, हर वीडियो को माध्यम का रूप खोए बिना साफ़ किया जाता है।';

  @override
  String get toolsTitle => 'ffmpeg ज़रूरी है';

  @override
  String get toolsBundledFailed =>
      'Open Video Enhancer के साथ आने वाला ffmpeg इस कंप्यूटर पर शुरू नहीं हो सका। आप इसकी जगह अपना ffmpeg इंस्टॉल कर सकते हैं।';

  @override
  String get toolsInstall =>
      'Open Video Enhancer अपना काम ffmpeg से करता है, जो एक मुफ़्त और ओपन सोर्स वीडियो टूल है। libvidstab वाला कोई बिल्ड इंस्टॉल करें, उदाहरण के लिए ffmpeg.org से, और वह फ़ोल्डर चुनें जिसमें वह है।';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer अपना काम ffmpeg से करता है, जो एक मुफ़्त और ओपन सोर्स वीडियो टूल है। Terminal में यह चलाकर Homebrew से पूरा संस्करण इंस्टॉल करें:';

  @override
  String get toolsPlainFormula =>
      'सामान्य ffmpeg फ़ॉर्मूला भी काम करता है, पर उसमें स्थिरीकरण सरल होता है।';

  @override
  String get toolsCheckAgain => 'फिर से जाँचें';

  @override
  String get toolsChooseFolder => 'ffmpeg वाला फ़ोल्डर चुनें';

  @override
  String get navEnhance => 'बेहतर करें';

  @override
  String get navQueue => 'कतार';

  @override
  String get sectionCleanup => 'सफ़ाई';

  @override
  String get sectionStabilize => 'स्थिरीकरण';

  @override
  String get sectionCharacter => 'मूल रूप';

  @override
  String get sectionDetail => 'बारीकी';

  @override
  String get sectionColor => 'रंग';

  @override
  String get sectionFrame => 'किनारे';

  @override
  String get sectionSound => 'आवाज़';

  @override
  String get sectionExportFormat => 'निर्यात फ़ॉर्मैट';

  @override
  String get sectionFilter => 'फ़िल्टर';

  @override
  String get noiseLabel => 'नॉइज़';

  @override
  String get noiseHelp => 'हर फ़्रेम में बदलने वाले नॉइज़ को हटाता है।';

  @override
  String get noiseMethodLabel => 'नॉइज़ विधि';

  @override
  String get noiseMethodHelp =>
      'तेज़ हर फ़्रेम को पिछले फ़्रेम की ओर स्मूद करता है। संतुलित केवल स्थिर रहने वाले पिक्सेल का औसत लेता है। सर्वश्रेष्ठ एक धीमा पास जोड़ता है जो हर फ़्रेम के भीतर मिलते-जुलते हिस्से खोजता है। मोशन कंपेंसेटेड फ़्रेम-दर-फ़्रेम गति का पीछा करता है, इसलिए यह धुंधलापन लाए बिना कहीं ज़्यादा ग्रेन हटाता है।';

  @override
  String get motionUnavailableNote =>
      'मोशन कंपेंसेटेड नॉइज़ हटाने के लिए ऐप के साथ आने वाला VapourSynth ज़रूरी है, जिसके लिए macOS पर macOS 15 या नया संस्करण चाहिए। इसकी जगह सर्वश्रेष्ठ का उपयोग किया जाता है।';

  @override
  String get colorNoiseLabel => 'रंगीन नॉइज़';

  @override
  String get colorNoiseHelp =>
      'चमक की बारीकियों को छुए बिना रंगीन धब्बों और फैलाव को स्मूद करता है।';

  @override
  String get compressionBlocksLabel => 'कंप्रेशन ब्लॉक';

  @override
  String get compressionBlocksHelp =>
      'कम बिटरेट वाले ट्रांसफ़र से बने ब्लॉक के किनारों को नरम करता है।';

  @override
  String get dustLabel => 'धूल और खरोंच';

  @override
  String get dustHelp =>
      'केवल एक फ़्रेम पर दिखने वाले धब्बों को ठीक करता है। तेज़ी से चलने वाली छोटी बारीकियाँ भी हट सकती हैं।';

  @override
  String get flickerLabel => 'झिलमिलाहट';

  @override
  String get flickerHelp =>
      'फ़्रेम-दर-फ़्रेम घटती-बढ़ती चमक को एकसमान करता है।';

  @override
  String get flickerDetail => 'चमक एकसमान करें';

  @override
  String get steadinessLabel => 'स्थिरता';

  @override
  String get steadinessHelp =>
      'कैमरे के हिलने को स्मूद करता है, जिससे नॉइज़ हटाने में भी मदद मिलती है।';

  @override
  String get movingEdgesLabel => 'हिलते किनारे';

  @override
  String get movingEdgesHelp =>
      'ज़ूम इन उन किनारों को छिपाता है जिनसे स्थिर की गई तस्वीर हट जाती है। भरें वहाँ तस्वीर को दोहराता है और काला छोड़ें उन्हें दिखाता है।';

  @override
  String get deshakeNote =>
      'सरल स्थिरीकरण उपयोग में है। ज़्यादा स्थिर टू-पास विधि के लिए libvidstab वाला ffmpeg उपयोग करें, जैसे Homebrew से ffmpeg-full।';

  @override
  String get keepTextureLabel => 'टेक्सचर रखें';

  @override
  String get keepTextureHelp =>
      'मूल ग्रेन और नॉइज़ का कुछ हिस्सा वापस मिलाता है ताकि तस्वीर मोम जैसी न लगे।';

  @override
  String get addGrainLabel => 'ग्रेन जोड़ें';

  @override
  String get addGrainHelp =>
      'तैयार तस्वीर पर फ़िल्म जैसा बारीक ग्रेन डालता है।';

  @override
  String get cadenceLabel => 'मूल कैडेंस';

  @override
  String get cadenceHelp =>
      'दोहराए गए फ़्रेम हटाता है ताकि गति उसी फ़्रेम दर पर चले जिस पर वीडियो रिकॉर्ड हुआ था।';

  @override
  String get cadenceNone => 'कोई दोहराया गया फ़्रेम नहीं मिला';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'हर $cycle फ़्रेम में से एक दोहराया गया है',
      one: 'हर $cycle फ़्रेम में से एक दोहराया गया है',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'किस गति पर फ़िल्माया';

  @override
  String get recordedAtHelp =>
      'वह फ़्रेम दर जिस पर फ़िल्म शूट हुई थी, 8 mm के लिए अक्सर 16 या 18। ज़्यादा फ़्रेम दर पर स्कैन की गई फ़िल्म बहुत तेज़ चलती है; यह तस्वीर और आवाज़ को उनकी रिकॉर्डिंग की गति पर लौटाता है।';

  @override
  String recordedAtRate(int rate) {
    return '$rate फ़्रेम प्रति सेकंड';
  }

  @override
  String get heightLabel => 'ऊँचाई';

  @override
  String get heightHelp =>
      'निर्यात किए गए वीडियो की ऊँचाई। चौड़ाई तस्वीर के आकार से तय होती है।';

  @override
  String get learnedUpscalingLabel => 'AI अपस्केलिंग';

  @override
  String get learnedUpscalingHelp =>
      'तस्वीर बड़ी करते समय एक न्यूरल नेटवर्क आँखें, बाल और किनारे जैसी बारीकियाँ फिर से बनाता है, और इसे इस मात्रा में सामान्य बड़ा करने के साथ मिलाया जाता है। यह धीमा है, वीडियो की अवधि का लगभग चार गुना या उससे ज़्यादा समय लेता है। लगभग 50 पर सबसे अच्छा।';

  @override
  String get upscalingNoGpuNote =>
      'AI अपस्केलिंग इस कंप्यूटर के ग्राफ़िक्स प्रोसेसर पर नहीं चल सकी, इसलिए सामान्य तरीके से बड़ा किया जाता है।';

  @override
  String get upscalingMissingNote =>
      'AI अपस्केलिंग के लिए ऐप के साथ आने वाला Real-ESRGAN ज़रूरी है, इसलिए सामान्य तरीके से बड़ा किया जाता है।';

  @override
  String get upscalingNoEnlargementNote =>
      'चुनी गई ऊँचाई तस्वीर को बड़ा नहीं करती, इसलिए AI अपस्केलिंग का कोई असर नहीं होता। ज़्यादा ऊँचाई चुनें।';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'पूरे वीडियो के लिए लगभग $duration लगेगा, $frames फ़्रेम, लगभग $rate फ़्रेम प्रति सेकंड।';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'चुने गए हिस्से के लिए लगभग $duration लगेगा, $frames फ़्रेम, लगभग $rate फ़्रेम प्रति सेकंड।';
  }

  @override
  String get clarityLabel => 'स्पष्टता';

  @override
  String get clarityHelp => 'आस-पास के हिस्सों के बीच कंट्रास्ट बढ़ाता है।';

  @override
  String get sharpenLabel => 'शार्पन';

  @override
  String get sharpenHelp => 'स्केल करने के बाद बारीक किनारों को शार्प करता है।';

  @override
  String get restoreColorsLabel => 'रंग बहाल करें';

  @override
  String get restoreColorsHelp =>
      'हर शॉट को मापकर उसकी रंगत हटाता है और टोन की रेंज बहाल करता है, फीकी या रंगी हुई फ़िल्म के लिए।';

  @override
  String get whiteBalanceLabel => 'व्हाइट बैलेंस';

  @override
  String get whiteBalanceHelp => 'हर दृश्य में रंगत को न्यूट्रल की ओर लाता है।';

  @override
  String get levelsLabel => 'लेवल';

  @override
  String get levelsHelp => 'फीके काले और सफ़ेद को फिर से फैलाता है।';

  @override
  String get warmthLabel => 'गर्माहट';

  @override
  String get brightnessLabel => 'चमक';

  @override
  String get contrastLabel => 'कंट्रास्ट';

  @override
  String get saturationLabel => 'सैचुरेशन';

  @override
  String get midtonesLabel => 'मिडटोन';

  @override
  String get midtonesHelp =>
      'चमक की रेंज के बीच वाले हिस्से को ऊपर या नीचे करता है।';

  @override
  String get blackBordersLabel => 'काली पट्टियाँ';

  @override
  String get blackBordersHelp => 'उस हिस्से तक क्रॉप करता है जिसमें तस्वीर है।';

  @override
  String get blackBordersNone => 'कोई पट्टी नहीं मिली';

  @override
  String blackBordersFound(int width, int height) {
    return 'तस्वीर $width x $height है';
  }

  @override
  String get rotateLabel => 'घुमाएँ';

  @override
  String get rotateHelp =>
      'उल्टी दिशा में फ़िल्माई या स्कैन की गई तस्वीर को घुमाता है। काली पट्टियाँ और कटाई घुमाई गई तस्वीर के हिसाब से होती हैं।';

  @override
  String get rotateNone => 'कोई नहीं';

  @override
  String get rotateClockwise => 'घड़ी की दिशा में 90°';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => 'घड़ी की उल्टी दिशा में 90°';

  @override
  String get mirrorLabel => 'दर्पण';

  @override
  String get mirrorHelp =>
      'तस्वीर को बाएँ से दाएँ पलटता है, उस फ़िल्म के लिए जो ग़लत तरफ़ से स्कैन हुई हो।';

  @override
  String get mirrorDetail => 'बायाँ और दायाँ पलटें';

  @override
  String get aspectLabel => 'आकार';

  @override
  String get aspectHelp =>
      'जिस आकार में पूरा फ़्रेम दिखाया जाता है। जब लोग बहुत पतले या बहुत चौड़े दिखें तब इसे बदलें, जैसे 4:3 चिह्नित वाइडस्क्रीन DV और DVD में।';

  @override
  String get asStored => 'जैसा सहेजा गया';

  @override
  String get trimTopLabel => 'ऊपर से काटें';

  @override
  String get trimBottomLabel => 'नीचे से काटें';

  @override
  String get trimBottomHelp =>
      'टेप के नीचे की झिलमिलाती लाइन या अगले फ़िल्म फ़्रेम का किनारा छिपाता है।';

  @override
  String get trimLeftLabel => 'बाएँ से काटें';

  @override
  String get trimRightLabel => 'दाएँ से काटें';

  @override
  String get deinterlaceLabel => 'डीइंटरलेस';

  @override
  String get deinterlaceHelp =>
      'इंटरलेस्ड वीडियो के दो फ़ील्ड को पूरे फ़्रेम में बदलता है, जिससे वीडियो की सहज गति बनी रहती है।';

  @override
  String get deinterlaceAutomaticOn => 'स्वचालित (चालू)';

  @override
  String get deinterlaceAutomaticOff => 'स्वचालित (बंद)';

  @override
  String get formatLabel => 'फ़ॉर्मैट';

  @override
  String get qualityLabel => 'गुणवत्ता';

  @override
  String get qualityHelp =>
      'ज़्यादा गुणवत्ता में ज़्यादा ग्रेन रहता है और फ़ाइलें बड़ी बनती हैं।';

  @override
  String get encodingLabel => 'एन्कोडिंग';

  @override
  String get filterLabel => 'फ़िल्टर';

  @override
  String get filterHelp =>
      'तैयार तस्वीर को एक खास रूप देता है। यह बाकी सभी सेटिंग के बाद लागू होता है और प्रीव्यू में दिखता है।';

  @override
  String get filterStrengthLabel => 'तीव्रता';

  @override
  String get filterStrengthHelp => 'फ़िल्टर कितनी तीव्रता से लागू हो।';

  @override
  String get lutNoFile => 'कोई फ़ाइल नहीं चुनी गई।';

  @override
  String get lutChooseFile => 'फ़ाइल चुनें';

  @override
  String get lutChangeFile => 'फ़ाइल बदलें';

  @override
  String get soundNone =>
      'इस वीडियो में आवाज़ नहीं है, इसलिए साफ़ करने को कुछ नहीं है।';

  @override
  String get channelsLabel => 'चैनल';

  @override
  String get channelsHelp =>
      'जब दूसरा चैनल चुप हो, भनभनाए या चटचटाए, तो एक चैनल दोनों तरफ़ इस्तेमाल करता है, या दोनों को मिलाकर एक करता है।';

  @override
  String get channelsAsRecorded => 'जैसा रिकॉर्ड हुआ';

  @override
  String get channelsLeft => 'सिर्फ़ बायाँ';

  @override
  String get channelsRight => 'सिर्फ़ दायाँ';

  @override
  String get channelsMix => 'दोनों मिलाएँ';

  @override
  String get rumbleLabel => 'गड़गड़ाहट';

  @override
  String get rumbleHelp =>
      'हवा, कैमरा पकड़ने और मोटरों की गहरी गड़गड़ाहट हटाता है।';

  @override
  String get rumbleDetail => 'गड़गड़ाहट हटाएँ';

  @override
  String get humLabel => 'बिजली की भनभनाहट';

  @override
  String get humHelp =>
      'बिजली ग्रिड की भनभनाहट और उसके ओवरटोन हटाता है। स्वचालित विरामों में 50 Hz या 60 Hz की भनभनाहट सुनता है।';

  @override
  String get hissLabel => 'सरसराहट';

  @override
  String get hissHelp =>
      'टेप की लगातार सरसराहट को कम करता है, जैसी वह सबसे शांत हिस्से में सुनाई देती है। ज़्यादा मात्रा से आवाज़ें पतली लग सकती हैं।';

  @override
  String get whistleLabel => 'लाइन की सीटी';

  @override
  String get whistleHelp =>
      'वीडियो कैमरा या टेलीविज़न की पिक्चर लाइनों से आवाज़ में आने वाली ऊँची सीटी हटाता है।';

  @override
  String get whistleDetail => 'सीटी हटाएँ';

  @override
  String whistleDetailFrequency(String frequency) {
    return '$frequency Hz की सीटी हटाएँ';
  }

  @override
  String get pausesLabel => 'विराम';

  @override
  String get pausesHelp => 'शब्दों और आवाज़ों के बीच बचे नॉइज़ को कम करता है।';

  @override
  String get pausesDetail => 'विराम शांत करें';

  @override
  String get loudnessLabel => 'लाउडनेस';

  @override
  String get loudnessHelp =>
      'मिलाएँ एक तय गेन से वीडियो को सामान्य वॉल्यूम पर लाता है और शांत व तेज़ हिस्सों का अंतर बनाए रखता है। एकसमान करें शांत हिस्सों को ऊपर और तेज़ हिस्सों को नीचे भी करता है।';

  @override
  String get soundMeasuring => 'आवाज़ का नॉइज़ और भनभनाहट मापा जा रहा है।';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'नॉइज़ फ़्लोर $floor dB, कोई भनभनाहट नहीं मिली।';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'नॉइज़ फ़्लोर $floor dB, $frequency Hz भनभनाहट मिली।';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'आवाज़ मापी नहीं जा सकी, इसलिए सरसराहट कम करने के लिए $floor dB का नॉइज़ फ़्लोर माना गया है।';
  }

  @override
  String get presets => 'प्रीसेट';

  @override
  String get enhancement => 'सुधार';

  @override
  String get choosePreset => 'प्रीसेट चुनें';

  @override
  String get presetSuggested => 'सुझाया गया';

  @override
  String presetSuggestedFor(String reason) {
    return 'इस वीडियो के लिए सुझाया गया। $reason';
  }

  @override
  String get adjustedByHand => 'हाथ से बदला गया';

  @override
  String get withFilter => 'फ़िल्टर के साथ';

  @override
  String get backToPreset => 'प्रीसेट पर लौटें';

  @override
  String get savePreset => 'प्रीसेट सहेजें';

  @override
  String get deletePreset => 'प्रीसेट हटाएँ';

  @override
  String deletePresetQuestion(String name) {
    return 'प्रीसेट \"$name\" हटाएँ?';
  }

  @override
  String get cancel => 'रद्द करें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get save => 'सहेजें';

  @override
  String get overwrite => 'बदलें';

  @override
  String get presetName => 'नाम';

  @override
  String get presetBuiltInError => 'बिल्ट-इन प्रीसेट बदले नहीं जा सकते।';

  @override
  String presetOverwrites(String name) {
    return 'आपके प्रीसेट \"$name\" को बदल देगा।';
  }

  @override
  String get mediumFilm => '8 mm फ़िल्म';

  @override
  String get mediumFilm16 => '16 mm फ़िल्म';

  @override
  String get mediumVideo8 => 'Video8 और Hi8';

  @override
  String get mediumDigitalCamera => 'पुराना डिजिटल कैमरा';

  @override
  String get mediumRecent => 'फ़ोन या नया कैमरा';

  @override
  String get strengthGentle => 'हल्का';

  @override
  String get strengthBalanced => 'संतुलित';

  @override
  String get strengthStrong => 'तेज़';

  @override
  String get denoiseFast => 'तेज़';

  @override
  String get denoiseBalanced => 'संतुलित';

  @override
  String get denoiseBest => 'सर्वश्रेष्ठ';

  @override
  String get denoiseMotion => 'मोशन कंपेंसेटेड';

  @override
  String get deinterlaceAutomatic => 'स्वचालित';

  @override
  String get deinterlaceAlways => 'हमेशा';

  @override
  String get deinterlaceNever => 'कभी नहीं';

  @override
  String get edgesZoom => 'ज़ूम इन';

  @override
  String get edgesFill => 'भरें';

  @override
  String get edgesBlack => 'काला छोड़ें';

  @override
  String get humOff => 'बंद';

  @override
  String get humAutomatic => 'स्वचालित';

  @override
  String get loudnessOff => 'बंद';

  @override
  String get loudnessMatch => 'मिलाएँ';

  @override
  String get loudnessEvenOut => 'एकसमान करें';

  @override
  String get heightOriginal => 'मूल';

  @override
  String codecHardware(String codec) {
    return '$codec (हार्डवेयर)';
  }

  @override
  String get speedFast => 'तेज़';

  @override
  String get speedBalanced => 'संतुलित';

  @override
  String get speedSmallest => 'सबसे छोटी फ़ाइल';

  @override
  String get lookGroupWarm => 'गर्म';

  @override
  String get lookGroupCool => 'ठंडा';

  @override
  String get lookGroupVintage => 'विंटेज';

  @override
  String get lookGroupFilm => 'फ़िल्म';

  @override
  String get lookGroupBlackAndWhite => 'ब्लैक एंड व्हाइट';

  @override
  String get lookGroupCinematic => 'सिनेमाई';

  @override
  String get lookGroupVivid => 'चटकीला';

  @override
  String get lookGroupCustom => 'कस्टम';

  @override
  String get lookNone => 'कोई नहीं';

  @override
  String get lookGoldenHour => 'Golden hour';

  @override
  String get lookSepia => 'सीपिया';

  @override
  String get lookSunset => 'सूर्यास्त';

  @override
  String get lookNordic => 'नॉर्डिक';

  @override
  String get lookMoonlight => 'चाँदनी';

  @override
  String get lookArctic => 'आर्कटिक';

  @override
  String get lookFaded => 'फीका';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'सत्तर का दशक';

  @override
  String get lookInstant => 'इंस्टेंट फ़ोटो';

  @override
  String get lookSlideFilm => 'स्लाइड फ़िल्म';

  @override
  String get lookNegativeFilm => 'नेगेटिव फ़िल्म';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'न्यूट्रल';

  @override
  String get lookHighContrast => 'हाई कंट्रास्ट';

  @override
  String get lookSilvery => 'रुपहला';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'दमदार';

  @override
  String get lookCustom => 'आपकी अपनी LUT फ़ाइल';

  @override
  String get progressAnalyzing => 'कैमरे की गति का विश्लेषण';

  @override
  String get progressMeasuringColors => 'रंग मापे जा रहे हैं';

  @override
  String get progressPreparing => 'फ़्रेम तैयार किए जा रहे हैं';

  @override
  String get progressEnhancing => 'बेहतर किया जा रहा है';

  @override
  String get progressPreview => 'प्रीव्यू रेंडर हो रहा है';

  @override
  String get progressUpscaling => 'अपस्केलिंग';

  @override
  String get measuringMovie => 'वीडियो मापा जा रहा है';

  @override
  String get renderingFirstPreview => 'पहला प्रीव्यू रेंडर हो रहा है';

  @override
  String get loadingClip => 'क्लिप लोड हो रही है';

  @override
  String get renderingPreviewClip => 'प्रीव्यू क्लिप रेंडर हो रही है';

  @override
  String get play => 'चलाएँ';

  @override
  String get pause => 'रोकें';

  @override
  String get resume => 'जारी रखें';

  @override
  String get close => 'बंद करें';

  @override
  String get original => 'मूल';

  @override
  String get enhanced => 'बेहतर';

  @override
  String playPreview(int seconds) {
    return '$seconds सेकंड का प्रीव्यू चलाएँ';
  }

  @override
  String get backToStillFrame => 'स्थिर फ़्रेम पर लौटें';

  @override
  String get exportingWholeMovie => 'पूरा वीडियो निर्यात हो रहा है';

  @override
  String exportingRange(String start, String end) {
    return '$start से $end तक निर्यात';
  }

  @override
  String get startHere => 'यहाँ से शुरू';

  @override
  String get endHere => 'यहाँ तक';

  @override
  String get exportWholeMovie => 'पूरा वीडियो निर्यात करें';

  @override
  String get exportQueue => 'निर्यात कतार';

  @override
  String get exportQueueHelp =>
      'निर्यात ऊपर से एक-एक करके चलते हैं। क्रम बदलने के लिए उन्हें खींचें।';

  @override
  String get clearFinished => 'पूरे हुए हटाएँ';

  @override
  String queueFromInto(String source, String folder) {
    return '$source से $folder में';
  }

  @override
  String get cancelAndRemove => 'रद्द करें और हटाएँ';

  @override
  String get remove => 'हटाएँ';

  @override
  String timeLeft(String time) {
    return '$time बाकी';
  }

  @override
  String get queueStarting => 'शुरू हो रहा है';

  @override
  String queueWaiting(int place, String duration) {
    return 'प्रतीक्षा में, कतार में स्थान $place, $duration का वीडियो';
  }

  @override
  String get statusPaused => 'रुका हुआ';

  @override
  String get statusDone => 'पूरा हुआ';

  @override
  String get statusFailed => 'विफल';

  @override
  String exportingFile(String file) {
    return '$file निर्यात हो रहा है';
  }

  @override
  String exportingFileBackground(String file) {
    return '$file बैकग्राउंड में निर्यात हो रहा है';
  }

  @override
  String pausedFile(String file) {
    return '$file रुका हुआ है';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file बैकग्राउंड में रुका हुआ है';
  }

  @override
  String get openAnotherMeanwhile => 'इस बीच आप दूसरा वीडियो खोल सकते हैं';

  @override
  String framesPerSecond(String rate) {
    return '$rate फ़्रेम प्रति सेकंड';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कतार में $count और',
      one: 'कतार में $count और',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path सहेजा गया';
  }

  @override
  String get revealInFinder => 'Finder में दिखाएँ';

  @override
  String get revealInExplorer => 'फ़ाइल एक्सप्लोरर में दिखाएँ';

  @override
  String get revealInFolder => 'फ़ोल्डर में दिखाएँ';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer का संस्करण $version उपलब्ध है।';
  }

  @override
  String get download => 'डाउनलोड करें';

  @override
  String get fileTypeMovies => 'वीडियो';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return '$file का निर्यात विफल रहा।';
  }

  @override
  String errorOpen(String file) {
    return '$file नहीं खुल सका।';
  }

  @override
  String errorLut(String file) {
    return '$file को फ़िल्टर के रूप में उपयोग नहीं किया जा सका।';
  }

  @override
  String get errorMeasure => 'चुना गया हिस्सा मापा नहीं जा सका।';

  @override
  String get errorPreviewClip => 'प्रीव्यू क्लिप रेंडर नहीं हो सकी।';

  @override
  String get errorPreview => 'प्रीव्यू रेंडर नहीं हो सका।';

  @override
  String get errorOverwriteOriginal =>
      'कोई दूसरा नाम चुनें। मूल वीडियो कभी नहीं बदला जाता।';

  @override
  String errorQueueCollision(String file) {
    return 'कतार में एक दूसरा निर्यात पहले से $file में लिख रहा है। कोई दूसरा नाम चुनें।';
  }

  @override
  String get reasonDv => 'फ़ाइल में DV वीडियो है।';

  @override
  String reasonSilentFilm(int rate) {
    return '$rate फ़्रेम प्रति सेकंड पर बिना आवाज़, फ़िल्म स्कैन की तरह।';
  }

  @override
  String reasonSoundFilm(int rate) {
    return '$rate फ़्रेम प्रति सेकंड पर चलता है, साउंड फ़िल्म की तरह।';
  }

  @override
  String get reasonHeadSwitching =>
      'नीचे की पंक्तियाँ वीडियो टेप के हेड स्विचिंग की तरह फटती हैं।';

  @override
  String reasonSlowCamera(int rate) {
    return '$rate फ़्रेम प्रति सेकंड पर छोटी तस्वीर, पुराने डिजिटल कैमरे की तरह।';
  }

  @override
  String reasonCameraCodec(String codec) {
    return '$codec के रूप में सहेजी गई छोटी तस्वीर, पुराने डिजिटल कैमरे की तरह।';
  }

  @override
  String get reasonTapeColorNoise =>
      'रंगों में उतना ही नॉइज़ है जितना एनालॉग वीडियो टेप में होता है।';

  @override
  String get reasonDvd => 'फ़ाइल में MPEG-2 वीडियो है, DVD की तरह।';

  @override
  String reasonSharp(int height) {
    return '$height लाइनों की साफ़ तस्वीर, टेप के कोई निशान नहीं।';
  }

  @override
  String get reasonStandardDefinition =>
      'स्टैंडर्ड डेफ़िनिशन तस्वीर, जो ज़्यादातर VHS से आती है।';

  @override
  String get reasonStandardDefinitionNoTape =>
      'टेप के निशान के बिना स्टैंडर्ड डेफ़िनिशन तस्वीर, DV की तरह।';

  @override
  String get durationUnderMinute => 'एक मिनट से कम';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे',
      one: '$count घंटा',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '$count मिनट',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
