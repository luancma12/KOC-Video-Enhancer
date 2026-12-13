// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get openMovie => 'व्हिडिओ उघडा';

  @override
  String get undoTooltip => 'पूर्ववत करा';

  @override
  String get redoTooltip => 'पुन्हा करा';

  @override
  String get openAnotherMovie => 'दुसरा व्हिडिओ उघडा';

  @override
  String get openAnotherMovieTooltip =>
      'तुम्ही दुसरा व्हिडिओ उघडून सेट करत असताना निर्यात चालू राहते';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate फ्रेम प्रति सेकंद';
  }

  @override
  String get addToExportQueue => 'निर्यात रांगेत जोडा';

  @override
  String get exportEnhancedMovie => 'सुधारित व्हिडिओ निर्यात करा';

  @override
  String get aboutTooltip => 'Open Video Enhancer बद्दल';

  @override
  String get language => 'भाषा';

  @override
  String get languageSystemDefault => 'सिस्टम डीफॉल्ट';

  @override
  String exportFileName(String name) {
    return '$name सुधारित';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'MIT परवान्याअंतर्गत मोफत आणि ओपन सोर्स. सोबत येणाऱ्या साधनांचे स्वतःचे परवाने आहेत, ते \"$viewLicenses\" येथे दिले आहेत.';
  }

  @override
  String aboutMadeBy(String author) {
    return '$author यांनी बनवले';
  }

  @override
  String get aboutWebsite => 'वेबसाइट';

  @override
  String get aboutSourceCode => 'सोर्स कोड';

  @override
  String get welcomeTitle => 'व्हिडिओ इथे टाका';

  @override
  String get welcomeDescription =>
      'फिल्म किंवा VHS ट्रान्सफरपासून फोन रेकॉर्डिंगपर्यंत कोणताही व्हिडिओ, त्याच्या माध्यमाचा मूळ लूक न गमावता स्वच्छ केला जातो.';

  @override
  String get toolsTitle => 'ffmpeg आवश्यक आहे';

  @override
  String get toolsBundledFailed =>
      'Open Video Enhancer सोबत येणारे ffmpeg या संगणकावर सुरू होऊ शकले नाही. त्याऐवजी तुम्ही स्वतःची प्रत इंस्टॉल करू शकता.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer आपले काम ffmpeg द्वारे करते, जे एक मोफत आणि ओपन सोर्स व्हिडिओ साधन आहे. libvidstab असलेले बिल्ड इंस्टॉल करा, उदाहरणार्थ ffmpeg.org वरून, आणि ते ज्या फोल्डरमध्ये आहे ते निवडा.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer आपले काम ffmpeg द्वारे करते, जे एक मोफत आणि ओपन सोर्स व्हिडिओ साधन आहे. Terminal मध्ये हे चालवून Homebrew द्वारे पूर्ण आवृत्ती इंस्टॉल करा:';

  @override
  String get toolsPlainFormula =>
      'साधा ffmpeg formula देखील चालतो, पण सोप्या स्थिरीकरणासह.';

  @override
  String get toolsCheckAgain => 'पुन्हा तपासा';

  @override
  String get toolsChooseFolder => 'ffmpeg असलेले फोल्डर निवडा';

  @override
  String get navEnhance => 'सुधारणा';

  @override
  String get navQueue => 'रांग';

  @override
  String get sectionCleanup => 'स्वच्छता';

  @override
  String get sectionStabilize => 'स्थिरीकरण';

  @override
  String get sectionCharacter => 'मूळ स्वरूप';

  @override
  String get sectionDetail => 'तपशील';

  @override
  String get sectionColor => 'रंग';

  @override
  String get sectionFrame => 'कडा';

  @override
  String get sectionSound => 'आवाज';

  @override
  String get sectionExportFormat => 'निर्यात फॉरमॅट';

  @override
  String get sectionFilter => 'फिल्टर';

  @override
  String get noiseLabel => 'नॉइज';

  @override
  String get noiseHelp => 'फ्रेमगणिक बदलणारा नॉइज काढून टाकतो.';

  @override
  String get noiseMethodLabel => 'नॉइज पद्धत';

  @override
  String get noiseMethodHelp =>
      'जलद प्रत्येक फ्रेम आधीच्या फ्रेमकडे गुळगुळीत करते. संतुलित फक्त स्थिर राहणाऱ्या पिक्सेलची सरासरी घेते. सर्वोत्तम एक हळू पास जोडते जो प्रत्येक फ्रेममध्ये सारखी ठिकाणे शोधतो. हालचालीनुसार फ्रेमगणिक हालचालीचा मागोवा घेते, त्यामुळे धूसरपणा न आणता ते खूप जास्त ग्रेन काढते.';

  @override
  String get motionUnavailableNote =>
      'हालचालीनुसार नॉइज काढण्यासाठी अॅपसोबत येणारे VapourSynth आवश्यक आहे, आणि macOS वर त्यासाठी macOS 15 किंवा नवीन आवृत्ती लागते. त्याऐवजी सर्वोत्तम वापरले जाते.';

  @override
  String get colorNoiseLabel => 'रंगीत नॉइज';

  @override
  String get colorNoiseHelp =>
      'उजळपणाच्या तपशीलाला धक्का न लावता रंगीत ठिपके आणि पसरलेले रंग गुळगुळीत करतो.';

  @override
  String get compressionBlocksLabel => 'कम्प्रेशन ब्लॉक';

  @override
  String get compressionBlocksHelp =>
      'कमी बिटरेट ट्रान्सफरमुळे राहिलेल्या ब्लॉकच्या कडा मऊ करतो.';

  @override
  String get dustLabel => 'धूळ आणि ओरखडे';

  @override
  String get dustHelp =>
      'फक्त एकाच फ्रेमवर दिसणारे ठिपके दुरुस्त करतो. वेगाने हलणारे छोटे तपशीलही काढू शकतो.';

  @override
  String get flickerLabel => 'फ्लिकर';

  @override
  String get flickerHelp => 'फ्रेमगणिक कमी-जास्त होणारा उजळपणा समान करतो.';

  @override
  String get flickerDetail => 'उजळपणा समान करा';

  @override
  String get steadinessLabel => 'स्थिरता';

  @override
  String get steadinessHelp =>
      'हलणारा कॅमेरा स्थिर करतो, ज्यामुळे नॉइज काढण्यासही मदत होते.';

  @override
  String get movingEdgesLabel => 'हलणाऱ्या कडा';

  @override
  String get movingEdgesHelp =>
      'झूम करा स्थिर केलेले चित्र ज्या कडांपासून दूर सरकते त्या लपवते. भरून काढा तिथे चित्र पुन्हा वापरते आणि काळे ठेवा त्या कडा दाखवते.';

  @override
  String get deshakeNote =>
      'सोपे स्थिरीकरण वापरले जात आहे. अधिक स्थिर दोन-पास पद्धतीसाठी libvidstab असलेले ffmpeg वापरा, जसे Homebrew मधील ffmpeg-full.';

  @override
  String get keepTextureLabel => 'पोत जपा';

  @override
  String get keepTextureHelp =>
      'मूळ ग्रेन आणि नॉइजचा काही भाग परत मिसळतो, जेणेकरून चित्र मेणासारखे दिसू नये.';

  @override
  String get addGrainLabel => 'ग्रेन जोडा';

  @override
  String get addGrainHelp => 'तयार चित्रावर फिल्मसारखे बारीक ग्रेन घालतो.';

  @override
  String get cadenceLabel => 'मूळ लय';

  @override
  String get cadenceHelp =>
      'पुनरावृत्त फ्रेम काढून टाकतो, जेणेकरून हालचाल व्हिडिओ ज्या फ्रेम रेटने रेकॉर्ड झाला त्याच रेटने चालते.';

  @override
  String get cadenceNone => 'पुनरावृत्त फ्रेम आढळल्या नाहीत';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: '$cycle फ्रेमपैकी एक पुनरावृत्त आहे',
      one: '$cycle फ्रेमपैकी एक पुनरावृत्त आहे',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'चित्रीकरणाचा वेग';

  @override
  String get recordedAtHelp =>
      'फिल्म ज्या फ्रेम दराने चित्रित झाली तो, 8 mm साठी बहुधा 16 किंवा 18. जास्त फ्रेम दराने स्कॅन केलेली फिल्म खूप वेगाने चालते; हे चित्र आणि आवाज त्यांच्या रेकॉर्डिंगच्या वेगावर परत आणते.';

  @override
  String recordedAtRate(int rate) {
    return '$rate फ्रेम प्रति सेकंद';
  }

  @override
  String get heightLabel => 'उंची';

  @override
  String get heightHelp =>
      'निर्यात केलेल्या व्हिडिओची उंची. रुंदी चित्राच्या आकारानुसार ठरते.';

  @override
  String get learnedUpscalingLabel => 'AI अपस्केलिंग';

  @override
  String get learnedUpscalingHelp =>
      'चित्र मोठे करताना एक न्यूरल नेटवर्क डोळे, केस आणि कडा यांसारखे बारीक तपशील पुन्हा रेखाटते, आणि ते साध्या मोठवणीत या प्रमाणात मिसळले जाते. हे हळू आहे, व्हिडिओच्या लांबीच्या सुमारे चारपट किंवा जास्त वेळ लागतो. सुमारे 50 सर्वोत्तम.';

  @override
  String get upscalingNoGpuNote =>
      'AI अपस्केलिंग या संगणकाच्या ग्राफिक्स प्रोसेसरवर चालू शकले नाही, त्यामुळे साधी मोठवण वापरली जाते.';

  @override
  String get upscalingMissingNote =>
      'AI अपस्केलिंगसाठी अॅपसोबत येणारे Real-ESRGAN आवश्यक आहे, त्यामुळे साधी मोठवण वापरली जाते.';

  @override
  String get upscalingNoEnlargementNote =>
      'निवडलेल्या उंचीमुळे चित्र मोठे होत नाही, त्यामुळे AI अपस्केलिंगचा काही परिणाम होत नाही. जास्त उंची निवडा.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'संपूर्ण व्हिडिओसाठी सुमारे $duration लागतील, $frames फ्रेम, सुमारे $rate फ्रेम प्रति सेकंद वेगाने.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'निवडलेल्या भागासाठी सुमारे $duration लागतील, $frames फ्रेम, सुमारे $rate फ्रेम प्रति सेकंद वेगाने.';
  }

  @override
  String get clarityLabel => 'स्पष्टता';

  @override
  String get clarityHelp => 'शेजारच्या भागांमधील कॉन्ट्रास्ट वाढवतो.';

  @override
  String get sharpenLabel => 'तीक्ष्णता';

  @override
  String get sharpenHelp => 'स्केलिंगनंतर बारीक कडा तीक्ष्ण करतो.';

  @override
  String get restoreColorsLabel => 'रंग परत आणा';

  @override
  String get restoreColorsHelp =>
      'प्रत्येक शॉट मोजतो, त्यातील रंगछटा काढतो आणि टोनची श्रेणी परत आणतो, फिकट किंवा रंगछटा आलेल्या फिल्मसाठी.';

  @override
  String get whiteBalanceLabel => 'व्हाइट बॅलन्स';

  @override
  String get whiteBalanceHelp => 'दृश्यागणिक रंगछटा तटस्थतेकडे आणतो.';

  @override
  String get levelsLabel => 'पातळी';

  @override
  String get levelsHelp =>
      'फिकट झालेले काळे आणि पांढरे रंग पुन्हा पूर्ण ताणतो.';

  @override
  String get warmthLabel => 'उबदारपणा';

  @override
  String get brightnessLabel => 'उजळपणा';

  @override
  String get contrastLabel => 'कॉन्ट्रास्ट';

  @override
  String get saturationLabel => 'सॅचुरेशन';

  @override
  String get midtonesLabel => 'मिडटोन';

  @override
  String get midtonesHelp => 'उजळपणाच्या श्रेणीचा मधला भाग वर किंवा खाली करतो.';

  @override
  String get blackBordersLabel => 'काळ्या कडा';

  @override
  String get blackBordersHelp => 'चित्र असलेल्या भागापर्यंत क्रॉप करतो.';

  @override
  String get blackBordersNone => 'कडा आढळल्या नाहीत';

  @override
  String blackBordersFound(int width, int height) {
    return 'चित्र $width x $height आहे';
  }

  @override
  String get rotateLabel => 'फिरवा';

  @override
  String get rotateHelp =>
      'उलट्या दिशेने चित्रित किंवा स्कॅन झालेले चित्र फिरवते. काळ्या कडा आणि कापणी फिरवलेल्या चित्रानुसार होतात.';

  @override
  String get rotateNone => 'काहीही नाही';

  @override
  String get rotateClockwise => 'घड्याळाच्या दिशेने 90°';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => 'घड्याळाच्या उलट दिशेने 90°';

  @override
  String get mirrorLabel => 'आरसा';

  @override
  String get mirrorHelp =>
      'चित्र डावीकडून उजवीकडे उलटवते, चुकीच्या बाजूने स्कॅन झालेल्या फिल्मसाठी.';

  @override
  String get mirrorDetail => 'डावी आणि उजवी बाजू बदला';

  @override
  String get aspectLabel => 'आकार';

  @override
  String get aspectHelp =>
      'संपूर्ण फ्रेम ज्या आकारात दाखवली जाते तो. माणसे खूप बारीक किंवा खूप रुंद दिसतात तेव्हा बदला, जसे 4:3 म्हणून चिन्हांकित वाइडस्क्रीन DV आणि DVD मध्ये.';

  @override
  String get asStored => 'जसे जतन केले';

  @override
  String get trimTopLabel => 'वरून कापा';

  @override
  String get trimBottomLabel => 'खालून कापा';

  @override
  String get trimBottomHelp =>
      'टेपच्या तळाशी लुकलुकणारी रेषा किंवा पुढच्या फिल्म फ्रेमची कडा लपवतो.';

  @override
  String get trimLeftLabel => 'डावीकडून कापा';

  @override
  String get trimRightLabel => 'उजवीकडून कापा';

  @override
  String get deinterlaceLabel => 'डीइंटरलेस';

  @override
  String get deinterlaceHelp =>
      'इंटरलेस्ड व्हिडिओच्या दोन फील्डचे संपूर्ण फ्रेममध्ये रूपांतर करतो, ज्यामुळे व्हिडिओची सहज हालचाल टिकून राहते.';

  @override
  String get deinterlaceAutomaticOn => 'आपोआप (चालू)';

  @override
  String get deinterlaceAutomaticOff => 'आपोआप (बंद)';

  @override
  String get formatLabel => 'फॉरमॅट';

  @override
  String get qualityLabel => 'गुणवत्ता';

  @override
  String get qualityHelp =>
      'जास्त गुणवत्तेत अधिक ग्रेन टिकतो आणि फाइल मोठ्या होतात.';

  @override
  String get encodingLabel => 'एन्कोडिंग';

  @override
  String get filterLabel => 'फिल्टर';

  @override
  String get filterHelp =>
      'तयार चित्राला एक लूक देतो. तो इतर सर्व सेटिंग्जनंतर लागू होतो आणि पूर्वावलोकनात दिसतो.';

  @override
  String get filterStrengthLabel => 'तीव्रता';

  @override
  String get filterStrengthHelp => 'फिल्टर किती तीव्रतेने लागू होतो.';

  @override
  String get lutNoFile => 'कोणतीही फाइल निवडलेली नाही.';

  @override
  String get lutChooseFile => 'फाइल निवडा';

  @override
  String get lutChangeFile => 'फाइल बदला';

  @override
  String get soundNone =>
      'या व्हिडिओमध्ये आवाज नाही, त्यामुळे स्वच्छ करण्यासारखे काही नाही.';

  @override
  String get channelsLabel => 'चॅनेल';

  @override
  String get channelsHelp =>
      'दुसरा चॅनेल शांत असेल, गुंजत किंवा तडतडत असेल तेव्हा एक चॅनेल दोन्ही बाजूंना वापरते, किंवा दोन्ही मिसळून एक करते.';

  @override
  String get channelsAsRecorded => 'जसे रेकॉर्ड केले';

  @override
  String get channelsLeft => 'फक्त डावा';

  @override
  String get channelsRight => 'फक्त उजवा';

  @override
  String get channelsMix => 'दोन्ही मिसळा';

  @override
  String get rumbleLabel => 'घरघर';

  @override
  String get rumbleHelp =>
      'वारा, हाताळणी आणि मोटरमुळे येणारी खोल घरघर काढून टाकतो.';

  @override
  String get rumbleDetail => 'घरघर काढा';

  @override
  String get humLabel => 'विजेचे गुंजन';

  @override
  String get humHelp =>
      'वीज ग्रिडचे गुंजन आणि त्याचे ओव्हरटोन काढून टाकतो. आपोआप हे विरामांमध्ये 50 Hz किंवा 60 Hz गुंजन ऐकते.';

  @override
  String get hissLabel => 'फुसफुस';

  @override
  String get hissHelp =>
      'टेपची सतत येणारी फुसफुस कमी करतो, जशी तिच्या सर्वात शांत भागात ऐकू येते. जास्त प्रमाणात आवाज पातळ वाटू शकतो.';

  @override
  String get whistleLabel => 'लाइन शिट्टी';

  @override
  String get whistleHelp =>
      'व्हिडिओ कॅमेरा किंवा टीव्हीच्या चित्र-रेषांमुळे आवाजात शिरणारी उंच शिट्टी काढून टाकतो.';

  @override
  String get whistleDetail => 'शिट्टी काढा';

  @override
  String whistleDetailFrequency(String frequency) {
    return '$frequency Hz शिट्टी काढा';
  }

  @override
  String get pausesLabel => 'विराम';

  @override
  String get pausesHelp => 'शब्द आणि आवाजांच्या मध्ये उरलेला नॉइज कमी करतो.';

  @override
  String get pausesDetail => 'विराम शांत करा';

  @override
  String get loudnessLabel => 'आवाजाची पातळी';

  @override
  String get loudnessHelp =>
      'जुळवा एका निश्चित गेनने व्हिडिओला सर्वसाधारण आवाज पातळीवर आणते आणि शांत व मोठ्या भागांमधील फरक टिकवते. समान करा शांत भाग वाढवते आणि मोठे भाग कमीही करते.';

  @override
  String get soundMeasuring => 'आवाजातील नॉइज आणि गुंजन मोजत आहे.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'नॉइज फ्लोअर $floor dB, गुंजन आढळले नाही.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'नॉइज फ्लोअर $floor dB, $frequency Hz गुंजन आढळले.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'आवाज मोजता आला नाही, त्यामुळे फुसफुस कमी करताना $floor dB नॉइज फ्लोअर गृहीत धरला आहे.';
  }

  @override
  String get presets => 'प्रीसेट';

  @override
  String get enhancement => 'सुधारणा';

  @override
  String get choosePreset => 'प्रीसेट निवडा';

  @override
  String get presetSuggested => 'सुचवलेले';

  @override
  String presetSuggestedFor(String reason) {
    return 'या व्हिडिओसाठी सुचवलेले. $reason';
  }

  @override
  String get adjustedByHand => 'हाताने बदललेले';

  @override
  String get withFilter => 'फिल्टरसह';

  @override
  String get backToPreset => 'प्रीसेटवर परत';

  @override
  String get savePreset => 'प्रीसेट जतन करा';

  @override
  String get deletePreset => 'प्रीसेट हटवा';

  @override
  String deletePresetQuestion(String name) {
    return '\"$name\" प्रीसेट हटवायचा?';
  }

  @override
  String get cancel => 'रद्द करा';

  @override
  String get delete => 'हटवा';

  @override
  String get save => 'जतन करा';

  @override
  String get overwrite => 'अधिलिखित करा';

  @override
  String get presetName => 'नाव';

  @override
  String get presetBuiltInError => 'अंगभूत प्रीसेट अधिलिखित करता येत नाहीत.';

  @override
  String presetOverwrites(String name) {
    return 'तुमचा \"$name\" प्रीसेट अधिलिखित होईल.';
  }

  @override
  String get mediumFilm => '8 mm फिल्म';

  @override
  String get mediumFilm16 => '16 mm फिल्म';

  @override
  String get mediumVideo8 => 'Video8 आणि Hi8';

  @override
  String get mediumDigitalCamera => 'जुना डिजिटल कॅमेरा';

  @override
  String get mediumRecent => 'फोन किंवा नवीन कॅमेरा';

  @override
  String get strengthGentle => 'सौम्य';

  @override
  String get strengthBalanced => 'संतुलित';

  @override
  String get strengthStrong => 'तीव्र';

  @override
  String get denoiseFast => 'जलद';

  @override
  String get denoiseBalanced => 'संतुलित';

  @override
  String get denoiseBest => 'सर्वोत्तम';

  @override
  String get denoiseMotion => 'हालचालीनुसार';

  @override
  String get deinterlaceAutomatic => 'आपोआप';

  @override
  String get deinterlaceAlways => 'नेहमी';

  @override
  String get deinterlaceNever => 'कधीच नाही';

  @override
  String get edgesZoom => 'झूम करा';

  @override
  String get edgesFill => 'भरून काढा';

  @override
  String get edgesBlack => 'काळे ठेवा';

  @override
  String get humOff => 'बंद';

  @override
  String get humAutomatic => 'आपोआप';

  @override
  String get loudnessOff => 'बंद';

  @override
  String get loudnessMatch => 'जुळवा';

  @override
  String get loudnessEvenOut => 'समान करा';

  @override
  String get heightOriginal => 'मूळ';

  @override
  String codecHardware(String codec) {
    return '$codec (हार्डवेअर)';
  }

  @override
  String get speedFast => 'जलद';

  @override
  String get speedBalanced => 'संतुलित';

  @override
  String get speedSmallest => 'सर्वात लहान फाइल';

  @override
  String get lookGroupWarm => 'उबदार';

  @override
  String get lookGroupCool => 'थंड';

  @override
  String get lookGroupVintage => 'व्हिंटेज';

  @override
  String get lookGroupFilm => 'फिल्म';

  @override
  String get lookGroupBlackAndWhite => 'कृष्णधवल';

  @override
  String get lookGroupCinematic => 'सिनेमॅटिक';

  @override
  String get lookGroupVivid => 'उठावदार';

  @override
  String get lookGroupCustom => 'स्वतःचे';

  @override
  String get lookNone => 'काहीही नाही';

  @override
  String get lookGoldenHour => 'गोल्डन अवर';

  @override
  String get lookSepia => 'सेपिया';

  @override
  String get lookSunset => 'सूर्यास्त';

  @override
  String get lookNordic => 'नॉर्डिक';

  @override
  String get lookMoonlight => 'चांदणे';

  @override
  String get lookArctic => 'आर्क्टिक';

  @override
  String get lookFaded => 'फिकट';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'सत्तरचे दशक';

  @override
  String get lookInstant => 'इन्स्टंट फोटो';

  @override
  String get lookSlideFilm => 'स्लाइड फिल्म';

  @override
  String get lookNegativeFilm => 'निगेटिव्ह फिल्म';

  @override
  String get lookCrossProcessed => 'क्रॉस-प्रोसेस्ड';

  @override
  String get lookNeutral => 'तटस्थ';

  @override
  String get lookHighContrast => 'जास्त कॉन्ट्रास्ट';

  @override
  String get lookSilvery => 'चंदेरी';

  @override
  String get lookNoir => 'नॉयर';

  @override
  String get lookTealOrange => 'टील आणि ऑरेंज';

  @override
  String get lookBleachBypass => 'ब्लीच बायपास';

  @override
  String get lookPunchy => 'ठसठशीत';

  @override
  String get lookCustom => 'तुमची स्वतःची LUT फाइल';

  @override
  String get progressAnalyzing => 'कॅमेऱ्याच्या हालचालीचे विश्लेषण करत आहे';

  @override
  String get progressMeasuringColors => 'रंग मोजत आहे';

  @override
  String get progressPreparing => 'फ्रेम तयार करत आहे';

  @override
  String get progressEnhancing => 'सुधारत आहे';

  @override
  String get progressPreview => 'पूर्वावलोकन रेंडर करत आहे';

  @override
  String get progressUpscaling => 'अपस्केल करत आहे';

  @override
  String get measuringMovie => 'व्हिडिओ मोजत आहे';

  @override
  String get renderingFirstPreview => 'पहिले पूर्वावलोकन रेंडर करत आहे';

  @override
  String get loadingClip => 'क्लिप लोड करत आहे';

  @override
  String get renderingPreviewClip => 'पूर्वावलोकन क्लिप रेंडर करत आहे';

  @override
  String get play => 'प्ले करा';

  @override
  String get pause => 'थांबवा';

  @override
  String get resume => 'पुन्हा सुरू करा';

  @override
  String get close => 'बंद करा';

  @override
  String get original => 'मूळ';

  @override
  String get enhanced => 'सुधारित';

  @override
  String playPreview(int seconds) {
    return '$seconds सेकंदांचे पूर्वावलोकन प्ले करा';
  }

  @override
  String get backToStillFrame => 'स्थिर फ्रेमवर परत';

  @override
  String get exportingWholeMovie => 'संपूर्ण व्हिडिओ निर्यात करत आहे';

  @override
  String exportingRange(String start, String end) {
    return '$start ते $end निर्यात करत आहे';
  }

  @override
  String get startHere => 'येथून सुरू';

  @override
  String get endHere => 'येथे शेवट';

  @override
  String get exportWholeMovie => 'संपूर्ण व्हिडिओ निर्यात करा';

  @override
  String get exportQueue => 'निर्यात रांग';

  @override
  String get exportQueueHelp =>
      'निर्यात वरून एकेक करून चालतात. क्रम बदलण्यासाठी त्यांना ड्रॅग करा.';

  @override
  String get clearFinished => 'पूर्ण झालेले काढा';

  @override
  String queueFromInto(String source, String folder) {
    return '$source मधून $folder मध्ये';
  }

  @override
  String get cancelAndRemove => 'रद्द करून काढा';

  @override
  String get remove => 'काढा';

  @override
  String timeLeft(String time) {
    return '$time बाकी';
  }

  @override
  String get queueStarting => 'सुरू होत आहे';

  @override
  String queueWaiting(int place, String duration) {
    return 'प्रतीक्षेत, रांगेत क्रमांक $place, $duration व्हिडिओ';
  }

  @override
  String get statusPaused => 'थांबवले';

  @override
  String get statusDone => 'पूर्ण';

  @override
  String get statusFailed => 'अयशस्वी';

  @override
  String exportingFile(String file) {
    return '$file निर्यात करत आहे';
  }

  @override
  String exportingFileBackground(String file) {
    return '$file पार्श्वभूमीत निर्यात करत आहे';
  }

  @override
  String pausedFile(String file) {
    return '$file थांबवले';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file पार्श्वभूमीत थांबवले';
  }

  @override
  String get openAnotherMeanwhile => 'दरम्यान तुम्ही दुसरा व्हिडिओ उघडू शकता';

  @override
  String framesPerSecond(String rate) {
    return '$rate फ्रेम प्रति सेकंद';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'रांगेत आणखी $count',
      one: 'रांगेत आणखी 1',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path जतन केले';
  }

  @override
  String get revealInFinder => 'Finder मध्ये दाखवा';

  @override
  String get revealInExplorer => 'फाइल एक्सप्लोररमध्ये दाखवा';

  @override
  String get revealInFolder => 'फोल्डरमध्ये दाखवा';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer ची आवृत्ती $version उपलब्ध आहे.';
  }

  @override
  String get download => 'डाउनलोड करा';

  @override
  String get fileTypeMovies => 'व्हिडिओ';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return '$file ची निर्यात अयशस्वी झाली.';
  }

  @override
  String errorOpen(String file) {
    return '$file उघडता आली नाही.';
  }

  @override
  String errorLut(String file) {
    return '$file फिल्टर म्हणून वापरता आली नाही.';
  }

  @override
  String get errorMeasure => 'निवडलेला भाग मोजता आला नाही.';

  @override
  String get errorPreviewClip => 'पूर्वावलोकन क्लिप रेंडर करता आली नाही.';

  @override
  String get errorPreview => 'पूर्वावलोकन रेंडर करता आले नाही.';

  @override
  String get errorOverwriteOriginal =>
      'दुसरे नाव निवडा. मूळ व्हिडिओ कधीही अधिलिखित केला जात नाही.';

  @override
  String errorQueueCollision(String file) {
    return 'रांगेतील दुसरी निर्यात आधीच $file मध्ये लिहित आहे. दुसरे नाव निवडा.';
  }

  @override
  String get reasonDv => 'फाइलमध्ये DV व्हिडिओ आहे.';

  @override
  String reasonSilentFilm(int rate) {
    return '$rate फ्रेम प्रति सेकंद वेगाने, आवाजाशिवाय, फिल्म स्कॅनसारखे.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return '$rate फ्रेम प्रति सेकंद वेगाने चालते, साउंड फिल्मसारखे.';
  }

  @override
  String get reasonHeadSwitching =>
      'तळाच्या ओळी व्हिडिओ टेपच्या हेड स्विचिंगसारख्या फाटतात.';

  @override
  String reasonSlowCamera(int rate) {
    return '$rate फ्रेम प्रति सेकंद वेगाने लहान चित्र, जुन्या डिजिटल कॅमेऱ्यासारखे.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return '$codec म्हणून साठवलेले लहान चित्र, जुन्या डिजिटल कॅमेऱ्यासारखे.';
  }

  @override
  String get reasonTapeColorNoise =>
      'रंगांमध्ये अॅनालॉग व्हिडिओ टेपइतका नॉइज आहे.';

  @override
  String get reasonDvd => 'फाइलमध्ये MPEG-2 व्हिडिओ आहे, DVD सारखा.';

  @override
  String reasonSharp(int height) {
    return '$height ओळींचे स्पष्ट चित्र, टेपच्या खुणांशिवाय.';
  }

  @override
  String get reasonStandardDefinition =>
      'स्टँडर्ड डेफिनिशन चित्र, जे बहुतेकदा VHS मधून येते.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'टेपच्या खुणांशिवाय स्टँडर्ड डेफिनिशन चित्र, DV सारखे.';

  @override
  String get durationUnderMinute => 'एका मिनिटापेक्षा कमी';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तास',
      one: '1 तास',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनिटे',
      one: '1 मिनिट',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
