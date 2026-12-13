// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get openMovie => 'వీడియో తెరవండి';

  @override
  String get undoTooltip => 'రద్దు చేయి';

  @override
  String get redoTooltip => 'మళ్లీ చేయి';

  @override
  String get openAnotherMovie => 'మరో వీడియో తెరవండి';

  @override
  String get openAnotherMovieTooltip =>
      'మీరు మరో వీడియోను తెరిచి సెట్ చేస్తున్నప్పుడు ఎగుమతి కొనసాగుతుంది';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, సెకనుకు $frameRate ఫ్రేమ్‌లు';
  }

  @override
  String get addToExportQueue => 'ఎగుమతి వరుసకు జోడించండి';

  @override
  String get exportEnhancedMovie => 'మెరుగుపరచిన వీడియోను ఎగుమతి చేయండి';

  @override
  String get aboutTooltip => 'Open Video Enhancer గురించి';

  @override
  String get language => 'భాష';

  @override
  String get languageSystemDefault => 'సిస్టమ్ డిఫాల్ట్';

  @override
  String exportFileName(String name) {
    return '$name మెరుగుపరచినది';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'MIT లైసెన్స్ కింద ఉచితం, ఓపెన్ సోర్స్. దీనితో వచ్చే టూల్స్‌కు వాటి సొంత లైసెన్స్‌లు ఉన్నాయి, అవి \"$viewLicenses\" కింద ఉన్నాయి.';
  }

  @override
  String aboutMadeBy(String author) {
    return '$author రూపొందించారు';
  }

  @override
  String get aboutWebsite => 'వెబ్‌సైట్';

  @override
  String get aboutSourceCode => 'సోర్స్ కోడ్';

  @override
  String get welcomeTitle => 'వీడియోను ఇక్కడ వదలండి';

  @override
  String get welcomeDescription =>
      'ఫిల్మ్ లేదా VHS ట్రాన్స్‌ఫర్ నుండి ఫోన్ రికార్డింగ్ వరకు, ఏ వీడియో అయినా దాని మాధ్యమపు రూపం కోల్పోకుండా శుభ్రం చేయబడుతుంది.';

  @override
  String get toolsTitle => 'ffmpeg అవసరం';

  @override
  String get toolsBundledFailed =>
      'Open Video Enhancer తో వచ్చే ffmpeg ఈ కంప్యూటర్‌లో ప్రారంభం కాలేదు. బదులుగా మీరు మీ సొంత కాపీని ఇన్‌స్టాల్ చేయవచ్చు.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer తన పనిని ffmpeg తో చేస్తుంది, ఇది ఉచిత, ఓపెన్ సోర్స్ వీడియో టూల్. libvidstab ఉన్న బిల్డ్‌ను ఇన్‌స్టాల్ చేయండి, ఉదాహరణకు ffmpeg.org నుండి, అది ఉన్న ఫోల్డర్‌ను ఎంచుకోండి.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer తన పనిని ffmpeg తో చేస్తుంది, ఇది ఉచిత, ఓపెన్ సోర్స్ వీడియో టూల్. Terminal లో ఇది రన్ చేసి Homebrew తో పూర్తి వెర్షన్‌ను ఇన్‌స్టాల్ చేయండి:';

  @override
  String get toolsPlainFormula =>
      'సాధారణ ffmpeg formula కూడా పనిచేస్తుంది, కానీ సరళమైన స్థిరీకరణతో.';

  @override
  String get toolsCheckAgain => 'మళ్లీ తనిఖీ చేయండి';

  @override
  String get toolsChooseFolder => 'ffmpeg ఉన్న ఫోల్డర్‌ను ఎంచుకోండి';

  @override
  String get navEnhance => 'మెరుగుపరచు';

  @override
  String get navQueue => 'వరుస';

  @override
  String get sectionCleanup => 'శుభ్రపరచడం';

  @override
  String get sectionStabilize => 'స్థిరీకరణ';

  @override
  String get sectionCharacter => 'అసలు స్వభావం';

  @override
  String get sectionDetail => 'వివరాలు';

  @override
  String get sectionColor => 'రంగు';

  @override
  String get sectionFrame => 'అంచులు';

  @override
  String get sectionSound => 'ధ్వని';

  @override
  String get sectionExportFormat => 'ఎగుమతి ఫార్మాట్';

  @override
  String get sectionFilter => 'ఫిల్టర్';

  @override
  String get noiseLabel => 'నాయిస్';

  @override
  String get noiseHelp => 'ఫ్రేమ్ నుండి ఫ్రేమ్‌కు మారే నాయిస్‌ను తొలగిస్తుంది.';

  @override
  String get noiseMethodLabel => 'నాయిస్ పద్ధతి';

  @override
  String get noiseMethodHelp =>
      'వేగవంతం ప్రతి ఫ్రేమ్‌ను ముందటి ఫ్రేమ్ వైపు మృదువుగా చేస్తుంది. సమతుల్యం స్థిరంగా ఉండే పిక్సెల్‌ల సగటును మాత్రమే తీసుకుంటుంది. ఉత్తమం ప్రతి ఫ్రేమ్‌లో ఒకేలాంటి ప్రదేశాలను వెతికే నెమ్మదైన పాస్‌ను జోడిస్తుంది. కదలిక ఆధారిత ఫ్రేమ్ నుండి ఫ్రేమ్‌కు కదలికను అనుసరిస్తుంది, కాబట్టి మసకబారకుండా చాలా ఎక్కువ గ్రెయిన్‌ను తొలగిస్తుంది.';

  @override
  String get motionUnavailableNote =>
      'కదలిక ఆధారిత నాయిస్ తొలగింపుకు యాప్‌తో వచ్చే VapourSynth అవసరం, macOS లో దీనికి macOS 15 లేదా కొత్తది కావాలి. బదులుగా ఉత్తమం ఉపయోగించబడుతుంది.';

  @override
  String get colorNoiseLabel => 'రంగు నాయిస్';

  @override
  String get colorNoiseHelp =>
      'ప్రకాశం వివరాలను తాకకుండా రంగు చుక్కలు, మరకలను మృదువుగా చేస్తుంది.';

  @override
  String get compressionBlocksLabel => 'కంప్రెషన్ బ్లాక్‌లు';

  @override
  String get compressionBlocksHelp =>
      'తక్కువ బిట్‌రేట్ ట్రాన్స్‌ఫర్ వదిలిన బ్లాక్ అంచులను మృదువుగా చేస్తుంది.';

  @override
  String get dustLabel => 'దుమ్ము, గీతలు';

  @override
  String get dustHelp =>
      'ఒకే ఫ్రేమ్‌లో మాత్రమే కనిపించే మచ్చలను సరిచేస్తుంది. వేగంగా కదిలే చిన్న వివరాలను కూడా తొలగించవచ్చు.';

  @override
  String get flickerLabel => 'ఫ్లికర్';

  @override
  String get flickerHelp =>
      'ఫ్రేమ్ నుండి ఫ్రేమ్‌కు హెచ్చుతగ్గులయ్యే ప్రకాశాన్ని సమం చేస్తుంది.';

  @override
  String get flickerDetail => 'ప్రకాశాన్ని సమం చేయండి';

  @override
  String get steadinessLabel => 'స్థిరత్వం';

  @override
  String get steadinessHelp =>
      'కెమెరా వణుకును సరిచేస్తుంది, ఇది నాయిస్ తొలగింపుకు కూడా సహాయపడుతుంది.';

  @override
  String get movingEdgesLabel => 'కదిలే అంచులు';

  @override
  String get movingEdgesHelp =>
      'జూమ్ ఇన్ స్థిరీకరించిన చిత్రం దూరంగా కదిలే అంచులను దాచిపెడుతుంది. నింపు అక్కడ చిత్రాన్ని పునరావృతం చేస్తుంది, నలుపుగా ఉంచు వాటిని చూపిస్తుంది.';

  @override
  String get deshakeNote =>
      'సరళమైన స్థిరీకరణ వాడుకలో ఉంది. మరింత స్థిరమైన రెండు-పాస్ పద్ధతి కోసం libvidstab ఉన్న ffmpeg ను వాడండి, ఉదాహరణకు Homebrew నుండి ffmpeg-full.';

  @override
  String get keepTextureLabel => 'ఆకృతిని ఉంచు';

  @override
  String get keepTextureHelp =>
      'అసలు గ్రెయిన్, నాయిస్‌లో కొంత భాగాన్ని తిరిగి కలుపుతుంది, తద్వారా చిత్రం మైనంలా కనిపించదు.';

  @override
  String get addGrainLabel => 'గ్రెయిన్ జోడించు';

  @override
  String get addGrainHelp =>
      'పూర్తయిన చిత్రంపై ఫిల్మ్ లాంటి సన్నని గ్రెయిన్‌ను వేస్తుంది.';

  @override
  String get cadenceLabel => 'అసలు లయ';

  @override
  String get cadenceHelp =>
      'పునరావృత ఫ్రేమ్‌లను తొలగిస్తుంది, తద్వారా కదలిక వీడియో రికార్డ్ అయిన ఫ్రేమ్ రేట్‌లోనే నడుస్తుంది.';

  @override
  String get cadenceNone => 'పునరావృత ఫ్రేమ్‌లు కనబడలేదు';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: '$cycle ఫ్రేమ్‌లలో ఒకటి పునరావృతం',
      one: '$cycle ఫ్రేమ్‌లో ఒకటి పునరావృతం',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'చిత్రీకరణ వేగం';

  @override
  String get recordedAtHelp =>
      'ఫిల్మ్‌ను చిత్రీకరించిన ఫ్రేమ్ రేటు, 8 mm కి తరచుగా 16 లేదా 18. ఎక్కువ ఫ్రేమ్ రేటుతో స్కాన్ చేసిన ఫిల్మ్ మరీ వేగంగా నడుస్తుంది; ఇది చిత్రాన్ని, ధ్వనిని రికార్డ్ చేసిన వేగానికి తెస్తుంది.';

  @override
  String recordedAtRate(int rate) {
    return 'సెకనుకు $rate ఫ్రేమ్‌లు';
  }

  @override
  String get heightLabel => 'ఎత్తు';

  @override
  String get heightHelp =>
      'ఎగుమతి చేసిన వీడియో ఎత్తు. వెడల్పు చిత్ర ఆకారాన్ని బట్టి నిర్ణయించబడుతుంది.';

  @override
  String get learnedUpscalingLabel => 'AI అప్‌స్కేలింగ్';

  @override
  String get learnedUpscalingHelp =>
      'చిత్రాన్ని పెద్దది చేస్తున్నప్పుడు ఒక న్యూరల్ నెట్‌వర్క్ కళ్లు, జుట్టు, అంచులు వంటి సూక్ష్మ వివరాలను తిరిగి గీస్తుంది, ఇది సాధారణ పెంపుతో ఈ మోతాదులో కలుపబడుతుంది. ఇది నెమ్మదిగా ఉంటుంది, వీడియో నిడివికి సుమారు నాలుగు రెట్లు లేదా అంతకంటే ఎక్కువ సమయం పడుతుంది. సుమారు 50 ఉత్తమం.';

  @override
  String get upscalingNoGpuNote =>
      'ఈ కంప్యూటర్ గ్రాఫిక్స్ ప్రాసెసర్‌పై AI అప్‌స్కేలింగ్ రన్ కాలేదు, కాబట్టి సాధారణ పెంపు ఉపయోగించబడుతుంది.';

  @override
  String get upscalingMissingNote =>
      'AI అప్‌స్కేలింగ్‌కు యాప్‌తో వచ్చే Real-ESRGAN అవసరం, కాబట్టి సాధారణ పెంపు ఉపయోగించబడుతుంది.';

  @override
  String get upscalingNoEnlargementNote =>
      'ఎంచుకున్న ఎత్తు చిత్రాన్ని పెద్దది చేయదు, కాబట్టి AI అప్‌స్కేలింగ్ ఏమీ చేయదు. పెద్ద ఎత్తును ఎంచుకోండి.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'మొత్తం వీడియోకు సుమారు $duration పడుతుంది, సెకనుకు సుమారు $rate ఫ్రేమ్‌ల వేగంతో $frames ఫ్రేమ్‌లు.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'ఎంచుకున్న భాగానికి సుమారు $duration పడుతుంది, సెకనుకు సుమారు $rate ఫ్రేమ్‌ల వేగంతో $frames ఫ్రేమ్‌లు.';
  }

  @override
  String get clarityLabel => 'స్పష్టత';

  @override
  String get clarityHelp => 'పక్కపక్క ప్రాంతాల మధ్య కాంట్రాస్ట్‌ను పెంచుతుంది.';

  @override
  String get sharpenLabel => 'పదును';

  @override
  String get sharpenHelp => 'స్కేలింగ్ తర్వాత సూక్ష్మ అంచులకు పదును పెడుతుంది.';

  @override
  String get restoreColorsLabel => 'రంగుల పునరుద్ధరణ';

  @override
  String get restoreColorsHelp =>
      'ప్రతి షాట్‌ను కొలిచి దాని రంగు ఛాయను తొలగిస్తుంది, టోన్‌ల పరిధిని పునరుద్ధరిస్తుంది, వెలిసిన లేదా రంగు పట్టిన ఫిల్మ్ కోసం.';

  @override
  String get whiteBalanceLabel => 'వైట్ బ్యాలెన్స్';

  @override
  String get whiteBalanceHelp =>
      'దృశ్యం వారీగా రంగు ఛాయను తటస్థం వైపు తెస్తుంది.';

  @override
  String get levelsLabel => 'స్థాయిలు';

  @override
  String get levelsHelp => 'వెలిసిన నలుపు, తెలుపులను తిరిగి విస్తరిస్తుంది.';

  @override
  String get warmthLabel => 'వెచ్చదనం';

  @override
  String get brightnessLabel => 'ప్రకాశం';

  @override
  String get contrastLabel => 'కాంట్రాస్ట్';

  @override
  String get saturationLabel => 'సాచ్యురేషన్';

  @override
  String get midtonesLabel => 'మిడ్‌టోన్‌లు';

  @override
  String get midtonesHelp =>
      'ప్రకాశ పరిధి మధ్య భాగాన్ని పెంచుతుంది లేదా తగ్గిస్తుంది.';

  @override
  String get blackBordersLabel => 'నల్ల అంచులు';

  @override
  String get blackBordersHelp => 'చిత్రం ఉన్న ప్రాంతానికి క్రాప్ చేస్తుంది.';

  @override
  String get blackBordersNone => 'అంచులు కనబడలేదు';

  @override
  String blackBordersFound(int width, int height) {
    return 'చిత్రం $width x $height';
  }

  @override
  String get rotateLabel => 'తిప్పు';

  @override
  String get rotateHelp =>
      'తప్పు దిశలో చిత్రీకరించిన లేదా స్కాన్ చేసిన చిత్రాన్ని తిప్పుతుంది. నల్ల అంచులు, కత్తిరింపులు తిప్పిన చిత్రాన్ని అనుసరిస్తాయి.';

  @override
  String get rotateNone => 'ఏదీ లేదు';

  @override
  String get rotateClockwise => 'సవ్యదిశలో 90°';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => 'అపసవ్యదిశలో 90°';

  @override
  String get mirrorLabel => 'అద్దం';

  @override
  String get mirrorHelp =>
      'తప్పు వైపు నుంచి స్కాన్ చేసిన ఫిల్మ్ కోసం, చిత్రాన్ని ఎడమ నుంచి కుడికి తిప్పుతుంది.';

  @override
  String get mirrorDetail => 'ఎడమ, కుడి మార్చు';

  @override
  String get aspectLabel => 'ఆకారం';

  @override
  String get aspectHelp =>
      'పూర్తి ఫ్రేమ్ చూపబడే ఆకారం. 4:3 అని గుర్తించిన వైడ్‌స్క్రీన్ DV, DVD లలో లాగా మనుషులు మరీ సన్నగా లేదా వెడల్పుగా కనిపిస్తే దీన్ని మార్చండి.';

  @override
  String get asStored => 'భద్రపరిచినట్లే';

  @override
  String get trimTopLabel => 'పైన కత్తిరించు';

  @override
  String get trimBottomLabel => 'కింద కత్తిరించు';

  @override
  String get trimBottomHelp =>
      'టేప్ అడుగున మినుకుమనే గీతను లేదా తదుపరి ఫిల్మ్ ఫ్రేమ్ అంచును దాచిపెడుతుంది.';

  @override
  String get trimLeftLabel => 'ఎడమ కత్తిరించు';

  @override
  String get trimRightLabel => 'కుడి కత్తిరించు';

  @override
  String get deinterlaceLabel => 'డీఇంటర్‌లేస్';

  @override
  String get deinterlaceHelp =>
      'ఇంటర్‌లేస్డ్ వీడియో యొక్క రెండు ఫీల్డ్‌లను పూర్తి ఫ్రేమ్‌లుగా మారుస్తుంది, దీనివల్ల వీడియో యొక్క సజావైన కదలిక నిలుస్తుంది.';

  @override
  String get deinterlaceAutomaticOn => 'ఆటోమేటిక్ (ఆన్)';

  @override
  String get deinterlaceAutomaticOff => 'ఆటోమేటిక్ (ఆఫ్)';

  @override
  String get formatLabel => 'ఫార్మాట్';

  @override
  String get qualityLabel => 'నాణ్యత';

  @override
  String get qualityHelp =>
      'ఎక్కువ నాణ్యత ఎక్కువ గ్రెయిన్‌ను ఉంచుతుంది, ఫైల్‌లు పెద్దవి అవుతాయి.';

  @override
  String get encodingLabel => 'ఎన్‌కోడింగ్';

  @override
  String get filterLabel => 'ఫిల్టర్';

  @override
  String get filterHelp =>
      'పూర్తయిన చిత్రానికి ఒక లుక్ ఇస్తుంది. ఇది మిగతా అన్ని సెట్టింగ్‌ల తర్వాత వర్తిస్తుంది, ప్రివ్యూలో కనిపిస్తుంది.';

  @override
  String get filterStrengthLabel => 'తీవ్రత';

  @override
  String get filterStrengthHelp => 'ఫిల్టర్ ఎంత బలంగా వర్తిస్తుంది.';

  @override
  String get lutNoFile => 'ఫైల్ ఏదీ ఎంచుకోలేదు.';

  @override
  String get lutChooseFile => 'ఫైల్ ఎంచుకోండి';

  @override
  String get lutChangeFile => 'ఫైల్ మార్చండి';

  @override
  String get soundNone =>
      'ఈ వీడియోలో ధ్వని లేదు, కాబట్టి శుభ్రం చేయడానికి ఏమీ లేదు.';

  @override
  String get channelsLabel => 'ఛానెల్‌లు';

  @override
  String get channelsHelp =>
      'మరో ఛానెల్ నిశ్శబ్దంగా ఉన్నా, హమ్ లేదా చిటపట ఉన్నా ఒక ఛానెల్‌ను రెండు వైపులా వాడుతుంది, లేదా రెండింటినీ ఒకటిగా కలుపుతుంది.';

  @override
  String get channelsAsRecorded => 'రికార్డ్ చేసినట్లే';

  @override
  String get channelsLeft => 'ఎడమ మాత్రమే';

  @override
  String get channelsRight => 'కుడి మాత్రమే';

  @override
  String get channelsMix => 'రెండూ కలుపు';

  @override
  String get rumbleLabel => 'గురగుర';

  @override
  String get rumbleHelp =>
      'గాలి, చేతి కదలికలు, మోటార్ల వల్ల వచ్చే లోతైన గురగురను తొలగిస్తుంది.';

  @override
  String get rumbleDetail => 'గురగుర తొలగించు';

  @override
  String get humLabel => 'విద్యుత్ హమ్';

  @override
  String get humHelp =>
      'విద్యుత్ గ్రిడ్ హమ్‌ను, దాని ఓవర్‌టోన్‌లను తొలగిస్తుంది. ఆటోమేటిక్ విరామాలలో 50 Hz లేదా 60 Hz హమ్ కోసం వింటుంది.';

  @override
  String get hissLabel => 'హిస్';

  @override
  String get hissHelp =>
      'టేప్ యొక్క స్థిరమైన హిస్‌ను తగ్గిస్తుంది, దాని నిశ్శబ్ద భాగంలో వినిపించినట్లు. ఎక్కువ మోతాదులు గొంతులను సన్నగా వినిపించేలా చేయవచ్చు.';

  @override
  String get whistleLabel => 'లైన్ ఈల';

  @override
  String get whistleHelp =>
      'వీడియో కెమెరా లేదా టీవీ చిత్ర గీతలు ధ్వనిలోకి లీక్ చేసే ఎక్కువ పిచ్ ఈలను తొలగిస్తుంది.';

  @override
  String get whistleDetail => 'ఈలను తొలగించు';

  @override
  String whistleDetailFrequency(String frequency) {
    return '$frequency Hz ఈలను తొలగించు';
  }

  @override
  String get pausesLabel => 'విరామాలు';

  @override
  String get pausesHelp => 'పదాలు, శబ్దాల మధ్య మిగిలిన నాయిస్‌ను తగ్గిస్తుంది.';

  @override
  String get pausesDetail => 'విరామాలను నిశ్శబ్దం చేయి';

  @override
  String get loudnessLabel => 'శబ్ద స్థాయి';

  @override
  String get loudnessHelp =>
      'సరిపోల్చు ఒకే స్థిర గెయిన్‌తో వీడియోను సాధారణ వాల్యూమ్‌కు తెస్తుంది, నిశ్శబ్ద, బిగ్గర భాగాల మధ్య తేడాను ఉంచుతుంది. సమం చేయి నిశ్శబ్ద భాగాలను పెంచి, బిగ్గర భాగాలను తగ్గిస్తుంది కూడా.';

  @override
  String get soundMeasuring => 'ధ్వనిలోని నాయిస్, హమ్‌ను కొలుస్తోంది.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'నాయిస్ ఫ్లోర్ $floor dB, హమ్ కనబడలేదు.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'నాయిస్ ఫ్లోర్ $floor dB, $frequency Hz హమ్ కనబడింది.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'ధ్వనిని కొలవలేకపోయాం, కాబట్టి హిస్ తగ్గింపు $floor dB నాయిస్ ఫ్లోర్‌ను ఊహిస్తుంది.';
  }

  @override
  String get presets => 'ప్రీసెట్‌లు';

  @override
  String get enhancement => 'మెరుగుదల';

  @override
  String get choosePreset => 'ప్రీసెట్ ఎంచుకోండి';

  @override
  String get presetSuggested => 'సూచించబడింది';

  @override
  String presetSuggestedFor(String reason) {
    return 'ఈ వీడియోకు సూచించబడింది. $reason';
  }

  @override
  String get adjustedByHand => 'చేతితో సవరించబడింది';

  @override
  String get withFilter => 'ఫిల్టర్‌తో';

  @override
  String get backToPreset => 'ప్రీసెట్‌కు తిరిగి';

  @override
  String get savePreset => 'ప్రీసెట్ సేవ్ చేయండి';

  @override
  String get deletePreset => 'ప్రీసెట్ తొలగించండి';

  @override
  String deletePresetQuestion(String name) {
    return '\"$name\" ప్రీసెట్‌ను తొలగించాలా?';
  }

  @override
  String get cancel => 'రద్దు చేయి';

  @override
  String get delete => 'తొలగించు';

  @override
  String get save => 'సేవ్ చేయి';

  @override
  String get overwrite => 'ఓవర్‌రైట్ చేయి';

  @override
  String get presetName => 'పేరు';

  @override
  String get presetBuiltInError =>
      'అంతర్నిర్మిత ప్రీసెట్‌లను ఓవర్‌రైట్ చేయలేరు.';

  @override
  String presetOverwrites(String name) {
    return 'మీ \"$name\" ప్రీసెట్‌ను ఓవర్‌రైట్ చేస్తుంది.';
  }

  @override
  String get mediumFilm => '8 mm ఫిల్మ్';

  @override
  String get mediumFilm16 => '16 mm ఫిల్మ్';

  @override
  String get mediumVideo8 => 'Video8, Hi8';

  @override
  String get mediumDigitalCamera => 'పాత డిజిటల్ కెమెరా';

  @override
  String get mediumRecent => 'ఫోన్ లేదా కొత్త కెమెరా';

  @override
  String get strengthGentle => 'సున్నితం';

  @override
  String get strengthBalanced => 'సమతుల్యం';

  @override
  String get strengthStrong => 'తీవ్రం';

  @override
  String get denoiseFast => 'వేగవంతం';

  @override
  String get denoiseBalanced => 'సమతుల్యం';

  @override
  String get denoiseBest => 'ఉత్తమం';

  @override
  String get denoiseMotion => 'కదలిక ఆధారిత';

  @override
  String get deinterlaceAutomatic => 'ఆటోమేటిక్';

  @override
  String get deinterlaceAlways => 'ఎల్లప్పుడూ';

  @override
  String get deinterlaceNever => 'ఎప్పుడూ వద్దు';

  @override
  String get edgesZoom => 'జూమ్ ఇన్';

  @override
  String get edgesFill => 'నింపు';

  @override
  String get edgesBlack => 'నలుపుగా ఉంచు';

  @override
  String get humOff => 'ఆఫ్';

  @override
  String get humAutomatic => 'ఆటోమేటిక్';

  @override
  String get loudnessOff => 'ఆఫ్';

  @override
  String get loudnessMatch => 'సరిపోల్చు';

  @override
  String get loudnessEvenOut => 'సమం చేయి';

  @override
  String get heightOriginal => 'అసలు';

  @override
  String codecHardware(String codec) {
    return '$codec (హార్డ్‌వేర్)';
  }

  @override
  String get speedFast => 'వేగవంతం';

  @override
  String get speedBalanced => 'సమతుల్యం';

  @override
  String get speedSmallest => 'అతి చిన్న ఫైల్';

  @override
  String get lookGroupWarm => 'వెచ్చని';

  @override
  String get lookGroupCool => 'చల్లని';

  @override
  String get lookGroupVintage => 'వింటేజ్';

  @override
  String get lookGroupFilm => 'ఫిల్మ్';

  @override
  String get lookGroupBlackAndWhite => 'నలుపు తెలుపు';

  @override
  String get lookGroupCinematic => 'సినిమాటిక్';

  @override
  String get lookGroupVivid => 'కళకళలాడే';

  @override
  String get lookGroupCustom => 'అనుకూలం';

  @override
  String get lookNone => 'ఏదీ లేదు';

  @override
  String get lookGoldenHour => 'గోల్డెన్ అవర్';

  @override
  String get lookSepia => 'సెపియా';

  @override
  String get lookSunset => 'సూర్యాస్తమయం';

  @override
  String get lookNordic => 'నార్డిక్';

  @override
  String get lookMoonlight => 'వెన్నెల';

  @override
  String get lookArctic => 'ఆర్కిటిక్';

  @override
  String get lookFaded => 'వెలిసిన';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'డెబ్బైల నాటి';

  @override
  String get lookInstant => 'ఇన్‌స్టంట్ ఫోటో';

  @override
  String get lookSlideFilm => 'స్లైడ్ ఫిల్మ్';

  @override
  String get lookNegativeFilm => 'నెగటివ్ ఫిల్మ్';

  @override
  String get lookCrossProcessed => 'క్రాస్-ప్రాసెస్డ్';

  @override
  String get lookNeutral => 'తటస్థం';

  @override
  String get lookHighContrast => 'అధిక కాంట్రాస్ట్';

  @override
  String get lookSilvery => 'వెండి ఛాయ';

  @override
  String get lookNoir => 'నోయర్';

  @override
  String get lookTealOrange => 'టీల్ అండ్ ఆరెంజ్';

  @override
  String get lookBleachBypass => 'బ్లీచ్ బైపాస్';

  @override
  String get lookPunchy => 'ఘాటైన';

  @override
  String get lookCustom => 'మీ సొంత LUT ఫైల్';

  @override
  String get progressAnalyzing => 'కెమెరా కదలికను విశ్లేషిస్తోంది';

  @override
  String get progressMeasuringColors => 'రంగులను కొలుస్తోంది';

  @override
  String get progressPreparing => 'ఫ్రేమ్‌లను సిద్ధం చేస్తోంది';

  @override
  String get progressEnhancing => 'మెరుగుపరుస్తోంది';

  @override
  String get progressPreview => 'ప్రివ్యూను రెండర్ చేస్తోంది';

  @override
  String get progressUpscaling => 'అప్‌స్కేల్ చేస్తోంది';

  @override
  String get measuringMovie => 'వీడియోను కొలుస్తోంది';

  @override
  String get renderingFirstPreview => 'మొదటి ప్రివ్యూను రెండర్ చేస్తోంది';

  @override
  String get loadingClip => 'క్లిప్‌ను లోడ్ చేస్తోంది';

  @override
  String get renderingPreviewClip => 'ప్రివ్యూ క్లిప్‌ను రెండర్ చేస్తోంది';

  @override
  String get play => 'ప్లే';

  @override
  String get pause => 'పాజ్';

  @override
  String get resume => 'కొనసాగించు';

  @override
  String get close => 'మూసివేయి';

  @override
  String get original => 'అసలు';

  @override
  String get enhanced => 'మెరుగుపరచినది';

  @override
  String playPreview(int seconds) {
    return '$seconds సెకన్ల ప్రివ్యూ ప్లే చేయి';
  }

  @override
  String get backToStillFrame => 'స్థిర ఫ్రేమ్‌కు తిరిగి';

  @override
  String get exportingWholeMovie => 'మొత్తం వీడియోను ఎగుమతి చేస్తోంది';

  @override
  String exportingRange(String start, String end) {
    return '$start నుండి $end వరకు ఎగుమతి చేస్తోంది';
  }

  @override
  String get startHere => 'ఇక్కడ ప్రారంభం';

  @override
  String get endHere => 'ఇక్కడ ముగింపు';

  @override
  String get exportWholeMovie => 'మొత్తం వీడియోను ఎగుమతి చేయి';

  @override
  String get exportQueue => 'ఎగుమతి వరుస';

  @override
  String get exportQueueHelp =>
      'ఎగుమతులు పై నుండి ఒక్కొక్కటిగా నడుస్తాయి. క్రమం మార్చడానికి వాటిని లాగండి.';

  @override
  String get clearFinished => 'పూర్తయినవి తొలగించు';

  @override
  String queueFromInto(String source, String folder) {
    return '$source నుండి $folder లోకి';
  }

  @override
  String get cancelAndRemove => 'రద్దు చేసి తొలగించు';

  @override
  String get remove => 'తొలగించు';

  @override
  String timeLeft(String time) {
    return '$time మిగిలి ఉంది';
  }

  @override
  String get queueStarting => 'ప్రారంభమవుతోంది';

  @override
  String queueWaiting(int place, String duration) {
    return 'వేచి ఉంది, వరుసలో $placeవ స్థానం, $duration వీడియో';
  }

  @override
  String get statusPaused => 'పాజ్ చేయబడింది';

  @override
  String get statusDone => 'పూర్తయింది';

  @override
  String get statusFailed => 'విఫలమైంది';

  @override
  String exportingFile(String file) {
    return '$file ఎగుమతి అవుతోంది';
  }

  @override
  String exportingFileBackground(String file) {
    return '$file నేపథ్యంలో ఎగుమతి అవుతోంది';
  }

  @override
  String pausedFile(String file) {
    return '$file పాజ్ చేయబడింది';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file నేపథ్యంలో పాజ్ చేయబడింది';
  }

  @override
  String get openAnotherMeanwhile => 'ఈలోగా మీరు మరో వీడియోను తెరవవచ్చు';

  @override
  String framesPerSecond(String rate) {
    return 'సెకనుకు $rate ఫ్రేమ్‌లు';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'వరుసలో మరో $count',
      one: 'వరుసలో మరో 1',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path సేవ్ చేయబడింది';
  }

  @override
  String get revealInFinder => 'Finder లో చూపించు';

  @override
  String get revealInExplorer => 'ఫైల్ ఎక్స్‌ప్లోరర్‌లో చూపించు';

  @override
  String get revealInFolder => 'ఫోల్డర్‌లో చూపించు';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer వెర్షన్ $version అందుబాటులో ఉంది.';
  }

  @override
  String get download => 'డౌన్‌లోడ్ చేయి';

  @override
  String get fileTypeMovies => 'వీడియోలు';

  @override
  String get fileTypeLuts => '3D LUT లు';

  @override
  String errorExportFailed(String file) {
    return '$file ఎగుమతి విఫలమైంది.';
  }

  @override
  String errorOpen(String file) {
    return '$file ను తెరవలేకపోయాం.';
  }

  @override
  String errorLut(String file) {
    return '$file ను ఫిల్టర్‌గా ఉపయోగించలేకపోయాం.';
  }

  @override
  String get errorMeasure => 'ఎంచుకున్న భాగాన్ని కొలవలేకపోయాం.';

  @override
  String get errorPreviewClip => 'ప్రివ్యూ క్లిప్‌ను రెండర్ చేయలేకపోయాం.';

  @override
  String get errorPreview => 'ప్రివ్యూను రెండర్ చేయలేకపోయాం.';

  @override
  String get errorOverwriteOriginal =>
      'మరో పేరు ఎంచుకోండి. అసలు వీడియో ఎప్పుడూ ఓవర్‌రైట్ చేయబడదు.';

  @override
  String errorQueueCollision(String file) {
    return 'వరుసలోని మరో ఎగుమతి ఇప్పటికే $file కు రాస్తోంది. మరో పేరు ఎంచుకోండి.';
  }

  @override
  String get reasonDv => 'ఫైల్‌లో DV వీడియో ఉంది.';

  @override
  String reasonSilentFilm(int rate) {
    return 'సెకనుకు $rate ఫ్రేమ్‌ల వద్ద ధ్వని లేదు, ఫిల్మ్ స్కాన్ లాగా.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'సెకనుకు $rate ఫ్రేమ్‌ల వద్ద నడుస్తుంది, సౌండ్ ఫిల్మ్ లాగా.';
  }

  @override
  String get reasonHeadSwitching =>
      'అడుగు వరుసలు వీడియో టేప్ హెడ్ స్విచింగ్ లాగా చిరిగిపోతాయి.';

  @override
  String reasonSlowCamera(int rate) {
    return 'సెకనుకు $rate ఫ్రేమ్‌ల వద్ద చిన్న చిత్రం, పాత డిజిటల్ కెమెరా లాగా.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return '$codec గా నిల్వ చేసిన చిన్న చిత్రం, పాత డిజిటల్ కెమెరా లాగా.';
  }

  @override
  String get reasonTapeColorNoise =>
      'రంగుల్లో అనలాగ్ వీడియో టేప్ అంత నాయిస్ ఉంది.';

  @override
  String get reasonDvd => 'ఫైల్‌లో MPEG-2 వీడియో ఉంది, DVD లాగా.';

  @override
  String reasonSharp(int height) {
    return 'టేప్ ఆనవాళ్లు లేని $height లైన్ల పదునైన చిత్రం.';
  }

  @override
  String get reasonStandardDefinition =>
      'స్టాండర్డ్ డెఫినిషన్ చిత్రం, ఇది చాలాసార్లు VHS నుండి వస్తుంది.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'టేప్ ఆనవాళ్లు లేని స్టాండర్డ్ డెఫినిషన్ చిత్రం, DV లాగా.';

  @override
  String get durationUnderMinute => 'ఒక నిమిషం కంటే తక్కువ';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count గంటలు',
      one: '1 గంట',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count నిమిషాలు',
      one: '1 నిమిషం',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
