// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get openMovie => 'فتح فيديو';

  @override
  String get undoTooltip => 'تراجع';

  @override
  String get redoTooltip => 'إعادة';

  @override
  String get openAnotherMovie => 'فتح فيديو آخر';

  @override
  String get openAnotherMovieTooltip =>
      'يستمر التصدير بينما تفتح فيديو آخر وتضبط إعداداته';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width × $height، $frameRate إطار في الثانية';
  }

  @override
  String get addToExportQueue => 'إضافة إلى قائمة التصدير';

  @override
  String get exportEnhancedMovie => 'تصدير الفيديو المحسَّن';

  @override
  String get aboutTooltip => 'حول Open Video Enhancer';

  @override
  String get language => 'اللغة';

  @override
  String get languageSystemDefault => 'لغة النظام';

  @override
  String exportFileName(String name) {
    return '$name محسَّن';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'برنامج مجاني ومفتوح المصدر بموجب ترخيص MIT. تحتفظ الأدوات المضمَّنة بتراخيصها الخاصة، وتجدها في «$viewLicenses».';
  }

  @override
  String aboutMadeBy(String author) {
    return 'من إعداد $author';
  }

  @override
  String get aboutWebsite => 'الموقع الإلكتروني';

  @override
  String get aboutSourceCode => 'الشيفرة المصدرية';

  @override
  String get welcomeTitle => 'أفلت فيديو هنا';

  @override
  String get welcomeDescription =>
      'يُنظَّف أي فيديو، من نسخة رقمية لفيلم أو شريط VHS إلى تسجيل بالهاتف، دون أن يفقد طابع الوسيط الذي سُجِّل عليه.';

  @override
  String get toolsTitle => 'ffmpeg مطلوب';

  @override
  String get toolsBundledFailed =>
      'تعذَّر تشغيل ffmpeg المرفق مع Open Video Enhancer على هذا الكمبيوتر. يمكنك تثبيت نسختك الخاصة بدلًا منه.';

  @override
  String get toolsInstall =>
      'يعمل Open Video Enhancer باستخدام ffmpeg، وهي أداة فيديو مجانية ومفتوحة المصدر. ثبِّت إصدارًا يتضمن libvidstab، من ffmpeg.org مثلًا، ثم اختر المجلد الذي يوجد فيه.';

  @override
  String get toolsInstallMacos =>
      'يعمل Open Video Enhancer باستخدام ffmpeg، وهي أداة فيديو مجانية ومفتوحة المصدر. ثبِّت الإصدار الكامل باستخدام Homebrew بتشغيل الأمر التالي في Terminal:';

  @override
  String get toolsPlainFormula =>
      'تعمل صيغة ffmpeg العادية أيضًا، لكن بتثبيت صورة أبسط.';

  @override
  String get toolsCheckAgain => 'التحقق مجددًا';

  @override
  String get toolsChooseFolder => 'اختيار مجلد ffmpeg';

  @override
  String get navEnhance => 'التحسين';

  @override
  String get navQueue => 'قائمة الانتظار';

  @override
  String get sectionCleanup => 'التنظيف';

  @override
  String get sectionStabilize => 'التثبيت';

  @override
  String get sectionCharacter => 'الطابع';

  @override
  String get sectionDetail => 'التفاصيل';

  @override
  String get sectionColor => 'اللون';

  @override
  String get sectionFrame => 'الإطار';

  @override
  String get sectionSound => 'الصوت';

  @override
  String get sectionExportFormat => 'صيغة التصدير';

  @override
  String get sectionFilter => 'الفلتر';

  @override
  String get noiseLabel => 'التشويش';

  @override
  String get noiseHelp => 'يزيل التشويش الذي يتغير من إطار إلى آخر.';

  @override
  String get noiseMethodLabel => 'الطريقة';

  @override
  String get noiseMethodHelp =>
      '«سريعة» تنعِّم كل إطار باتجاه الإطار السابق. «متوازنة» تأخذ متوسط وحدات البكسل الثابتة فقط. «الأفضل» تضيف مرورًا أبطأ يبحث عن مواضع متشابهة داخل كل إطار. «بتعويض الحركة» تتبع الحركة من إطار إلى آخر، فتزيل قدرًا أكبر بكثير من الحبيبات دون تلطيخ.';

  @override
  String get motionUnavailableNote =>
      'تحتاج إزالة التشويش بتعويض الحركة إلى VapourSynth المرفق مع التطبيق، والذي يتطلب على macOS الإصدار macOS 15 أو أحدث. تُستخدم «الأفضل» بدلًا منها.';

  @override
  String get colorNoiseLabel => 'تشويش الألوان';

  @override
  String get colorNoiseHelp =>
      'ينعِّم النقاط الملونة وتلطخ الألوان دون المساس بتفاصيل السطوع.';

  @override
  String get compressionBlocksLabel => 'كتل الضغط';

  @override
  String get compressionBlocksHelp =>
      'يليِّن حواف الكتل التي يخلّفها النقل بمعدل بت منخفض.';

  @override
  String get dustLabel => 'الغبار والخدوش';

  @override
  String get dustHelp =>
      'يصلح البقع التي تظهر في إطار واحد فقط. وقد يزيل أيضًا تفاصيل صغيرة تتحرك بسرعة.';

  @override
  String get flickerLabel => 'الوميض';

  @override
  String get flickerHelp => 'يوازن السطوع الذي يتذبذب من إطار إلى آخر.';

  @override
  String get flickerDetail => 'موازنة السطوع';

  @override
  String get steadinessLabel => 'الثبات';

  @override
  String get steadinessHelp =>
      'يخفف اهتزاز الكاميرا، وهذا يساعد أيضًا في إزالة التشويش.';

  @override
  String get movingEdgesLabel => 'الحواف المتحركة';

  @override
  String get movingEdgesHelp =>
      '«تكبير» يخفي الحواف التي تبتعد عنها الصورة المثبَّتة. «ملء» يكرر الصورة هناك، و«ترك أسود» يُظهرها.';

  @override
  String get deshakeNote =>
      'يُستخدم تثبيت أبسط. استخدم ffmpeg يتضمن libvidstab، مثل ffmpeg-full من Homebrew، للحصول على طريقة التمريرين الأكثر ثباتًا.';

  @override
  String get keepTextureLabel => 'الحفاظ على الملمس';

  @override
  String get keepTextureHelp =>
      'يعيد مزج جزء من الحبيبات والتشويش الأصليين حتى لا تبدو الصورة شمعية.';

  @override
  String get addGrainLabel => 'إضافة حبيبات';

  @override
  String get addGrainHelp =>
      'يضع حبيبات دقيقة تشبه حبيبات الفيلم فوق الصورة النهائية.';

  @override
  String get cadenceLabel => 'الإيقاع الأصلي';

  @override
  String get cadenceHelp =>
      'يحذف الإطارات المكررة لتجري الحركة بمعدل الإطارات الذي سُجِّل به الفيديو.';

  @override
  String get cadenceNone => 'لم يُعثر على إطارات مكررة';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'يتكرر إطار واحد من كل $cycle إطار',
      many: 'يتكرر إطار واحد من كل $cycle إطارًا',
      few: 'يتكرر إطار واحد من كل $cycle إطارات',
      two: 'يتكرر إطار واحد من كل إطارين',
      one: 'يتكرر إطار واحد من كل $cycle إطار',
      zero: 'يتكرر إطار واحد من كل $cycle إطار',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'سرعة التصوير';

  @override
  String get recordedAtHelp =>
      'معدل الإطارات الذي صُوّر به الفيلم، غالبًا 16 أو 18 لأفلام 8 مم. الفيلم الممسوح بمعدل أعلى يُعرض بسرعة زائدة، وهذا يعيد الصورة والصوت إلى سرعة تسجيلهما.';

  @override
  String recordedAtRate(int rate) {
    return '$rate إطار في الثانية';
  }

  @override
  String get heightLabel => 'الارتفاع';

  @override
  String get heightHelp =>
      'ارتفاع الفيديو المصدَّر. يُحدَّد العرض تبعًا لأبعاد الصورة.';

  @override
  String get learnedUpscalingLabel => 'تكبير بالذكاء الاصطناعي';

  @override
  String get learnedUpscalingHelp =>
      'تعيد شبكة عصبية رسم التفاصيل الدقيقة، مثل العيون والشعر والحواف، أثناء تكبير الصورة، وتُمزج مع التكبير العادي بهذا المقدار. إنه بطيء، إذ يستغرق نحو أربعة أضعاف مدة الفيديو أو أكثر. الأفضل نحو 50.';

  @override
  String get upscalingNoGpuNote =>
      'تعذَّر تشغيل التكبير بالذكاء الاصطناعي على معالج الرسومات في هذا الكمبيوتر، لذا يُستخدم التكبير العادي.';

  @override
  String get upscalingMissingNote =>
      'يحتاج التكبير بالذكاء الاصطناعي إلى Real-ESRGAN المرفق مع التطبيق، لذا يُستخدم التكبير العادي.';

  @override
  String get upscalingNoEnlargementNote =>
      'الارتفاع المختار لا يكبِّر الصورة، لذا لا يفعل التكبير بالذكاء الاصطناعي شيئًا. اختر ارتفاعًا أكبر.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'المدة المقدَّرة للفيديو كاملًا: $duration. عدد الإطارات: $frames، بمعدل $rate إطار في الثانية تقريبًا.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'المدة المقدَّرة للجزء المحدد: $duration. عدد الإطارات: $frames، بمعدل $rate إطار في الثانية تقريبًا.';
  }

  @override
  String get clarityLabel => 'الوضوح';

  @override
  String get clarityHelp => 'يرفع التباين بين المناطق المتجاورة.';

  @override
  String get sharpenLabel => 'الحدة';

  @override
  String get sharpenHelp => 'يزيد حدة الحواف الدقيقة بعد تغيير الحجم.';

  @override
  String get restoreColorsLabel => 'استعادة الألوان';

  @override
  String get restoreColorsHelp =>
      'يقيس كل لقطة ويزيل الصبغة اللونية منها ويستعيد مدى درجاتها اللونية، للأفلام الباهتة أو المصبوغة.';

  @override
  String get whiteBalanceLabel => 'توازن الأبيض';

  @override
  String get whiteBalanceHelp =>
      'يقرِّب الصبغة اللونية من الحياد، مشهدًا تلو الآخر.';

  @override
  String get levelsLabel => 'المستويات';

  @override
  String get levelsHelp => 'يعيد مدّ الأسود والأبيض الباهتين.';

  @override
  String get warmthLabel => 'الدفء';

  @override
  String get brightnessLabel => 'السطوع';

  @override
  String get contrastLabel => 'التباين';

  @override
  String get saturationLabel => 'التشبع';

  @override
  String get midtonesLabel => 'الدرجات المتوسطة';

  @override
  String get midtonesHelp => 'يرفع منتصف نطاق السطوع أو يخفضه.';

  @override
  String get blackBordersLabel => 'الحواف السوداء';

  @override
  String get blackBordersHelp => 'يقص الصورة إلى المنطقة التي تحتوي عليها.';

  @override
  String get blackBordersNone => 'لم يُعثر على حواف';

  @override
  String blackBordersFound(int width, int height) {
    return 'الصورة $width × $height';
  }

  @override
  String get rotateLabel => 'تدوير';

  @override
  String get rotateHelp =>
      'يدير صورة صُوّرت أو مُسحت بالاتجاه الخطأ. تتبع الحواف السوداء والقص الصورة بعد تدويرها.';

  @override
  String get rotateNone => 'بلا';

  @override
  String get rotateClockwise => '90° باتجاه عقارب الساعة';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° عكس عقارب الساعة';

  @override
  String get mirrorLabel => 'عكس';

  @override
  String get mirrorHelp =>
      'يقلب الصورة من اليسار إلى اليمين، لفيلم مُسح من الجهة الخطأ.';

  @override
  String get mirrorDetail => 'اقلب اليسار واليمين';

  @override
  String get aspectLabel => 'الشكل';

  @override
  String get aspectHelp =>
      'الشكل الذي يُعرض به الإطار كاملًا. غيّره عندما يبدو الناس نحيفين أو عريضين أكثر من اللازم، كما في DV وDVD العريضين الموسومين بـ 4:3.';

  @override
  String get asStored => 'كما هو مخزَّن';

  @override
  String get trimTopLabel => 'قص من الأعلى';

  @override
  String get trimBottomLabel => 'قص من الأسفل';

  @override
  String get trimBottomHelp =>
      'يخفي الخط المتذبذب أسفل تسجيل الشريط أو حافة إطار الفيلم التالي.';

  @override
  String get trimLeftLabel => 'قص من اليسار';

  @override
  String get trimRightLabel => 'قص من اليمين';

  @override
  String get deinterlaceLabel => 'إزالة التشابك';

  @override
  String get deinterlaceHelp =>
      'يحوِّل نصفَي الإطار في الفيديو المتشابك إلى إطارات كاملة، مع الحفاظ على سلاسة حركة الفيديو.';

  @override
  String get deinterlaceAutomaticOn => 'تلقائي (مفعَّل)';

  @override
  String get deinterlaceAutomaticOff => 'تلقائي (متوقف)';

  @override
  String get formatLabel => 'الصيغة';

  @override
  String get qualityLabel => 'الجودة';

  @override
  String get qualityHelp =>
      'الجودة الأعلى تحتفظ بحبيبات أكثر وتنتج ملفات أكبر.';

  @override
  String get encodingLabel => 'الترميز';

  @override
  String get filterLabel => 'الفلتر';

  @override
  String get filterHelp =>
      'يمنح الصورة النهائية طابعًا خاصًا. يُطبَّق بعد كل الإعدادات الأخرى ويظهر في المعاينة.';

  @override
  String get filterStrengthLabel => 'الشدة';

  @override
  String get filterStrengthHelp => 'مدى قوة تطبيق الفلتر.';

  @override
  String get lutNoFile => 'لم يُختر أي ملف.';

  @override
  String get lutChooseFile => 'اختيار ملف';

  @override
  String get lutChangeFile => 'تغيير الملف';

  @override
  String get soundNone => 'لا يحتوي هذا الفيديو على صوت، فلا شيء لتنظيفه.';

  @override
  String get channelsLabel => 'القنوات';

  @override
  String get channelsHelp =>
      'يستخدم قناة واحدة على الجانبين عندما تكون الأخرى صامتة أو فيها طنين أو طقطقة، أو يمزج القناتين في واحدة.';

  @override
  String get channelsAsRecorded => 'كما سُجّلت';

  @override
  String get channelsLeft => 'اليسرى فقط';

  @override
  String get channelsRight => 'اليمنى فقط';

  @override
  String get channelsMix => 'امزج الاثنتين';

  @override
  String get rumbleLabel => 'الهدير';

  @override
  String get rumbleHelp =>
      'يزيل الهدير المنخفض الناتج عن الرياح ولمس الكاميرا والمحركات.';

  @override
  String get rumbleDetail => 'إزالة الهدير';

  @override
  String get humLabel => 'طنين الكهرباء';

  @override
  String get humHelp =>
      'يزيل طنين شبكة الكهرباء وتوافقياته. «تلقائي» يرصد طنين 50 Hz أو 60 Hz في فترات الصمت.';

  @override
  String get hissLabel => 'الهسهسة';

  @override
  String get hissHelp =>
      'يقلل الهسهسة الثابتة للشريط، كما تُسمع في أهدأ مقاطعه. قد تجعل القيم المرتفعة الأصوات رفيعة.';

  @override
  String get whistleLabel => 'صفير الخطوط';

  @override
  String get whistleHelp =>
      'يزيل الصفير الحاد الذي تسرِّبه خطوط الصورة في كاميرا الفيديو أو التلفزيون إلى الصوت.';

  @override
  String get whistleDetail => 'إزالة الصفير';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'إزالة صفير $frequency Hz';
  }

  @override
  String get pausesLabel => 'فترات الصمت';

  @override
  String get pausesHelp => 'يخفض الضوضاء المتبقية بين الكلمات والأصوات.';

  @override
  String get pausesDetail => 'تهدئة فترات الصمت';

  @override
  String get loudnessLabel => 'شدة الصوت';

  @override
  String get loudnessHelp =>
      '«مطابقة» تضبط الفيديو على مستوى صوت موحد بكسب ثابت واحد وتحافظ على الفرق بين الأجزاء الهادئة والصاخبة. «موازنة» ترفع أيضًا الأجزاء الهادئة وتخفض الصاخبة.';

  @override
  String get soundMeasuring => 'جارٍ قياس الضوضاء والطنين في الصوت.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'أرضية الضوضاء $floor dB، لم يُعثر على طنين.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'أرضية الضوضاء $floor dB، عُثر على طنين $frequency Hz.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'تعذَّر قياس الصوت، لذا يفترض تقليل الهسهسة أرضية ضوضاء قدرها $floor dB.';
  }

  @override
  String get presets => 'الإعدادات المسبقة';

  @override
  String get enhancement => 'التحسين';

  @override
  String get choosePreset => 'اختر إعدادًا مسبقًا';

  @override
  String get presetSuggested => 'مقترح';

  @override
  String presetSuggestedFor(String reason) {
    return 'مقترح لهذا الفيديو. $reason';
  }

  @override
  String get adjustedByHand => 'معدَّل يدويًا';

  @override
  String get withFilter => 'مع فلتر';

  @override
  String get backToPreset => 'العودة إلى الإعداد المسبق';

  @override
  String get savePreset => 'حفظ الإعداد المسبق';

  @override
  String get deletePreset => 'حذف الإعداد المسبق';

  @override
  String deletePresetQuestion(String name) {
    return 'هل تريد حذف الإعداد المسبق «$name»؟';
  }

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get save => 'حفظ';

  @override
  String get overwrite => 'استبدال';

  @override
  String get presetName => 'الاسم';

  @override
  String get presetBuiltInError =>
      'لا يمكن استبدال الإعدادات المسبقة المضمَّنة.';

  @override
  String presetOverwrites(String name) {
    return 'سيستبدل إعدادك المسبق «$name».';
  }

  @override
  String get mediumFilm => 'فيلم 8 مم';

  @override
  String get mediumFilm16 => 'فيلم 16 مم';

  @override
  String get mediumVideo8 => 'Video8 وHi8';

  @override
  String get mediumDigitalCamera => 'كاميرا رقمية قديمة';

  @override
  String get mediumRecent => 'هاتف أو كاميرا حديثة';

  @override
  String get strengthGentle => 'خفيف';

  @override
  String get strengthBalanced => 'متوازن';

  @override
  String get strengthStrong => 'قوي';

  @override
  String get denoiseFast => 'سريعة';

  @override
  String get denoiseBalanced => 'متوازنة';

  @override
  String get denoiseBest => 'الأفضل';

  @override
  String get denoiseMotion => 'بتعويض الحركة';

  @override
  String get deinterlaceAutomatic => 'تلقائي';

  @override
  String get deinterlaceAlways => 'دائمًا';

  @override
  String get deinterlaceNever => 'أبدًا';

  @override
  String get edgesZoom => 'تكبير';

  @override
  String get edgesFill => 'ملء';

  @override
  String get edgesBlack => 'ترك أسود';

  @override
  String get humOff => 'إيقاف';

  @override
  String get humAutomatic => 'تلقائي';

  @override
  String get loudnessOff => 'إيقاف';

  @override
  String get loudnessMatch => 'مطابقة';

  @override
  String get loudnessEvenOut => 'موازنة';

  @override
  String get heightOriginal => 'الأصلي';

  @override
  String codecHardware(String codec) {
    return '$codec (عتادي)';
  }

  @override
  String get speedFast => 'سريع';

  @override
  String get speedBalanced => 'متوازن';

  @override
  String get speedSmallest => 'أصغر ملف';

  @override
  String get lookGroupWarm => 'دافئة';

  @override
  String get lookGroupCool => 'باردة';

  @override
  String get lookGroupVintage => 'عتيقة';

  @override
  String get lookGroupFilm => 'فيلم';

  @override
  String get lookGroupBlackAndWhite => 'أبيض وأسود';

  @override
  String get lookGroupCinematic => 'سينمائية';

  @override
  String get lookGroupVivid => 'زاهية';

  @override
  String get lookGroupCustom => 'مخصصة';

  @override
  String get lookNone => 'بلا';

  @override
  String get lookGoldenHour => 'الساعة الذهبية';

  @override
  String get lookSepia => 'سيبيا';

  @override
  String get lookSunset => 'غروب';

  @override
  String get lookNordic => 'شمالي';

  @override
  String get lookMoonlight => 'ضوء القمر';

  @override
  String get lookArctic => 'قطبي';

  @override
  String get lookFaded => 'باهت';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'السبعينيات';

  @override
  String get lookInstant => 'صورة فورية';

  @override
  String get lookSlideFilm => 'فيلم شرائح';

  @override
  String get lookNegativeFilm => 'فيلم سالب';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'محايد';

  @override
  String get lookHighContrast => 'تباين عالٍ';

  @override
  String get lookSilvery => 'فضي';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'نابض';

  @override
  String get lookCustom => 'ملف LUT خاص بك';

  @override
  String get progressAnalyzing => 'جارٍ تحليل حركة الكاميرا';

  @override
  String get progressMeasuringColors => 'جارٍ قياس الألوان';

  @override
  String get progressPreparing => 'جارٍ تجهيز الإطارات';

  @override
  String get progressEnhancing => 'جارٍ التحسين';

  @override
  String get progressPreview => 'جارٍ عرض المعاينة';

  @override
  String get progressUpscaling => 'جارٍ التكبير';

  @override
  String get measuringMovie => 'جارٍ تحليل الفيديو';

  @override
  String get renderingFirstPreview => 'جارٍ عرض المعاينة الأولى';

  @override
  String get loadingClip => 'جارٍ تحميل المقطع';

  @override
  String get renderingPreviewClip => 'جارٍ عرض مقطع المعاينة';

  @override
  String get play => 'تشغيل';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get resume => 'استئناف';

  @override
  String get close => 'إغلاق';

  @override
  String get original => 'الأصلي';

  @override
  String get enhanced => 'المحسَّن';

  @override
  String playPreview(int seconds) {
    return 'تشغيل معاينة مدتها $seconds ث';
  }

  @override
  String get backToStillFrame => 'العودة إلى الإطار الثابت';

  @override
  String get exportingWholeMovie => 'تصدير الفيديو كاملًا';

  @override
  String exportingRange(String start, String end) {
    return 'تصدير من $start إلى $end';
  }

  @override
  String get startHere => 'البدء هنا';

  @override
  String get endHere => 'الانتهاء هنا';

  @override
  String get exportWholeMovie => 'تصدير الفيديو كاملًا';

  @override
  String get exportQueue => 'قائمة التصدير';

  @override
  String get exportQueueHelp =>
      'تُنفَّذ عمليات التصدير واحدة تلو الأخرى بدءًا من الأعلى. اسحبها لتغيير ترتيبها.';

  @override
  String get clearFinished => 'مسح المكتملة';

  @override
  String queueFromInto(String source, String folder) {
    return 'من $source إلى $folder';
  }

  @override
  String get cancelAndRemove => 'إلغاء وإزالة';

  @override
  String get remove => 'إزالة';

  @override
  String timeLeft(String time) {
    return 'متبقٍ $time';
  }

  @override
  String get queueStarting => 'جارٍ البدء';

  @override
  String queueWaiting(int place, String duration) {
    return 'في الانتظار، رقم $place في القائمة، مدة الفيديو $duration';
  }

  @override
  String get statusPaused => 'متوقف مؤقتًا';

  @override
  String get statusDone => 'مكتمل';

  @override
  String get statusFailed => 'فشل';

  @override
  String exportingFile(String file) {
    return 'جارٍ تصدير $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'جارٍ تصدير $file في الخلفية';
  }

  @override
  String pausedFile(String file) {
    return 'أُوقف $file مؤقتًا';
  }

  @override
  String pausedFileBackground(String file) {
    return 'أُوقف $file مؤقتًا في الخلفية';
  }

  @override
  String get openAnotherMeanwhile => 'يمكنك فتح فيديو آخر في هذه الأثناء';

  @override
  String framesPerSecond(String rate) {
    return '$rate إطار في الثانية';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عملية تصدير أخرى في القائمة',
      many: '$count عملية تصدير أخرى في القائمة',
      few: '$count عمليات تصدير أخرى في القائمة',
      two: 'عمليتا تصدير أخريان في القائمة',
      one: 'عملية تصدير أخرى في القائمة',
      zero: 'لا عمليات أخرى في القائمة',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'تم حفظ $path';
  }

  @override
  String get revealInFinder => 'إظهار في Finder';

  @override
  String get revealInExplorer => 'إظهار في مستكشف الملفات';

  @override
  String get revealInFolder => 'إظهار في المجلد';

  @override
  String updateAvailable(String version) {
    return 'الإصدار $version من Open Video Enhancer متاح.';
  }

  @override
  String get download => 'تنزيل';

  @override
  String get fileTypeMovies => 'مقاطع الفيديو';

  @override
  String get fileTypeLuts => 'ملفات 3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'فشل تصدير $file.';
  }

  @override
  String errorOpen(String file) {
    return 'تعذَّر فتح $file.';
  }

  @override
  String errorLut(String file) {
    return 'تعذَّر استخدام $file كفلتر.';
  }

  @override
  String get errorMeasure => 'تعذَّر قياس الجزء المحدد.';

  @override
  String get errorPreviewClip => 'تعذَّر عرض مقطع المعاينة.';

  @override
  String get errorPreview => 'تعذَّر عرض المعاينة.';

  @override
  String get errorOverwriteOriginal =>
      'اختر اسمًا آخر. لا يُستبدل الفيديو الأصلي أبدًا.';

  @override
  String errorQueueCollision(String file) {
    return 'عملية تصدير أخرى في القائمة تكتب بالفعل إلى $file. اختر اسمًا آخر.';
  }

  @override
  String get reasonDv => 'يحتوي الملف على فيديو DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'صامت بمعدل $rate إطار في الثانية، مثل فيلم ممسوح ضوئيًا.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'يعمل بمعدل $rate إطار في الثانية، مثل الفيلم الناطق.';
  }

  @override
  String get reasonHeadSwitching =>
      'تتمزق الصفوف السفلية كما يحدث عند تبديل رؤوس شريط الفيديو.';

  @override
  String reasonSlowCamera(int rate) {
    return 'صورة صغيرة بمعدل $rate إطار في الثانية، مثل كاميرا رقمية قديمة.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'صورة صغيرة مخزَّنة بصيغة $codec، مثل كاميرا رقمية قديمة.';
  }

  @override
  String get reasonTapeColorNoise =>
      'الألوان مشوَّشة مثل ألوان شريط فيديو تناظري.';

  @override
  String get reasonDvd => 'يحتوي الملف على فيديو MPEG-2، مثل أقراص DVD.';

  @override
  String reasonSharp(int height) {
    return 'صورة حادة بارتفاع $height خطًا دون علامات على شريط.';
  }

  @override
  String get reasonStandardDefinition =>
      'صورة بدقة قياسية، وغالبًا ما تأتي من شريط VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'صورة بدقة قياسية دون علامات على شريط، مثل DV.';

  @override
  String get durationUnderMinute => 'أقل من دقيقة';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعة',
      many: '$count ساعة',
      few: '$count ساعات',
      two: 'ساعتان',
      one: 'ساعة واحدة',
      zero: '$count ساعة',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: '$count دقيقة',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours و$minutes';
  }
}
