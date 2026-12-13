// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get openMovie => 'ویڈیو کھولیں';

  @override
  String get undoTooltip => 'کالعدم کریں';

  @override
  String get redoTooltip => 'دوبارہ کریں';

  @override
  String get openAnotherMovie => 'دوسری ویڈیو کھولیں';

  @override
  String get openAnotherMovieTooltip =>
      'جب آپ دوسری ویڈیو کھول کر سیٹ کرتے ہیں تب بھی برآمد جاری رہتی ہے';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width × $height، $frameRate فریم فی سیکنڈ';
  }

  @override
  String get addToExportQueue => 'برآمد کی قطار میں شامل کریں';

  @override
  String get exportEnhancedMovie => 'بہتر ویڈیو برآمد کریں';

  @override
  String get aboutTooltip => 'Open Video Enhancer کے بارے میں';

  @override
  String get language => 'زبان';

  @override
  String get languageSystemDefault => 'سسٹم ڈیفالٹ';

  @override
  String exportFileName(String name) {
    return '$name بہتر';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'MIT لائسنس کے تحت مفت اور اوپن سورس۔ ساتھ آنے والے ٹولز کے اپنے لائسنس ہیں، جو \"$viewLicenses\" میں درج ہیں۔';
  }

  @override
  String aboutMadeBy(String author) {
    return '$author کی تخلیق';
  }

  @override
  String get aboutWebsite => 'ویب سائٹ';

  @override
  String get aboutSourceCode => 'سورس کوڈ';

  @override
  String get welcomeTitle => 'ویڈیو یہاں چھوڑیں';

  @override
  String get welcomeDescription =>
      'فلم یا VHS سے منتقل کی گئی ویڈیو ہو یا فون کی ریکارڈنگ، ہر ویڈیو کو اس کے میڈیم کا انداز کھوئے بغیر صاف کیا جاتا ہے۔';

  @override
  String get toolsTitle => 'ffmpeg درکار ہے';

  @override
  String get toolsBundledFailed =>
      'Open Video Enhancer کے ساتھ آنے والا ffmpeg اس کمپیوٹر پر شروع نہیں ہو سکا۔ آپ اس کی جگہ اپنی کاپی انسٹال کر سکتے ہیں۔';

  @override
  String get toolsInstall =>
      'Open Video Enhancer اپنا کام ffmpeg سے کرتا ہے، جو ایک مفت اور اوپن سورس ویڈیو ٹول ہے۔ libvidstab والا کوئی بلڈ انسٹال کریں، مثلاً ffmpeg.org سے، اور وہ فولڈر منتخب کریں جس میں یہ موجود ہے۔';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer اپنا کام ffmpeg سے کرتا ہے، جو ایک مفت اور اوپن سورس ویڈیو ٹول ہے۔ Terminal میں یہ چلا کر Homebrew سے مکمل ورژن انسٹال کریں:';

  @override
  String get toolsPlainFormula =>
      'سادہ ffmpeg فارمولا بھی کام کرتا ہے، لیکن اس میں استحکام سادہ ہوتا ہے۔';

  @override
  String get toolsCheckAgain => 'دوبارہ چیک کریں';

  @override
  String get toolsChooseFolder => 'ffmpeg والا فولڈر منتخب کریں';

  @override
  String get navEnhance => 'بہتر کریں';

  @override
  String get navQueue => 'قطار';

  @override
  String get sectionCleanup => 'صفائی';

  @override
  String get sectionStabilize => 'استحکام';

  @override
  String get sectionCharacter => 'اصل انداز';

  @override
  String get sectionDetail => 'تفصیل';

  @override
  String get sectionColor => 'رنگ';

  @override
  String get sectionFrame => 'کنارے';

  @override
  String get sectionSound => 'آواز';

  @override
  String get sectionExportFormat => 'برآمد کا فارمیٹ';

  @override
  String get sectionFilter => 'فلٹر';

  @override
  String get noiseLabel => 'نوائز';

  @override
  String get noiseHelp => 'ہر فریم میں بدلنے والا نوائز ہٹاتا ہے۔';

  @override
  String get noiseMethodLabel => 'نوائز کا طریقہ';

  @override
  String get noiseMethodHelp =>
      'تیز ہر فریم کو پچھلے فریم کی طرف ہموار کرتا ہے۔ متوازن صرف ساکن رہنے والے پکسلز کی اوسط لیتا ہے۔ بہترین ایک سست مرحلہ شامل کرتا ہے جو ہر فریم کے اندر ملتے جلتے حصے ڈھونڈتا ہے۔ موشن کمپنسیٹڈ فریم بہ فریم حرکت کا پیچھا کرتا ہے، اس لیے دھندلاہٹ کے بغیر کہیں زیادہ گرین ہٹاتا ہے۔';

  @override
  String get motionUnavailableNote =>
      'موشن کمپنسیٹڈ نوائز ہٹانے کے لیے ایپ کے ساتھ آنے والا VapourSynth درکار ہے، جس کے لیے macOS پر macOS 15 یا نیا ورژن چاہیے۔ اس کی جگہ بہترین استعمال ہو رہا ہے۔';

  @override
  String get colorNoiseLabel => 'رنگین نوائز';

  @override
  String get colorNoiseHelp =>
      'روشنی کی تفصیل کو چھیڑے بغیر رنگین دھبوں اور پھیلاؤ کو ہموار کرتا ہے۔';

  @override
  String get compressionBlocksLabel => 'کمپریشن بلاکس';

  @override
  String get compressionBlocksHelp =>
      'کم بٹ ریٹ والی منتقلی سے بنے بلاکس کے کناروں کو نرم کرتا ہے۔';

  @override
  String get dustLabel => 'گرد اور خراشیں';

  @override
  String get dustHelp =>
      'صرف ایک فریم پر نظر آنے والے دھبے ٹھیک کرتا ہے۔ تیزی سے حرکت کرنے والی چھوٹی تفصیلات بھی ہٹ سکتی ہیں۔';

  @override
  String get flickerLabel => 'جھلملاہٹ';

  @override
  String get flickerHelp => 'فریم بہ فریم گھٹتی بڑھتی روشنی کو یکساں کرتا ہے۔';

  @override
  String get flickerDetail => 'روشنی یکساں کریں';

  @override
  String get steadinessLabel => 'ٹھہراؤ';

  @override
  String get steadinessHelp =>
      'کیمرے کی لرزش کو ہموار کرتا ہے، جس سے نوائز ہٹانے میں بھی مدد ملتی ہے۔';

  @override
  String get movingEdgesLabel => 'حرکت کرتے کنارے';

  @override
  String get movingEdgesHelp =>
      'زوم ان ان کناروں کو چھپاتا ہے جن سے مستحکم تصویر ہٹ جاتی ہے۔ بھریں وہاں تصویر کو دہراتا ہے اور سیاہ چھوڑیں انہیں دکھاتا ہے۔';

  @override
  String get deshakeNote =>
      'سادہ استحکام استعمال ہو رہا ہے۔ زیادہ مستحکم دو مرحلوں والے طریقے کے لیے libvidstab والا ffmpeg استعمال کریں، جیسے Homebrew سے ffmpeg-full۔';

  @override
  String get keepTextureLabel => 'ٹیکسچر رکھیں';

  @override
  String get keepTextureHelp =>
      'اصل گرین اور نوائز کا کچھ حصہ واپس ملاتا ہے تاکہ تصویر موم جیسی نہ لگے۔';

  @override
  String get addGrainLabel => 'گرین شامل کریں';

  @override
  String get addGrainHelp => 'تیار تصویر پر فلم جیسا باریک گرین ڈالتا ہے۔';

  @override
  String get cadenceLabel => 'اصل کیڈنس';

  @override
  String get cadenceHelp =>
      'دہرائے گئے فریم ہٹاتا ہے تاکہ حرکت اسی فریم ریٹ پر چلے جس پر ویڈیو ریکارڈ ہوئی تھی۔';

  @override
  String get cadenceNone => 'کوئی دہرایا گیا فریم نہیں ملا';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'ہر $cycle فریمز میں سے ایک دہرایا گیا ہے',
      one: 'ہر $cycle فریم میں سے ایک دہرایا گیا ہے',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'عکس بندی کی رفتار';

  @override
  String get recordedAtHelp =>
      'وہ فریم ریٹ جس پر فلم بنائی گئی، 8 mm کے لیے اکثر 16 یا 18۔ زیادہ فریم ریٹ پر اسکین کی گئی فلم بہت تیز چلتی ہے؛ یہ تصویر اور آواز کو ان کی ریکارڈنگ کی رفتار پر واپس لاتا ہے۔';

  @override
  String recordedAtRate(int rate) {
    return '$rate فریم فی سیکنڈ';
  }

  @override
  String get heightLabel => 'اونچائی';

  @override
  String get heightHelp =>
      'برآمد شدہ ویڈیو کی اونچائی۔ چوڑائی تصویر کی شکل سے طے ہوتی ہے۔';

  @override
  String get learnedUpscalingLabel => 'AI اپ اسکیلنگ';

  @override
  String get learnedUpscalingHelp =>
      'تصویر بڑی کرتے وقت ایک نیورل نیٹ ورک آنکھوں، بالوں اور کناروں جیسی باریک تفصیلات دوبارہ بناتا ہے، اور اسے اس مقدار میں عام طریقے سے بڑا کرنے کے ساتھ ملایا جاتا ہے۔ یہ سست ہے، ویڈیو کے دورانیے سے تقریباً چار گنا یا اس سے زیادہ وقت لیتا ہے۔ تقریباً 50 پر بہترین۔';

  @override
  String get upscalingNoGpuNote =>
      'AI اپ اسکیلنگ اس کمپیوٹر کے گرافکس پروسیسر پر نہیں چل سکی، اس لیے عام طریقے سے بڑا کیا جا رہا ہے۔';

  @override
  String get upscalingMissingNote =>
      'AI اپ اسکیلنگ کے لیے ایپ کے ساتھ آنے والا Real-ESRGAN درکار ہے، اس لیے عام طریقے سے بڑا کیا جا رہا ہے۔';

  @override
  String get upscalingNoEnlargementNote =>
      'منتخب اونچائی تصویر کو بڑا نہیں کرتی، اس لیے AI اپ اسکیلنگ کا کوئی اثر نہیں ہوتا۔ زیادہ اونچائی منتخب کریں۔';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'پوری ویڈیو کے لیے تقریباً $duration لگیں گے، $frames فریمز، تقریباً $rate فریم فی سیکنڈ۔';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'منتخب حصے کے لیے تقریباً $duration لگیں گے، $frames فریمز، تقریباً $rate فریم فی سیکنڈ۔';
  }

  @override
  String get clarityLabel => 'وضاحت';

  @override
  String get clarityHelp => 'آس پاس کے حصوں کے درمیان کنٹراسٹ بڑھاتا ہے۔';

  @override
  String get sharpenLabel => 'شارپن';

  @override
  String get sharpenHelp => 'اسکیل کرنے کے بعد باریک کناروں کو تیز کرتا ہے۔';

  @override
  String get restoreColorsLabel => 'رنگ بحال کریں';

  @override
  String get restoreColorsHelp =>
      'ہر شاٹ کو ناپ کر اس کی رنگت ہٹاتا ہے اور ٹونز کی رینج بحال کرتا ہے، پھیکی یا رنگت زدہ فلم کے لیے۔';

  @override
  String get whiteBalanceLabel => 'وائٹ بیلنس';

  @override
  String get whiteBalanceHelp => 'ہر منظر میں رنگت کو نیوٹرل کی طرف لاتا ہے۔';

  @override
  String get levelsLabel => 'لیولز';

  @override
  String get levelsHelp => 'پھیکے سیاہ اور سفید کو دوبارہ پھیلاتا ہے۔';

  @override
  String get warmthLabel => 'گرمائش';

  @override
  String get brightnessLabel => 'روشنی';

  @override
  String get contrastLabel => 'کنٹراسٹ';

  @override
  String get saturationLabel => 'سیچوریشن';

  @override
  String get midtonesLabel => 'مڈ ٹونز';

  @override
  String get midtonesHelp =>
      'روشنی کی رینج کے درمیانی حصے کو اوپر یا نیچے کرتا ہے۔';

  @override
  String get blackBordersLabel => 'سیاہ پٹیاں';

  @override
  String get blackBordersHelp => 'اس حصے تک کراپ کرتا ہے جس میں تصویر ہے۔';

  @override
  String get blackBordersNone => 'کوئی پٹی نہیں ملی';

  @override
  String blackBordersFound(int width, int height) {
    return 'تصویر $width × $height ہے';
  }

  @override
  String get rotateLabel => 'گھمائیں';

  @override
  String get rotateHelp =>
      'الٹی سمت میں فلمائی یا اسکین کی گئی تصویر کو گھماتا ہے۔ سیاہ پٹیاں اور کٹائی گھمائی گئی تصویر کے مطابق ہوتی ہیں۔';

  @override
  String get rotateNone => 'کوئی نہیں';

  @override
  String get rotateClockwise => 'گھڑی کی سمت میں 90°';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => 'گھڑی کی الٹی سمت میں 90°';

  @override
  String get mirrorLabel => 'آئینہ';

  @override
  String get mirrorHelp =>
      'تصویر کو بائیں سے دائیں پلٹتا ہے، اس فلم کے لیے جو غلط طرف سے اسکین ہوئی ہو۔';

  @override
  String get mirrorDetail => 'بایاں اور دایاں بدلیں';

  @override
  String get aspectLabel => 'شکل';

  @override
  String get aspectHelp =>
      'وہ شکل جس میں پورا فریم دکھایا جاتا ہے۔ جب لوگ بہت پتلے یا بہت چوڑے دکھیں تو اسے بدلیں، جیسے 4:3 نشان زدہ وائڈ اسکرین DV اور DVD میں۔';

  @override
  String get asStored => 'جیسا محفوظ ہے';

  @override
  String get trimTopLabel => 'اوپر سے کاٹیں';

  @override
  String get trimBottomLabel => 'نیچے سے کاٹیں';

  @override
  String get trimBottomHelp =>
      'ٹیپ کے نیچے جھلملاتی لکیر یا اگلے فلم فریم کا کنارہ چھپاتا ہے۔';

  @override
  String get trimLeftLabel => 'بائیں سے کاٹیں';

  @override
  String get trimRightLabel => 'دائیں سے کاٹیں';

  @override
  String get deinterlaceLabel => 'ڈی انٹرلیس';

  @override
  String get deinterlaceHelp =>
      'انٹرلیسڈ ویڈیو کے دو فیلڈز کو مکمل فریمز میں بدلتا ہے، جس سے ویڈیو کی رواں حرکت برقرار رہتی ہے۔';

  @override
  String get deinterlaceAutomaticOn => 'خودکار (آن)';

  @override
  String get deinterlaceAutomaticOff => 'خودکار (آف)';

  @override
  String get formatLabel => 'فارمیٹ';

  @override
  String get qualityLabel => 'معیار';

  @override
  String get qualityHelp =>
      'زیادہ معیار میں زیادہ گرین رہتا ہے اور فائلیں بڑی بنتی ہیں۔';

  @override
  String get encodingLabel => 'انکوڈنگ';

  @override
  String get filterLabel => 'فلٹر';

  @override
  String get filterHelp =>
      'تیار تصویر کو ایک خاص انداز دیتا ہے۔ یہ باقی تمام ترتیبات کے بعد لاگو ہوتا ہے اور پیش منظر میں نظر آتا ہے۔';

  @override
  String get filterStrengthLabel => 'شدت';

  @override
  String get filterStrengthHelp => 'فلٹر کتنی شدت سے لاگو ہو۔';

  @override
  String get lutNoFile => 'کوئی فائل منتخب نہیں کی گئی۔';

  @override
  String get lutChooseFile => 'فائل منتخب کریں';

  @override
  String get lutChangeFile => 'فائل تبدیل کریں';

  @override
  String get soundNone =>
      'اس ویڈیو میں آواز نہیں ہے، اس لیے صاف کرنے کو کچھ نہیں۔';

  @override
  String get channelsLabel => 'چینل';

  @override
  String get channelsHelp =>
      'جب دوسرا چینل خاموش ہو، بھنبھنائے یا چٹخے تو ایک چینل دونوں طرف استعمال کرتا ہے، یا دونوں کو ملا کر ایک کرتا ہے۔';

  @override
  String get channelsAsRecorded => 'جیسا ریکارڈ ہوا';

  @override
  String get channelsLeft => 'صرف بایاں';

  @override
  String get channelsRight => 'صرف دایاں';

  @override
  String get channelsMix => 'دونوں ملائیں';

  @override
  String get rumbleLabel => 'گڑگڑاہٹ';

  @override
  String get rumbleHelp =>
      'ہوا، کیمرا پکڑنے اور موٹروں کی گہری گڑگڑاہٹ ہٹاتا ہے۔';

  @override
  String get rumbleDetail => 'گڑگڑاہٹ ہٹائیں';

  @override
  String get humLabel => 'بجلی کی بھنبھناہٹ';

  @override
  String get humHelp =>
      'بجلی کے گرڈ کی بھنبھناہٹ اور اس کے اوور ٹونز ہٹاتا ہے۔ خودکار وقفوں میں 50 Hz یا 60 Hz کی بھنبھناہٹ سنتا ہے۔';

  @override
  String get hissLabel => 'سرسراہٹ';

  @override
  String get hissHelp =>
      'ٹیپ کی مسلسل سرسراہٹ کم کرتا ہے، جیسی وہ سب سے خاموش حصے میں سنائی دیتی ہے۔ زیادہ مقدار سے آوازیں پتلی لگ سکتی ہیں۔';

  @override
  String get whistleLabel => 'لائن کی سیٹی';

  @override
  String get whistleHelp =>
      'ویڈیو کیمرے یا ٹیلی ویژن کی تصویری لائنوں سے آواز میں آنے والی تیز سیٹی ہٹاتا ہے۔';

  @override
  String get whistleDetail => 'سیٹی ہٹائیں';

  @override
  String whistleDetailFrequency(String frequency) {
    return '$frequency Hz کی سیٹی ہٹائیں';
  }

  @override
  String get pausesLabel => 'وقفے';

  @override
  String get pausesHelp =>
      'الفاظ اور آوازوں کے درمیان باقی رہ جانے والا نوائز کم کرتا ہے۔';

  @override
  String get pausesDetail => 'وقفے خاموش کریں';

  @override
  String get loudnessLabel => 'لاؤڈنس';

  @override
  String get loudnessHelp =>
      'ملائیں ایک مقررہ گین سے ویڈیو کو عام والیوم پر لاتا ہے اور خاموش اور بلند حصوں کا فرق برقرار رکھتا ہے۔ یکساں کریں خاموش حصوں کو اونچا اور بلند حصوں کو نیچا بھی کرتا ہے۔';

  @override
  String get soundMeasuring => 'آواز کا نوائز اور بھنبھناہٹ ناپی جا رہی ہے۔';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'نوائز فلور $floor dB، کوئی بھنبھناہٹ نہیں ملی۔';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'نوائز فلور $floor dB، $frequency Hz بھنبھناہٹ ملی۔';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'آواز ناپی نہیں جا سکی، اس لیے سرسراہٹ کم کرنے کے لیے $floor dB کا نوائز فلور فرض کیا گیا ہے۔';
  }

  @override
  String get presets => 'پری سیٹس';

  @override
  String get enhancement => 'بہتری';

  @override
  String get choosePreset => 'پری سیٹ منتخب کریں';

  @override
  String get presetSuggested => 'تجویز کردہ';

  @override
  String presetSuggestedFor(String reason) {
    return 'اس ویڈیو کے لیے تجویز کردہ۔ $reason';
  }

  @override
  String get adjustedByHand => 'ہاتھ سے تبدیل شدہ';

  @override
  String get withFilter => 'فلٹر کے ساتھ';

  @override
  String get backToPreset => 'پری سیٹ پر واپس';

  @override
  String get savePreset => 'پری سیٹ محفوظ کریں';

  @override
  String get deletePreset => 'پری سیٹ حذف کریں';

  @override
  String deletePresetQuestion(String name) {
    return 'پری سیٹ \"$name\" حذف کریں؟';
  }

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get delete => 'حذف کریں';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get overwrite => 'اوور رائٹ کریں';

  @override
  String get presetName => 'نام';

  @override
  String get presetBuiltInError =>
      'بلٹ ان پری سیٹس اوور رائٹ نہیں کیے جا سکتے۔';

  @override
  String presetOverwrites(String name) {
    return 'آپ کا پری سیٹ \"$name\" اوور رائٹ ہو جائے گا۔';
  }

  @override
  String get mediumFilm => '8 mm فلم';

  @override
  String get mediumFilm16 => '16 mm فلم';

  @override
  String get mediumVideo8 => 'Video8 اور Hi8';

  @override
  String get mediumDigitalCamera => 'پرانا ڈیجیٹل کیمرا';

  @override
  String get mediumRecent => 'فون یا نیا کیمرا';

  @override
  String get strengthGentle => 'ہلکا';

  @override
  String get strengthBalanced => 'متوازن';

  @override
  String get strengthStrong => 'زوردار';

  @override
  String get denoiseFast => 'تیز';

  @override
  String get denoiseBalanced => 'متوازن';

  @override
  String get denoiseBest => 'بہترین';

  @override
  String get denoiseMotion => 'موشن کمپنسیٹڈ';

  @override
  String get deinterlaceAutomatic => 'خودکار';

  @override
  String get deinterlaceAlways => 'ہمیشہ';

  @override
  String get deinterlaceNever => 'کبھی نہیں';

  @override
  String get edgesZoom => 'زوم ان';

  @override
  String get edgesFill => 'بھریں';

  @override
  String get edgesBlack => 'سیاہ چھوڑیں';

  @override
  String get humOff => 'آف';

  @override
  String get humAutomatic => 'خودکار';

  @override
  String get loudnessOff => 'آف';

  @override
  String get loudnessMatch => 'ملائیں';

  @override
  String get loudnessEvenOut => 'یکساں کریں';

  @override
  String get heightOriginal => 'اصل';

  @override
  String codecHardware(String codec) {
    return '$codec (ہارڈویئر)';
  }

  @override
  String get speedFast => 'تیز';

  @override
  String get speedBalanced => 'متوازن';

  @override
  String get speedSmallest => 'سب سے چھوٹی فائل';

  @override
  String get lookGroupWarm => 'گرم';

  @override
  String get lookGroupCool => 'ٹھنڈا';

  @override
  String get lookGroupVintage => 'ونٹیج';

  @override
  String get lookGroupFilm => 'فلم';

  @override
  String get lookGroupBlackAndWhite => 'بلیک اینڈ وائٹ';

  @override
  String get lookGroupCinematic => 'سینمائی';

  @override
  String get lookGroupVivid => 'شوخ';

  @override
  String get lookGroupCustom => 'حسب ضرورت';

  @override
  String get lookNone => 'کوئی نہیں';

  @override
  String get lookGoldenHour => 'Golden hour';

  @override
  String get lookSepia => 'سیپیا';

  @override
  String get lookSunset => 'غروب آفتاب';

  @override
  String get lookNordic => 'نارڈک';

  @override
  String get lookMoonlight => 'چاندنی';

  @override
  String get lookArctic => 'آرکٹک';

  @override
  String get lookFaded => 'پھیکا';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'ستر کی دہائی';

  @override
  String get lookInstant => 'انسٹنٹ فوٹو';

  @override
  String get lookSlideFilm => 'سلائیڈ فلم';

  @override
  String get lookNegativeFilm => 'نیگیٹو فلم';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'نیوٹرل';

  @override
  String get lookHighContrast => 'ہائی کنٹراسٹ';

  @override
  String get lookSilvery => 'روپہلا';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'جاندار';

  @override
  String get lookCustom => 'آپ کی اپنی LUT فائل';

  @override
  String get progressAnalyzing => 'کیمرے کی حرکت کا تجزیہ';

  @override
  String get progressMeasuringColors => 'رنگ ناپے جا رہے ہیں';

  @override
  String get progressPreparing => 'فریمز تیار ہو رہے ہیں';

  @override
  String get progressEnhancing => 'بہتر کیا جا رہا ہے';

  @override
  String get progressPreview => 'پیش منظر رینڈر ہو رہا ہے';

  @override
  String get progressUpscaling => 'اپ اسکیلنگ';

  @override
  String get measuringMovie => 'ویڈیو ناپی جا رہی ہے';

  @override
  String get renderingFirstPreview => 'پہلا پیش منظر رینڈر ہو رہا ہے';

  @override
  String get loadingClip => 'کلپ لوڈ ہو رہا ہے';

  @override
  String get renderingPreviewClip => 'پیش منظر کلپ رینڈر ہو رہا ہے';

  @override
  String get play => 'چلائیں';

  @override
  String get pause => 'روکیں';

  @override
  String get resume => 'دوبارہ شروع کریں';

  @override
  String get close => 'بند کریں';

  @override
  String get original => 'اصل';

  @override
  String get enhanced => 'بہتر';

  @override
  String playPreview(int seconds) {
    return '$seconds سیکنڈ کا پیش منظر چلائیں';
  }

  @override
  String get backToStillFrame => 'ساکن فریم پر واپس';

  @override
  String get exportingWholeMovie => 'پوری ویڈیو برآمد ہو رہی ہے';

  @override
  String exportingRange(String start, String end) {
    return '$start سے $end تک برآمد';
  }

  @override
  String get startHere => 'یہاں سے شروع';

  @override
  String get endHere => 'یہاں ختم';

  @override
  String get exportWholeMovie => 'پوری ویڈیو برآمد کریں';

  @override
  String get exportQueue => 'برآمد کی قطار';

  @override
  String get exportQueueHelp =>
      'برآمدیں اوپر سے ایک ایک کر کے چلتی ہیں۔ ترتیب بدلنے کے لیے انہیں گھسیٹیں۔';

  @override
  String get clearFinished => 'مکمل شدہ ہٹائیں';

  @override
  String queueFromInto(String source, String folder) {
    return '$source سے $folder میں';
  }

  @override
  String get cancelAndRemove => 'منسوخ کر کے ہٹائیں';

  @override
  String get remove => 'ہٹائیں';

  @override
  String timeLeft(String time) {
    return '$time باقی';
  }

  @override
  String get queueStarting => 'شروع ہو رہا ہے';

  @override
  String queueWaiting(int place, String duration) {
    return 'منتظر، قطار میں نمبر $place، $duration کی ویڈیو';
  }

  @override
  String get statusPaused => 'رکا ہوا';

  @override
  String get statusDone => 'مکمل';

  @override
  String get statusFailed => 'ناکام';

  @override
  String exportingFile(String file) {
    return '$file برآمد ہو رہی ہے';
  }

  @override
  String exportingFileBackground(String file) {
    return '$file پس منظر میں برآمد ہو رہی ہے';
  }

  @override
  String pausedFile(String file) {
    return '$file رکی ہوئی ہے';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file پس منظر میں رکی ہوئی ہے';
  }

  @override
  String get openAnotherMeanwhile => 'اس دوران آپ دوسری ویڈیو کھول سکتے ہیں';

  @override
  String framesPerSecond(String rate) {
    return '$rate فریم فی سیکنڈ';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قطار میں $count اور',
      one: 'قطار میں 1 اور',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path محفوظ ہو گئی';
  }

  @override
  String get revealInFinder => 'Finder میں دکھائیں';

  @override
  String get revealInExplorer => 'فائل ایکسپلورر میں دکھائیں';

  @override
  String get revealInFolder => 'فولڈر میں دکھائیں';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer کا ورژن $version دستیاب ہے۔';
  }

  @override
  String get download => 'ڈاؤن لوڈ کریں';

  @override
  String get fileTypeMovies => 'ویڈیوز';

  @override
  String get fileTypeLuts => '3D LUTs';

  @override
  String errorExportFailed(String file) {
    return '$file کی برآمد ناکام ہو گئی۔';
  }

  @override
  String errorOpen(String file) {
    return '$file نہیں کھل سکی۔';
  }

  @override
  String errorLut(String file) {
    return '$file کو فلٹر کے طور پر استعمال نہیں کیا جا سکا۔';
  }

  @override
  String get errorMeasure => 'منتخب حصہ ناپا نہیں جا سکا۔';

  @override
  String get errorPreviewClip => 'پیش منظر کلپ رینڈر نہیں ہو سکا۔';

  @override
  String get errorPreview => 'پیش منظر رینڈر نہیں ہو سکا۔';

  @override
  String get errorOverwriteOriginal =>
      'کوئی دوسرا نام منتخب کریں۔ اصل ویڈیو کبھی اوور رائٹ نہیں ہوتی۔';

  @override
  String errorQueueCollision(String file) {
    return 'قطار میں ایک دوسری برآمد پہلے ہی $file میں لکھ رہی ہے۔ کوئی دوسرا نام منتخب کریں۔';
  }

  @override
  String get reasonDv => 'فائل میں DV ویڈیو ہے۔';

  @override
  String reasonSilentFilm(int rate) {
    return '$rate فریم فی سیکنڈ پر بے آواز، فلم اسکین کی طرح۔';
  }

  @override
  String reasonSoundFilm(int rate) {
    return '$rate فریم فی سیکنڈ پر چلتی ہے، ساؤنڈ فلم کی طرح۔';
  }

  @override
  String get reasonHeadSwitching =>
      'نیچے کی قطاریں ویڈیو ٹیپ کی ہیڈ سوئچنگ کی طرح پھٹتی ہیں۔';

  @override
  String reasonSlowCamera(int rate) {
    return '$rate فریم فی سیکنڈ پر چھوٹی تصویر، پرانے ڈیجیٹل کیمرے کی طرح۔';
  }

  @override
  String reasonCameraCodec(String codec) {
    return '$codec کے طور پر محفوظ چھوٹی تصویر، پرانے ڈیجیٹل کیمرے کی طرح۔';
  }

  @override
  String get reasonTapeColorNoise =>
      'رنگوں میں اتنا ہی نوائز ہے جتنا اینالاگ ویڈیو ٹیپ میں ہوتا ہے۔';

  @override
  String get reasonDvd => 'فائل میں MPEG-2 ویڈیو ہے، DVD کی طرح۔';

  @override
  String reasonSharp(int height) {
    return '$height لائنوں کی واضح تصویر، ٹیپ کے کسی نشان کے بغیر۔';
  }

  @override
  String get reasonStandardDefinition =>
      'اسٹینڈرڈ ڈیفینیشن تصویر، جو زیادہ تر VHS سے آتی ہے۔';

  @override
  String get reasonStandardDefinitionNoTape =>
      'ٹیپ کے نشان کے بغیر اسٹینڈرڈ ڈیفینیشن تصویر، DV کی طرح۔';

  @override
  String get durationUnderMinute => 'ایک منٹ سے کم';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گھنٹے',
      one: '1 گھنٹہ',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منٹ',
      one: '1 منٹ',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
