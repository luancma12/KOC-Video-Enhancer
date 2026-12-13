// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get openMovie => 'باز کردن ویدیو';

  @override
  String get undoTooltip => 'واگرد';

  @override
  String get redoTooltip => 'ازنو';

  @override
  String get openAnotherMovie => 'باز کردن ویدیوی دیگر';

  @override
  String get openAnotherMovieTooltip =>
      'خروجی گرفتن ادامه پیدا می‌کند، در حالی که ویدیوی دیگری را باز و تنظیم می‌کنید';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width × $height، $frameRate فریم در ثانیه';
  }

  @override
  String get addToExportQueue => 'افزودن به صف خروجی';

  @override
  String get exportEnhancedMovie => 'خروجی ویدیوی بهبودیافته';

  @override
  String get aboutTooltip => 'درباره‌ی Open Video Enhancer';

  @override
  String get language => 'زبان';

  @override
  String get languageSystemDefault => 'پیش‌فرض سیستم';

  @override
  String exportFileName(String name) {
    return '$name بهبودیافته';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'رایگان و متن‌باز با مجوز MIT. ابزارهای همراه برنامه مجوزهای خودشان را دارند که در «$viewLicenses» فهرست شده‌اند.';
  }

  @override
  String aboutMadeBy(String author) {
    return 'ساخته‌ی $author';
  }

  @override
  String get aboutWebsite => 'وب‌سایت';

  @override
  String get aboutSourceCode => 'کد منبع';

  @override
  String get welcomeTitle => 'ویدیو را اینجا رها کنید';

  @override
  String get welcomeDescription =>
      'هر ویدیویی، از انتقال فیلم یا VHS تا ضبط با گوشی، پاک‌سازی می‌شود، بدون آنکه حال‌وهوای رسانه‌ی اصلی‌اش از بین برود.';

  @override
  String get toolsTitle => 'ffmpeg لازم است';

  @override
  String get toolsBundledFailed =>
      'ffmpeg همراه Open Video Enhancer روی این رایانه اجرا نشد. می‌توانید به جای آن نسخه‌ی خودتان را نصب کنید.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer کارش را با ffmpeg انجام می‌دهد، یک ابزار ویدیویی رایگان و متن‌باز. نسخه‌ای را نصب کنید که libvidstab را داشته باشد، مثلاً از ffmpeg.org، و پوشه‌ای را که در آن قرار دارد انتخاب کنید.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer کارش را با ffmpeg انجام می‌دهد، یک ابزار ویدیویی رایگان و متن‌باز. نسخه‌ی کامل آن را با Homebrew نصب کنید، با اجرای این دستور در Terminal:';

  @override
  String get toolsPlainFormula =>
      'فرمول ساده‌ی ffmpeg هم کار می‌کند، با لرزش‌گیری ساده‌تر.';

  @override
  String get toolsCheckAgain => 'بررسی دوباره';

  @override
  String get toolsChooseFolder => 'انتخاب پوشه‌ی ffmpeg';

  @override
  String get navEnhance => 'بهبود';

  @override
  String get navQueue => 'صف';

  @override
  String get sectionCleanup => 'پاک‌سازی';

  @override
  String get sectionStabilize => 'لرزش‌گیری';

  @override
  String get sectionCharacter => 'اصالت';

  @override
  String get sectionDetail => 'جزئیات';

  @override
  String get sectionColor => 'رنگ';

  @override
  String get sectionFrame => 'کادر';

  @override
  String get sectionSound => 'صدا';

  @override
  String get sectionExportFormat => 'قالب خروجی';

  @override
  String get sectionFilter => 'فیلتر';

  @override
  String get noiseLabel => 'نویز';

  @override
  String get noiseHelp =>
      'نویزی را که از فریمی به فریم دیگر تغییر می‌کند حذف می‌کند.';

  @override
  String get noiseMethodLabel => 'روش نویزگیری';

  @override
  String get noiseMethodHelp =>
      '«سریع» هر فریم را به سمت فریم قبلی نرم می‌کند. «متعادل» فقط از پیکسل‌هایی که ثابت می‌مانند میانگین می‌گیرد. «بهترین» یک مرحله‌ی کندتر اضافه می‌کند که نقاط مشابه را درون هر فریم پیدا می‌کند. «جبران حرکت» حرکت را از فریمی به فریم دیگر دنبال می‌کند، پس دانه‌ی بسیار بیشتری را بدون مات‌شدن تصویر حذف می‌کند.';

  @override
  String get motionUnavailableNote =>
      'نویزگیری «جبران حرکت» به VapourSynth همراه برنامه نیاز دارد که در macOS به macOS 15 یا جدیدتر نیاز دارد. به جای آن از «بهترین» استفاده می‌شود.';

  @override
  String get colorNoiseLabel => 'نویز رنگی';

  @override
  String get colorNoiseHelp =>
      'لکه‌های رنگی و پخش‌شدگی رنگ را نرم می‌کند، بدون آنکه به جزئیات روشنایی دست بزند.';

  @override
  String get compressionBlocksLabel => 'بلوک‌های فشرده‌سازی';

  @override
  String get compressionBlocksHelp =>
      'لبه‌های بلوکی به‌جامانده از انتقال با بیت‌ریت پایین را نرم می‌کند.';

  @override
  String get dustLabel => 'گردوغبار و خراش';

  @override
  String get dustHelp =>
      'لکه‌هایی را که فقط در یک فریم ظاهر می‌شوند ترمیم می‌کند. ممکن است جزئیات کوچکی را هم که سریع حرکت می‌کنند حذف کند.';

  @override
  String get flickerLabel => 'سوسو';

  @override
  String get flickerHelp =>
      'روشنایی‌ای را که از فریمی به فریم دیگر بالا و پایین می‌رود یکنواخت می‌کند.';

  @override
  String get flickerDetail => 'یکنواخت کردن روشنایی';

  @override
  String get steadinessLabel => 'پایداری';

  @override
  String get steadinessHelp =>
      'لرزش دوربین را صاف می‌کند که به نویزگیری هم کمک می‌کند.';

  @override
  String get movingEdgesLabel => 'لبه‌های متحرک';

  @override
  String get movingEdgesHelp =>
      '«بزرگ‌نمایی» لبه‌هایی را که تصویر پایدارشده از آن‌ها فاصله می‌گیرد پنهان می‌کند. «پر کردن» تصویر را در آنجا تکرار می‌کند و «سیاه ماندن» آن‌ها را نشان می‌دهد.';

  @override
  String get deshakeNote =>
      'لرزش‌گیری ساده‌تری در حال استفاده است. برای روش دومرحله‌ای و پایدارتر، از ffmpeg دارای libvidstab، مانند ffmpeg-full از Homebrew، استفاده کنید.';

  @override
  String get keepTextureLabel => 'حفظ بافت';

  @override
  String get keepTextureHelp =>
      'بخشی از دانه و نویز اصلی را دوباره به تصویر برمی‌گرداند تا تصویر حالت مومی پیدا نکند.';

  @override
  String get addGrainLabel => 'افزودن دانه';

  @override
  String get addGrainHelp =>
      'دانه‌ای ریز و شبیه فیلم روی تصویر نهایی می‌گذارد.';

  @override
  String get cadenceLabel => 'ریتم اصلی';

  @override
  String get cadenceHelp =>
      'فریم‌های تکراری را حذف می‌کند تا حرکت با همان نرخ فریمی پخش شود که ویدیو با آن ضبط شده است.';

  @override
  String get cadenceNone => 'فریم تکراری پیدا نشد';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'از هر $cycle فریم، یکی تکراری است',
      one: 'از هر $cycle فریم، یکی تکراری است',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'سرعت فیلم‌برداری';

  @override
  String get recordedAtHelp =>
      'نرخ فریمی که فیلم با آن گرفته شده، برای 8 میلی‌متری اغلب 16 یا 18. فیلمی که با نرخ بالاتر اسکن شده تند پخش می‌شود؛ این گزینه تصویر و صدا را به سرعتی که ضبط شده‌اند برمی‌گرداند.';

  @override
  String recordedAtRate(int rate) {
    return '$rate فریم در ثانیه';
  }

  @override
  String get heightLabel => 'ارتفاع';

  @override
  String get heightHelp =>
      'ارتفاع ویدیوی خروجی. عرض از نسبت تصویر به دست می‌آید.';

  @override
  String get learnedUpscalingLabel => 'آپ‌اسکیل هوشمند';

  @override
  String get learnedUpscalingHelp =>
      'یک شبکه‌ی عصبی هنگام بزرگ‌کردن تصویر، جزئیات ریز مانند چشم، مو و لبه‌ها را دوباره می‌سازد و به این اندازه با بزرگ‌کردن معمولی ترکیب می‌شود. کند است، حدود چهار برابر مدت پخش ویدیو یا بیشتر. بهترین مقدار حدود 50 است.';

  @override
  String get upscalingNoGpuNote =>
      'آپ‌اسکیل هوشمند روی پردازنده‌ی گرافیکی این رایانه اجرا نشد، بنابراین از بزرگ‌کردن معمولی استفاده می‌شود.';

  @override
  String get upscalingMissingNote =>
      'آپ‌اسکیل هوشمند به Real-ESRGAN همراه برنامه نیاز دارد، بنابراین از بزرگ‌کردن معمولی استفاده می‌شود.';

  @override
  String get upscalingNoEnlargementNote =>
      'ارتفاع انتخاب‌شده تصویر را بزرگ نمی‌کند، پس آپ‌اسکیل هوشمند کاری انجام نمی‌دهد. ارتفاع بیشتری انتخاب کنید.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'برای کل ویدیو حدود $duration طول می‌کشد، $frames فریم با سرعت حدود $rate فریم در ثانیه.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'برای بخش انتخاب‌شده حدود $duration طول می‌کشد، $frames فریم با سرعت حدود $rate فریم در ثانیه.';
  }

  @override
  String get clarityLabel => 'شفافیت';

  @override
  String get clarityHelp => 'کنتراست بین نواحی مجاور را افزایش می‌دهد.';

  @override
  String get sharpenLabel => 'تیزکردن';

  @override
  String get sharpenHelp => 'لبه‌های ریز را پس از تغییر اندازه تیز می‌کند.';

  @override
  String get restoreColorsLabel => 'بازیابی رنگ‌ها';

  @override
  String get restoreColorsHelp =>
      'هر نما را اندازه می‌گیرد، ته‌رنگ آن را حذف می‌کند و گستره‌ی تونالیته‌اش را بازمی‌گرداند؛ برای فیلم رنگ‌پریده یا ته‌رنگ‌دار.';

  @override
  String get whiteBalanceLabel => 'تراز سفیدی';

  @override
  String get whiteBalanceHelp => 'ته‌رنگ را صحنه به صحنه به سمت خنثی می‌برد.';

  @override
  String get levelsLabel => 'سطوح';

  @override
  String get levelsHelp =>
      'سیاه‌ها و سفیدهای رنگ‌باخته را دوباره گسترش می‌دهد.';

  @override
  String get warmthLabel => 'گرمی';

  @override
  String get brightnessLabel => 'روشنایی';

  @override
  String get contrastLabel => 'کنتراست';

  @override
  String get saturationLabel => 'اشباع';

  @override
  String get midtonesLabel => 'میان‌تن‌ها';

  @override
  String get midtonesHelp => 'میانه‌ی گستره‌ی روشنایی را بالا یا پایین می‌برد.';

  @override
  String get blackBordersLabel => 'حاشیه‌های سیاه';

  @override
  String get blackBordersHelp =>
      'تصویر را به ناحیه‌ای که تصویر واقعی در آن است برش می‌دهد.';

  @override
  String get blackBordersNone => 'حاشیه‌ای پیدا نشد';

  @override
  String blackBordersFound(int width, int height) {
    return 'تصویر $width × $height است';
  }

  @override
  String get rotateLabel => 'چرخش';

  @override
  String get rotateHelp =>
      'تصویری را که وارونه فیلم‌برداری یا اسکن شده می‌چرخاند. حاشیه‌های سیاه و برش‌ها از تصویر چرخیده پیروی می‌کنند.';

  @override
  String get rotateNone => 'هیچ';

  @override
  String get rotateClockwise => '۹۰° ساعتگرد';

  @override
  String get rotateUpsideDown => '۱۸۰°';

  @override
  String get rotateCounterclockwise => '۹۰° پادساعتگرد';

  @override
  String get mirrorLabel => 'آینه';

  @override
  String get mirrorHelp =>
      'تصویر را از چپ به راست برمی‌گرداند، برای فیلمی که از سمت اشتباه اسکن شده است.';

  @override
  String get mirrorDetail => 'جابه‌جایی چپ و راست';

  @override
  String get aspectLabel => 'شکل';

  @override
  String get aspectHelp =>
      'شکلی که کل کادر با آن نمایش داده می‌شود. وقتی آدم‌ها بیش از حد لاغر یا پهن به نظر می‌رسند تغییرش دهید، مانند DV و DVD عریضی که 4:3 علامت خورده‌اند.';

  @override
  String get asStored => 'همان‌طور که ذخیره شده';

  @override
  String get trimTopLabel => 'برش بالا';

  @override
  String get trimBottomLabel => 'برش پایین';

  @override
  String get trimBottomHelp =>
      'خط لرزان پایین نوار یا لبه‌ی فریم بعدی فیلم را پنهان می‌کند.';

  @override
  String get trimLeftLabel => 'برش چپ';

  @override
  String get trimRightLabel => 'برش راست';

  @override
  String get deinterlaceLabel => 'دی‌اینترلیس';

  @override
  String get deinterlaceHelp =>
      'دو فیلد ویدیوی اینترلیس را به فریم‌های کامل تبدیل می‌کند و حرکت روان ویدیو را حفظ می‌کند.';

  @override
  String get deinterlaceAutomaticOn => 'خودکار (روشن)';

  @override
  String get deinterlaceAutomaticOff => 'خودکار (خاموش)';

  @override
  String get formatLabel => 'قالب';

  @override
  String get qualityLabel => 'کیفیت';

  @override
  String get qualityHelp =>
      'کیفیت بالاتر دانه‌ی بیشتری را حفظ می‌کند و فایل‌های بزرگ‌تری می‌سازد.';

  @override
  String get encodingLabel => 'کدگذاری';

  @override
  String get filterLabel => 'فیلتر';

  @override
  String get filterHelp =>
      'به تصویر نهایی حال‌وهوای خاصی می‌دهد. پس از همه‌ی تنظیمات دیگر اعمال می‌شود و در پیش‌نمایش دیده می‌شود.';

  @override
  String get filterStrengthLabel => 'شدت';

  @override
  String get filterStrengthHelp => 'میزان اعمال فیلتر.';

  @override
  String get lutNoFile => 'فایلی انتخاب نشده است.';

  @override
  String get lutChooseFile => 'انتخاب فایل';

  @override
  String get lutChangeFile => 'تغییر فایل';

  @override
  String get soundNone => 'این ویدیو صدا ندارد، پس چیزی برای پاک‌سازی نیست.';

  @override
  String get channelsLabel => 'کانال‌ها';

  @override
  String get channelsHelp =>
      'وقتی یک کانال بی‌صدا است، وزوز یا خش‌خش دارد، کانال دیگر را در هر دو طرف به کار می‌برد، یا هر دو را در یکی ترکیب می‌کند.';

  @override
  String get channelsAsRecorded => 'همان‌طور که ضبط شده';

  @override
  String get channelsLeft => 'فقط چپ';

  @override
  String get channelsRight => 'فقط راست';

  @override
  String get channelsMix => 'ترکیب هر دو';

  @override
  String get rumbleLabel => 'غرش';

  @override
  String get rumbleHelp =>
      'غرش بم ناشی از باد، جابه‌جایی دوربین و موتورها را حذف می‌کند.';

  @override
  String get rumbleDetail => 'حذف غرش';

  @override
  String get humLabel => 'وزوز برق';

  @override
  String get humHelp =>
      'وزوز شبکه‌ی برق و هارمونیک‌های آن را حذف می‌کند. «خودکار» در مکث‌ها به دنبال وزوز 50 Hz یا 60 Hz می‌گردد.';

  @override
  String get hissLabel => 'خش‌خش';

  @override
  String get hissHelp =>
      'خش‌خش یکنواخت نوار را، آن‌طور که در آرام‌ترین بخش آن شنیده می‌شود، کاهش می‌دهد. مقدارهای زیاد ممکن است صداها را نازک کنند.';

  @override
  String get whistleLabel => 'سوت خطوط';

  @override
  String get whistleHelp =>
      'سوت زیری را حذف می‌کند که خطوط تصویر دوربین فیلمبرداری یا تلویزیون به صدا نشت می‌دهند.';

  @override
  String get whistleDetail => 'حذف سوت';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'حذف سوت $frequency Hz';
  }

  @override
  String get pausesLabel => 'مکث‌ها';

  @override
  String get pausesHelp =>
      'نویزی را که بین کلمات و صداها باقی می‌ماند کاهش می‌دهد.';

  @override
  String get pausesDetail => 'آرام کردن مکث‌ها';

  @override
  String get loudnessLabel => 'بلندی صدا';

  @override
  String get loudnessHelp =>
      '«هم‌سطح‌سازی» ویدیو را با یک بهره‌ی ثابت به بلندی متداول می‌رساند و تفاوت بخش‌های آرام و بلند را حفظ می‌کند. «یکنواخت‌سازی» بخش‌های آرام را هم بالا می‌برد و بخش‌های بلند را پایین می‌آورد.';

  @override
  String get soundMeasuring => 'در حال اندازه‌گیری نویز و وزوز صدا.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'کف نویز $floor dB، وزوزی پیدا نشد.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'کف نویز $floor dB، وزوز $frequency Hz پیدا شد.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'صدا اندازه‌گیری نشد، بنابراین کاهش خش‌خش کف نویز $floor dB را فرض می‌کند.';
  }

  @override
  String get presets => 'پیش‌تنظیم‌ها';

  @override
  String get enhancement => 'میزان بهبود';

  @override
  String get choosePreset => 'انتخاب پیش‌تنظیم';

  @override
  String get presetSuggested => 'پیشنهادی';

  @override
  String presetSuggestedFor(String reason) {
    return 'پیشنهادی برای این ویدیو. $reason';
  }

  @override
  String get adjustedByHand => 'تنظیم دستی';

  @override
  String get withFilter => 'با فیلتر';

  @override
  String get backToPreset => 'بازگشت به پیش‌تنظیم';

  @override
  String get savePreset => 'ذخیره‌ی پیش‌تنظیم';

  @override
  String get deletePreset => 'حذف پیش‌تنظیم';

  @override
  String deletePresetQuestion(String name) {
    return 'پیش‌تنظیم «$name» حذف شود؟';
  }

  @override
  String get cancel => 'لغو';

  @override
  String get delete => 'حذف';

  @override
  String get save => 'ذخیره';

  @override
  String get overwrite => 'بازنویسی';

  @override
  String get presetName => 'نام';

  @override
  String get presetBuiltInError =>
      'پیش‌تنظیم‌های داخلی را نمی‌توان بازنویسی کرد.';

  @override
  String presetOverwrites(String name) {
    return 'پیش‌تنظیم «$name» شما را بازنویسی می‌کند.';
  }

  @override
  String get mediumFilm => 'فیلم 8 میلی‌متری';

  @override
  String get mediumFilm16 => 'فیلم 16 میلی‌متری';

  @override
  String get mediumVideo8 => 'Video8 و Hi8';

  @override
  String get mediumDigitalCamera => 'دوربین دیجیتال قدیمی';

  @override
  String get mediumRecent => 'گوشی یا دوربین جدید';

  @override
  String get strengthGentle => 'ملایم';

  @override
  String get strengthBalanced => 'متعادل';

  @override
  String get strengthStrong => 'قوی';

  @override
  String get denoiseFast => 'سریع';

  @override
  String get denoiseBalanced => 'متعادل';

  @override
  String get denoiseBest => 'بهترین';

  @override
  String get denoiseMotion => 'جبران حرکت';

  @override
  String get deinterlaceAutomatic => 'خودکار';

  @override
  String get deinterlaceAlways => 'همیشه';

  @override
  String get deinterlaceNever => 'هرگز';

  @override
  String get edgesZoom => 'بزرگ‌نمایی';

  @override
  String get edgesFill => 'پر کردن';

  @override
  String get edgesBlack => 'سیاه ماندن';

  @override
  String get humOff => 'خاموش';

  @override
  String get humAutomatic => 'خودکار';

  @override
  String get loudnessOff => 'خاموش';

  @override
  String get loudnessMatch => 'هم‌سطح‌سازی';

  @override
  String get loudnessEvenOut => 'یکنواخت‌سازی';

  @override
  String get heightOriginal => 'اصلی';

  @override
  String codecHardware(String codec) {
    return '$codec (سخت‌افزاری)';
  }

  @override
  String get speedFast => 'سریع';

  @override
  String get speedBalanced => 'متعادل';

  @override
  String get speedSmallest => 'کوچک‌ترین فایل';

  @override
  String get lookGroupWarm => 'گرم';

  @override
  String get lookGroupCool => 'سرد';

  @override
  String get lookGroupVintage => 'وینتیج';

  @override
  String get lookGroupFilm => 'فیلم';

  @override
  String get lookGroupBlackAndWhite => 'سیاه و سفید';

  @override
  String get lookGroupCinematic => 'سینمایی';

  @override
  String get lookGroupVivid => 'زنده';

  @override
  String get lookGroupCustom => 'سفارشی';

  @override
  String get lookNone => 'هیچ';

  @override
  String get lookGoldenHour => 'ساعت طلایی';

  @override
  String get lookSepia => 'سپیا';

  @override
  String get lookSunset => 'غروب';

  @override
  String get lookNordic => 'نوردیک';

  @override
  String get lookMoonlight => 'مهتاب';

  @override
  String get lookArctic => 'قطبی';

  @override
  String get lookFaded => 'رنگ‌پریده';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'دهه‌ی هفتاد';

  @override
  String get lookInstant => 'عکس فوری';

  @override
  String get lookSlideFilm => 'فیلم اسلاید';

  @override
  String get lookNegativeFilm => 'فیلم نگاتیو';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'خنثی';

  @override
  String get lookHighContrast => 'کنتراست بالا';

  @override
  String get lookSilvery => 'نقره‌ای';

  @override
  String get lookNoir => 'نوآر';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'پرجلوه';

  @override
  String get lookCustom => 'فایل LUT خودتان';

  @override
  String get progressAnalyzing => 'تحلیل حرکت دوربین';

  @override
  String get progressMeasuringColors => 'اندازه‌گیری رنگ‌ها';

  @override
  String get progressPreparing => 'آماده‌سازی فریم‌ها';

  @override
  String get progressEnhancing => 'در حال بهبود';

  @override
  String get progressPreview => 'رندر پیش‌نمایش';

  @override
  String get progressUpscaling => 'آپ‌اسکیل';

  @override
  String get measuringMovie => 'اندازه‌گیری ویدیو';

  @override
  String get renderingFirstPreview => 'رندر نخستین پیش‌نمایش';

  @override
  String get loadingClip => 'بارگذاری کلیپ';

  @override
  String get renderingPreviewClip => 'رندر کلیپ پیش‌نمایش';

  @override
  String get play => 'پخش';

  @override
  String get pause => 'مکث';

  @override
  String get resume => 'ادامه';

  @override
  String get close => 'بستن';

  @override
  String get original => 'اصلی';

  @override
  String get enhanced => 'بهبودیافته';

  @override
  String playPreview(int seconds) {
    return 'پخش پیش‌نمایش $seconds ثانیه‌ای';
  }

  @override
  String get backToStillFrame => 'بازگشت به تصویر ثابت';

  @override
  String get exportingWholeMovie => 'خروجی گرفتن از کل ویدیو';

  @override
  String exportingRange(String start, String end) {
    return 'خروجی گرفتن از $start تا $end';
  }

  @override
  String get startHere => 'شروع از اینجا';

  @override
  String get endHere => 'پایان در اینجا';

  @override
  String get exportWholeMovie => 'خروجی از کل ویدیو';

  @override
  String get exportQueue => 'صف خروجی';

  @override
  String get exportQueueHelp =>
      'خروجی‌ها یکی‌یکی از بالا اجرا می‌شوند. برای تغییر ترتیب، آن‌ها را بکشید.';

  @override
  String get clearFinished => 'پاک کردن تمام‌شده‌ها';

  @override
  String queueFromInto(String source, String folder) {
    return 'از $source به $folder';
  }

  @override
  String get cancelAndRemove => 'لغو و حذف';

  @override
  String get remove => 'حذف';

  @override
  String timeLeft(String time) {
    return '$time مانده';
  }

  @override
  String get queueStarting => 'در حال شروع';

  @override
  String queueWaiting(int place, String duration) {
    return 'در انتظار، نوبت $place در صف، $duration ویدیو';
  }

  @override
  String get statusPaused => 'متوقف‌شده';

  @override
  String get statusDone => 'انجام شد';

  @override
  String get statusFailed => 'ناموفق';

  @override
  String exportingFile(String file) {
    return 'در حال خروجی گرفتن از $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'در حال خروجی گرفتن از $file در پس‌زمینه';
  }

  @override
  String pausedFile(String file) {
    return '$file متوقف شد';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file در پس‌زمینه متوقف شد';
  }

  @override
  String get openAnotherMeanwhile =>
      'در این فاصله می‌توانید ویدیوی دیگری باز کنید';

  @override
  String framesPerSecond(String rate) {
    return '$rate فریم در ثانیه';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد دیگر در صف',
      one: '1 مورد دیگر در صف',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path ذخیره شد';
  }

  @override
  String get revealInFinder => 'نمایش در Finder';

  @override
  String get revealInExplorer => 'نمایش در کاوشگر فایل';

  @override
  String get revealInFolder => 'نمایش در پوشه';

  @override
  String updateAvailable(String version) {
    return 'نسخه‌ی $version از Open Video Enhancer در دسترس است.';
  }

  @override
  String get download => 'دانلود';

  @override
  String get fileTypeMovies => 'ویدیوها';

  @override
  String get fileTypeLuts => '3D LUTها';

  @override
  String errorExportFailed(String file) {
    return 'خروجی گرفتن از $file ناموفق بود.';
  }

  @override
  String errorOpen(String file) {
    return '$file باز نشد.';
  }

  @override
  String errorLut(String file) {
    return 'نمی‌توان از $file به عنوان فیلتر استفاده کرد.';
  }

  @override
  String get errorMeasure => 'بخش انتخاب‌شده اندازه‌گیری نشد.';

  @override
  String get errorPreviewClip => 'کلیپ پیش‌نمایش رندر نشد.';

  @override
  String get errorPreview => 'پیش‌نمایش رندر نشد.';

  @override
  String get errorOverwriteOriginal =>
      'نام دیگری انتخاب کنید. ویدیوی اصلی هرگز بازنویسی نمی‌شود.';

  @override
  String errorQueueCollision(String file) {
    return 'خروجی دیگری در صف از قبل در $file می‌نویسد. نام دیگری انتخاب کنید.';
  }

  @override
  String get reasonDv => 'فایل حاوی ویدیوی DV است.';

  @override
  String reasonSilentFilm(int rate) {
    return 'بی‌صدا با $rate فریم در ثانیه، مانند اسکن فیلم.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'با $rate فریم در ثانیه پخش می‌شود، مانند فیلم صدادار.';
  }

  @override
  String get reasonHeadSwitching =>
      'ردیف‌های پایینی مانند سوئیچ هد نوار ویدیو به هم می‌ریزند.';

  @override
  String reasonSlowCamera(int rate) {
    return 'تصویری کوچک با $rate فریم در ثانیه، مانند دوربین دیجیتال قدیمی.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'تصویری کوچک که با $codec ذخیره شده، مانند دوربین دیجیتال قدیمی.';
  }

  @override
  String get reasonTapeColorNoise =>
      'رنگ‌ها به اندازه‌ی نوار ویدیوی آنالوگ نویز دارند.';

  @override
  String get reasonDvd => 'فایل حاوی ویدیوی MPEG-2 است، مانند DVD.';

  @override
  String reasonSharp(int height) {
    return 'تصویری واضح با $height خط، بدون نشانه‌ای از نوار.';
  }

  @override
  String get reasonStandardDefinition =>
      'تصویری با وضوح استاندارد که اغلب از VHS می‌آید.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'تصویری با وضوح استاندارد بدون نشانه‌ای از نوار، مانند DV.';

  @override
  String get durationUnderMinute => 'کمتر از یک دقیقه';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعت',
      one: '1 ساعت',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقیقه',
      one: '1 دقیقه',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours و $minutes';
  }
}
