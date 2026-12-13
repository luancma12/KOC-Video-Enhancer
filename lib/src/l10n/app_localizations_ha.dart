// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hausa (`ha`).
class AppLocalizationsHa extends AppLocalizations {
  AppLocalizationsHa([String locale = 'ha']) : super(locale);

  @override
  String get openMovie => 'Buɗe bidiyo';

  @override
  String get undoTooltip => 'Soke';

  @override
  String get redoTooltip => 'Maimaita';

  @override
  String get openAnotherMovie => 'Buɗe wani bidiyo';

  @override
  String get openAnotherMovieTooltip =>
      'Fitarwa tana ci gaba yayin da ake buɗe wani bidiyo ana saita shi';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, firam $frameRate a sakan ɗaya';
  }

  @override
  String get addToExportQueue => 'Saka a jerin fitarwa';

  @override
  String get exportEnhancedMovie => 'Fitar da ingantaccen bidiyo';

  @override
  String get aboutTooltip => 'Game da Open Video Enhancer';

  @override
  String get language => 'Harshe';

  @override
  String get languageSystemDefault => 'Na tsarin kwamfuta';

  @override
  String exportFileName(String name) {
    return '$name ingantacce';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Kyauta ne kuma buɗaɗɗen tushe ƙarƙashin lasisin MIT. Kayan aikin da ke tare da shi suna da nasu lasisi, an jera su a ƙarƙashin \"$viewLicenses\".';
  }

  @override
  String aboutMadeBy(String author) {
    return '$author ne ya ƙirƙira';
  }

  @override
  String get aboutWebsite => 'Shafin yanar gizo';

  @override
  String get aboutSourceCode => 'Lambar tushe';

  @override
  String get welcomeTitle => 'Jefa bidiyo a nan';

  @override
  String get welcomeDescription =>
      'Kowane bidiyo, daga fim ko VHS da aka canza zuwa na\'ura har zuwa rikodin waya, ana tsabtace shi ba tare da ya rasa ainihin kamanninsa ba.';

  @override
  String get toolsTitle => 'Ana buƙatar ffmpeg';

  @override
  String get toolsBundledFailed =>
      'ffmpeg da ke zuwa tare da Open Video Enhancer ya kasa farawa a wannan kwamfutar. Za a iya girka wani kwafi daban a madadinsa.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer yana aikinsa ne da ffmpeg, kayan aikin bidiyo na kyauta kuma buɗaɗɗen tushe. Girka sigar da ta ƙunshi libvidstab, misali daga ffmpeg.org, sannan zaɓi foldar da take ciki.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer yana aikinsa ne da ffmpeg, kayan aikin bidiyo na kyauta kuma buɗaɗɗen tushe. Girka cikakkiyar sigar ta Homebrew ta hanyar gudanar da wannan a Terminal:';

  @override
  String get toolsPlainFormula =>
      'Formula na ffmpeg na yau da kullum ma yana aiki, tare da rage girgiza mafi sauƙi.';

  @override
  String get toolsCheckAgain => 'Sake dubawa';

  @override
  String get toolsChooseFolder => 'Zaɓi foldar da ke da ffmpeg';

  @override
  String get navEnhance => 'Inganta';

  @override
  String get navQueue => 'Jerin jira';

  @override
  String get sectionCleanup => 'Tsabtacewa';

  @override
  String get sectionStabilize => 'Rage girgiza';

  @override
  String get sectionCharacter => 'Ainihin yanayi';

  @override
  String get sectionDetail => 'Dalla-dalla';

  @override
  String get sectionColor => 'Launi';

  @override
  String get sectionFrame => 'Gefuna';

  @override
  String get sectionSound => 'Sauti';

  @override
  String get sectionExportFormat => 'Tsarin fitarwa';

  @override
  String get sectionFilter => 'Filta';

  @override
  String get noiseLabel => 'Hayaniya';

  @override
  String get noiseHelp =>
      'Yana cire hayaniyar hoto da ke canzawa daga firam zuwa firam.';

  @override
  String get noiseMethodLabel => 'Hanyar cirewa';

  @override
  String get noiseMethodHelp =>
      'Da sauri yana sassauta kowane firam zuwa na kafinsa. Matsakaici yana ɗaukar matsakaicin pixel ɗin da ba sa motsi kawai. Mafi kyau yana ƙara zagaye mai jinkiri da ke nemo wurare masu kama da juna a cikin kowane firam. Bin motsi yana bin motsi daga firam zuwa firam, don haka yana cire hatsi da yawa sosai ba tare da ɓata hoton ba.';

  @override
  String get motionUnavailableNote =>
      'Cire hayaniya ta Bin motsi tana buƙatar VapourSynth da ke zuwa tare da manhajar, wanda a macOS yake buƙatar macOS 15 ko sabo. Ana amfani da Mafi kyau a madadinsa.';

  @override
  String get colorNoiseLabel => 'Hayaniyar launi';

  @override
  String get colorNoiseHelp =>
      'Yana sassauta ɗigon launi da launin da ya baɓu ba tare da taɓa bayanan haske ba.';

  @override
  String get compressionBlocksLabel => 'Tubalan matsawa';

  @override
  String get compressionBlocksHelp =>
      'Yana sassauta gefunan tubalan da canzawa mai ƙaramin bitrate ya bari.';

  @override
  String get dustLabel => 'Ƙura da karce';

  @override
  String get dustHelp =>
      'Yana gyara ɗigon da ke bayyana a firam ɗaya kawai. Yana iya cire ƙananan abubuwa masu motsi da sauri ma.';

  @override
  String get flickerLabel => 'Ƙyalƙyali';

  @override
  String get flickerHelp =>
      'Yana daidaita hasken da ke hawa da sauka daga firam zuwa firam.';

  @override
  String get flickerDetail => 'Daidaita haske';

  @override
  String get steadinessLabel => 'Natsuwa';

  @override
  String get steadinessHelp =>
      'Yana rage girgizar kyamara, wanda kuma yana taimakawa wajen cire hayaniya.';

  @override
  String get movingEdgesLabel => 'Gefuna masu motsi';

  @override
  String get movingEdgesHelp =>
      'Zuƙowa yana ɓoye gefunan da hoton da aka natsar yake nisanta daga gare su. Cike yana maimaita hoton a wurin, Bar baƙi kuma yana nuna su.';

  @override
  String get deshakeNote =>
      'Ana amfani da rage girgiza mafi sauƙi. Yi amfani da ffmpeg mai libvidstab, kamar ffmpeg-full daga Homebrew, don hanyar zagaye biyu mafi natsuwa.';

  @override
  String get keepTextureLabel => 'Riƙe laushi';

  @override
  String get keepTextureHelp =>
      'Yana mayar da wani ɓangare na hatsi da hayaniyar asali don kada hoton ya yi kamar kakin zuma.';

  @override
  String get addGrainLabel => 'Ƙara hatsi';

  @override
  String get addGrainHelp =>
      'Yana shimfiɗa siraran hatsi irin na fim a kan hoton da aka gama.';

  @override
  String get cadenceLabel => 'Asalin tafiya';

  @override
  String get cadenceHelp =>
      'Yana cire firam ɗin da aka maimaita don motsi ya tafi da saurin firam da aka ɗauki bidiyon da shi.';

  @override
  String get cadenceNone => 'Ba a sami firam da aka maimaita ba';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Firam ɗaya cikin $cycle maimaici ne',
      one: 'Firam ɗaya cikin $cycle maimaici ne',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'An ɗauka a';

  @override
  String get recordedAtHelp =>
      'Yawan firam ɗin da aka ɗauki fim ɗin da shi, sau da yawa 16 ko 18 ga fim na 8 mm. Fim ɗin da aka sikana da yawan firam mafi girma yana gudu da sauri; wannan yana mayar da hoto da sauti zuwa saurin da aka naɗa su.';

  @override
  String recordedAtRate(int rate) {
    return 'firam $rate a sakan ɗaya';
  }

  @override
  String get heightLabel => 'Tsayi';

  @override
  String get heightHelp =>
      'Tsayin bidiyon da aka fitar. Faɗin yana bin siffar hoton.';

  @override
  String get learnedUpscalingLabel => 'Ƙara girma da AI';

  @override
  String get learnedUpscalingHelp =>
      'Neural network tana sake zana ƙananan bayanai kamar idanu, gashi da gefuna yayin da ake ƙara girman hoton, kuma ana haɗa ta da ƙara girma na yau da kullum gwargwadon wannan adadi. Tana da jinkiri, kusan ninki huɗu na tsawon bidiyon ko fiye. Ya fi kyau a kusan 50.';

  @override
  String get upscalingNoGpuNote =>
      'Ƙara girma da AI ya kasa aiki a kan na\'urar sarrafa hoto ta wannan kwamfutar, don haka ana amfani da ƙara girma na yau da kullum.';

  @override
  String get upscalingMissingNote =>
      'Ƙara girma da AI yana buƙatar Real-ESRGAN da ke zuwa tare da manhajar, don haka ana amfani da ƙara girma na yau da kullum.';

  @override
  String get upscalingNoEnlargementNote =>
      'Tsayin da aka zaɓa ba ya ƙara girman hoton, don haka ƙara girma da AI ba ya yin komai. Zaɓi tsayi mafi girma.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Zai ɗauki kusan $duration ga dukan bidiyon, firam $frames a kusan firam $rate a sakan ɗaya.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Zai ɗauki kusan $duration ga ɓangaren da aka zaɓa, firam $frames a kusan firam $rate a sakan ɗaya.';
  }

  @override
  String get clarityLabel => 'Fayyacewa';

  @override
  String get clarityHelp => 'Yana ƙara bambanci tsakanin wurare maƙwabta.';

  @override
  String get sharpenLabel => 'Kaifi';

  @override
  String get sharpenHelp =>
      'Yana ƙara kaifin ƙananan gefuna bayan sauya girma.';

  @override
  String get restoreColorsLabel => 'Maido da launuka';

  @override
  String get restoreColorsHelp =>
      'Yana auna kowane yanki, ya cire karkatar launinsa, ya kuma maido da kewayon inuwoyinsa, don fim ɗin da ya dushe ko ya canza launi.';

  @override
  String get whiteBalanceLabel => 'Daidaiton fari';

  @override
  String get whiteBalanceHelp =>
      'Yana mayar da karkatar launi zuwa tsaka-tsaki, wuri bayan wuri.';

  @override
  String get levelsLabel => 'Matakai';

  @override
  String get levelsHelp => 'Yana sake miƙe baƙaƙe da farare da suka dushe.';

  @override
  String get warmthLabel => 'Ɗumi';

  @override
  String get brightnessLabel => 'Haske';

  @override
  String get contrastLabel => 'Bambanci';

  @override
  String get saturationLabel => 'Zurfin launi';

  @override
  String get midtonesLabel => 'Tsakiyar inuwa';

  @override
  String get midtonesHelp => 'Yana ɗaga ko sauke tsakiyar kewayon haske.';

  @override
  String get blackBordersLabel => 'Baƙaƙen gefuna';

  @override
  String get blackBordersHelp => 'Yana yanke zuwa wurin da hoton yake.';

  @override
  String get blackBordersNone => 'Ba a sami gefuna ba';

  @override
  String blackBordersFound(int width, int height) {
    return 'Hoton $width x $height ne';
  }

  @override
  String get rotateLabel => 'Juya';

  @override
  String get rotateHelp =>
      'Yana juya hoton da aka ɗauka ko aka sikana a juye. Baƙaƙen gefuna da yanke-yanke suna bin hoton da aka juya.';

  @override
  String get rotateNone => 'Babu';

  @override
  String get rotateClockwise => '90° bisa agogo';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° saɓanin agogo';

  @override
  String get mirrorLabel => 'Madubi';

  @override
  String get mirrorHelp =>
      'Yana jujjuya hoton daga hagu zuwa dama, don fim ɗin da aka sikana daga gefen da ba daidai ba.';

  @override
  String get mirrorDetail => 'Musanya hagu da dama';

  @override
  String get aspectLabel => 'Sifa';

  @override
  String get aspectHelp =>
      'Sifar da ake nuna dukan firam ɗin da ita. Canza ta idan mutane sun yi siriri ko faɗi fiye da kima, kamar a DV da DVD mai faɗi da aka yi wa alama 4:3.';

  @override
  String get asStored => 'Kamar yadda aka adana';

  @override
  String get trimTopLabel => 'Yanke sama';

  @override
  String get trimBottomLabel => 'Yanke ƙasa';

  @override
  String get trimBottomHelp =>
      'Yana ɓoye layin da ke ƙyalƙyali a ƙasan kaset ko gefen firam na fim na gaba.';

  @override
  String get trimLeftLabel => 'Yanke hagu';

  @override
  String get trimRightLabel => 'Yanke dama';

  @override
  String get deinterlaceLabel => 'Deinterlace';

  @override
  String get deinterlaceHelp =>
      'Yana mayar da filaye biyu na bidiyon interlaced zuwa cikakkun firam, wanda ke riƙe motsin bidiyo mai santsi.';

  @override
  String get deinterlaceAutomaticOn => 'Atomatik (a kunne)';

  @override
  String get deinterlaceAutomaticOff => 'Atomatik (a kashe)';

  @override
  String get formatLabel => 'Tsari';

  @override
  String get qualityLabel => 'Inganci';

  @override
  String get qualityHelp =>
      'Inganci mafi girma yana riƙe ƙarin hatsi kuma yana sa fayiloli su yi girma.';

  @override
  String get encodingLabel => 'Encoding';

  @override
  String get filterLabel => 'Filta';

  @override
  String get filterHelp =>
      'Yana ba hoton da aka gama wani kamanni. Ana sa shi bayan duk sauran saituna kuma yana bayyana a gwajin kallo.';

  @override
  String get filterStrengthLabel => 'Ƙarfi';

  @override
  String get filterStrengthHelp => 'Gwargwadon ƙarfin da ake sa filtar da shi.';

  @override
  String get lutNoFile => 'Ba a zaɓi fayil ba.';

  @override
  String get lutChooseFile => 'Zaɓi fayil';

  @override
  String get lutChangeFile => 'Canza fayil';

  @override
  String get soundNone =>
      'Wannan bidiyon ba shi da sauti, don haka babu abin da za a tsabtace.';

  @override
  String get channelsLabel => 'Tashoshi';

  @override
  String get channelsHelp =>
      'Yana amfani da tasha ɗaya a ɓangarorin biyu idan ɗayar tana shiru, tana amo ko tana karkaɗa, ko yana haɗa su biyu su zama ɗaya.';

  @override
  String get channelsAsRecorded => 'Kamar yadda aka naɗa';

  @override
  String get channelsLeft => 'Hagu kawai';

  @override
  String get channelsRight => 'Dama kawai';

  @override
  String get channelsMix => 'Haɗa duka biyu';

  @override
  String get rumbleLabel => 'Rugugi';

  @override
  String get rumbleHelp =>
      'Yana cire rugugi mai zurfi na iska, riƙe kyamara da injuna.';

  @override
  String get rumbleDetail => 'Cire rugugi';

  @override
  String get humLabel => 'Amon wuta';

  @override
  String get humHelp =>
      'Yana cire amon layin wutar lantarki da ƙarin sautukansa. Atomatik yana sauraron amon 50 Hz ko 60 Hz a lokutan shiru.';

  @override
  String get hissLabel => 'Shashshawa';

  @override
  String get hissHelp =>
      'Yana rage shashshawar kaset mai ɗorewa, kamar yadda ake jin ta a wurinsa mafi shiru. Adadi mai yawa na iya sa muryoyi su yi siriri.';

  @override
  String get whistleLabel => 'Busar layi';

  @override
  String get whistleHelp =>
      'Yana cire busa mai ƙara da layukan hoton kyamarar bidiyo ko talabijin ke zubawa cikin sauti.';

  @override
  String get whistleDetail => 'Cire busar';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Cire busar $frequency Hz';
  }

  @override
  String get pausesLabel => 'Lokutan shiru';

  @override
  String get pausesHelp =>
      'Yana rage hayaniyar da ta rage tsakanin kalmomi da sautuka.';

  @override
  String get pausesDetail => 'Kwantar da lokutan shiru';

  @override
  String get loudnessLabel => 'Ƙarar sauti';

  @override
  String get loudnessHelp =>
      'Daidaita yana kawo bidiyon zuwa ƙarar gama gari da ƙari guda ɗaya tsayayye, kuma yana riƙe bambanci tsakanin sassa masu shiru da masu ƙara. Sassauta kuma yana ɗaga sassa masu shiru ya kuma rage masu ƙara.';

  @override
  String get soundMeasuring => 'Ana auna hayaniya da amon sautin.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Matakin hayaniya $floor dB, ba a sami amo ba.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Matakin hayaniya $floor dB, an sami amon $frequency Hz.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Ba a iya auna sautin ba, don haka rage shashshawa yana ɗaukar matakin hayaniya na $floor dB.';
  }

  @override
  String get presets => 'Preset';

  @override
  String get enhancement => 'Ingantawa';

  @override
  String get choosePreset => 'Zaɓi preset';

  @override
  String get presetSuggested => 'Shawarwari';

  @override
  String presetSuggestedFor(String reason) {
    return 'Shawara ga wannan bidiyon. $reason';
  }

  @override
  String get adjustedByHand => 'An gyara da hannu';

  @override
  String get withFilter => 'Tare da filta';

  @override
  String get backToPreset => 'Koma ga preset';

  @override
  String get savePreset => 'Ajiye preset';

  @override
  String get deletePreset => 'Share preset';

  @override
  String deletePresetQuestion(String name) {
    return 'A share preset ɗin \"$name\"?';
  }

  @override
  String get cancel => 'Soke';

  @override
  String get delete => 'Share';

  @override
  String get save => 'Ajiye';

  @override
  String get overwrite => 'Maye gurbi';

  @override
  String get presetName => 'Suna';

  @override
  String get presetBuiltInError =>
      'Ba za a iya maye gurbin preset ɗin da aka gina a ciki ba.';

  @override
  String presetOverwrites(String name) {
    return 'Zai maye gurbin preset ɗin \"$name\" da aka ajiye.';
  }

  @override
  String get mediumFilm => 'Fim na 8 mm';

  @override
  String get mediumFilm16 => 'Fim na 16 mm';

  @override
  String get mediumVideo8 => 'Video8 da Hi8';

  @override
  String get mediumDigitalCamera => 'Tsohuwar kyamarar dijital';

  @override
  String get mediumRecent => 'Waya ko sabuwar kyamara';

  @override
  String get strengthGentle => 'Sassauƙa';

  @override
  String get strengthBalanced => 'Matsakaici';

  @override
  String get strengthStrong => 'Mai ƙarfi';

  @override
  String get denoiseFast => 'Da sauri';

  @override
  String get denoiseBalanced => 'Matsakaici';

  @override
  String get denoiseBest => 'Mafi kyau';

  @override
  String get denoiseMotion => 'Bin motsi';

  @override
  String get deinterlaceAutomatic => 'Atomatik';

  @override
  String get deinterlaceAlways => 'Koyaushe';

  @override
  String get deinterlaceNever => 'Ba taɓa ba';

  @override
  String get edgesZoom => 'Zuƙowa';

  @override
  String get edgesFill => 'Cike';

  @override
  String get edgesBlack => 'Bar baƙi';

  @override
  String get humOff => 'A kashe';

  @override
  String get humAutomatic => 'Atomatik';

  @override
  String get loudnessOff => 'A kashe';

  @override
  String get loudnessMatch => 'Daidaita';

  @override
  String get loudnessEvenOut => 'Sassauta';

  @override
  String get heightOriginal => 'Na asali';

  @override
  String codecHardware(String codec) {
    return '$codec (hardware)';
  }

  @override
  String get speedFast => 'Da sauri';

  @override
  String get speedBalanced => 'Matsakaici';

  @override
  String get speedSmallest => 'Ƙaramin fayil';

  @override
  String get lookGroupWarm => 'Mai ɗumi';

  @override
  String get lookGroupCool => 'Mai sanyi';

  @override
  String get lookGroupVintage => 'Na dā';

  @override
  String get lookGroupFilm => 'Fim';

  @override
  String get lookGroupBlackAndWhite => 'Baƙi da fari';

  @override
  String get lookGroupCinematic => 'Na sinima';

  @override
  String get lookGroupVivid => 'Mai haske';

  @override
  String get lookGroupCustom => 'Na musamman';

  @override
  String get lookNone => 'Babu';

  @override
  String get lookGoldenHour => 'Golden hour';

  @override
  String get lookSepia => 'Sepia';

  @override
  String get lookSunset => 'Faɗuwar rana';

  @override
  String get lookNordic => 'Nordic';

  @override
  String get lookMoonlight => 'Hasken wata';

  @override
  String get lookArctic => 'Sanyin ƙanƙara';

  @override
  String get lookFaded => 'Dushashshe';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Shekarun 70';

  @override
  String get lookInstant => 'Hoto nan take';

  @override
  String get lookSlideFilm => 'Fim na slide';

  @override
  String get lookNegativeFilm => 'Fim na negative';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'Tsaka-tsaki';

  @override
  String get lookHighContrast => 'Bambanci mai yawa';

  @override
  String get lookSilvery => 'Launin azurfa';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Mai armashi';

  @override
  String get lookCustom => 'Fayil ɗin LUT na musamman';

  @override
  String get progressAnalyzing => 'Ana nazarin motsin kyamara';

  @override
  String get progressMeasuringColors => 'Ana auna launuka';

  @override
  String get progressPreparing => 'Ana shirya firam';

  @override
  String get progressEnhancing => 'Ana ingantawa';

  @override
  String get progressPreview => 'Ana shirya gwajin kallo';

  @override
  String get progressUpscaling => 'Ana ƙara girma';

  @override
  String get measuringMovie => 'Ana auna bidiyon';

  @override
  String get renderingFirstPreview => 'Ana shirya gwajin kallo na farko';

  @override
  String get loadingClip => 'Ana loda guntun bidiyo';

  @override
  String get renderingPreviewClip => 'Ana shirya guntun gwajin kallo';

  @override
  String get play => 'Kunna';

  @override
  String get pause => 'Dakata';

  @override
  String get resume => 'Ci gaba';

  @override
  String get close => 'Rufe';

  @override
  String get original => 'Na asali';

  @override
  String get enhanced => 'Ingantacce';

  @override
  String playPreview(int seconds) {
    return 'Kunna gwajin kallo na sakan $seconds';
  }

  @override
  String get backToStillFrame => 'Koma ga firam a tsaye';

  @override
  String get exportingWholeMovie => 'Ana fitar da dukan bidiyon';

  @override
  String exportingRange(String start, String end) {
    return 'Ana fitar da daga $start zuwa $end';
  }

  @override
  String get startHere => 'Fara a nan';

  @override
  String get endHere => 'Ƙare a nan';

  @override
  String get exportWholeMovie => 'Fitar da dukan bidiyon';

  @override
  String get exportQueue => 'Jerin fitarwa';

  @override
  String get exportQueueHelp =>
      'Fitarwa tana gudana ɗaya bayan ɗaya daga sama. Ja su don canza tsari.';

  @override
  String get clearFinished => 'Share waɗanda suka ƙare';

  @override
  String queueFromInto(String source, String folder) {
    return 'Daga $source zuwa $folder';
  }

  @override
  String get cancelAndRemove => 'Soke da cirewa';

  @override
  String get remove => 'Cire';

  @override
  String timeLeft(String time) {
    return 'Saura $time';
  }

  @override
  String get queueStarting => 'Ana farawa';

  @override
  String queueWaiting(int place, String duration) {
    return 'Ana jira, na $place a layi, bidiyo na $duration';
  }

  @override
  String get statusPaused => 'An dakata';

  @override
  String get statusDone => 'An gama';

  @override
  String get statusFailed => 'Ya kasa';

  @override
  String exportingFile(String file) {
    return 'Ana fitar da $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Ana fitar da $file a bango';
  }

  @override
  String pausedFile(String file) {
    return 'An dakatar da $file';
  }

  @override
  String pausedFileBackground(String file) {
    return 'An dakatar da $file a bango';
  }

  @override
  String get openAnotherMeanwhile => 'Za a iya buɗe wani bidiyo a halin yanzu';

  @override
  String framesPerSecond(String rate) {
    return 'Firam $rate a sakan ɗaya';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ƙarin $count a jerin jira',
      one: 'Ƙarin 1 a jerin jira',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'An ajiye $path';
  }

  @override
  String get revealInFinder => 'Nuna a Finder';

  @override
  String get revealInExplorer => 'Nuna a File Explorer';

  @override
  String get revealInFolder => 'Nuna a foldar';

  @override
  String updateAvailable(String version) {
    return 'Sigar $version ta Open Video Enhancer ta fito.';
  }

  @override
  String get download => 'Sauke';

  @override
  String get fileTypeMovies => 'Bidiyoyi';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'Fitar da $file ya kasa.';
  }

  @override
  String errorOpen(String file) {
    return 'Ba a iya buɗe $file ba.';
  }

  @override
  String errorLut(String file) {
    return 'Ba a iya amfani da $file a matsayin filta ba.';
  }

  @override
  String get errorMeasure => 'Ba a iya auna ɓangaren da aka zaɓa ba.';

  @override
  String get errorPreviewClip => 'Ba a iya shirya guntun gwajin kallo ba.';

  @override
  String get errorPreview => 'Ba a iya shirya gwajin kallo ba.';

  @override
  String get errorOverwriteOriginal =>
      'Zaɓi wani suna. Ba a taɓa maye gurbin bidiyon asali ba.';

  @override
  String errorQueueCollision(String file) {
    return 'Wata fitarwa a jerin jira tana rubutawa zuwa $file tuni. Zaɓi wani suna.';
  }

  @override
  String get reasonDv => 'Fayil ɗin yana ɗauke da bidiyon DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Babu sauti a firam $rate a sakan ɗaya, kamar fim da aka yi wa scan.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Yana tafiya a firam $rate a sakan ɗaya, kamar fim mai sauti.';
  }

  @override
  String get reasonHeadSwitching =>
      'Layukan ƙasa suna yagewa kamar sauya kai na kaset ɗin bidiyo.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Ƙaramin hoto a firam $rate a sakan ɗaya, kamar tsohuwar kyamarar dijital.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Ƙaramin hoto da aka ajiye a matsayin $codec, kamar tsohuwar kyamarar dijital.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Launukan suna da hayaniya kamar na kaset ɗin bidiyo na analog.';

  @override
  String get reasonDvd => 'Fayil ɗin yana ɗauke da bidiyon MPEG-2, kamar DVD.';

  @override
  String reasonSharp(int height) {
    return 'Hoto mai kaifi na layi $height ba tare da alamun kaset ba.';
  }

  @override
  String get reasonStandardDefinition =>
      'Hoto mai daidaitaccen inganci (SD), wanda galibi yana fitowa daga VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Hoto mai daidaitaccen inganci (SD) ba tare da alamun kaset ba, kamar DV.';

  @override
  String get durationUnderMinute => 'ƙasa da minti ɗaya';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'awa $count',
      one: 'awa 1',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minti $count',
      one: 'minti 1',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours da $minutes';
  }
}
