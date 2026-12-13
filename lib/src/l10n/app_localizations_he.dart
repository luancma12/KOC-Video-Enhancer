// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get openMovie => 'פתיחת סרטון';

  @override
  String get undoTooltip => 'ביטול';

  @override
  String get redoTooltip => 'ביצוע מחדש';

  @override
  String get openAnotherMovie => 'פתיחת סרטון נוסף';

  @override
  String get openAnotherMovieTooltip =>
      'הייצוא ממשיך לרוץ בזמן שפותחים ומגדירים סרטון נוסף';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width × $height, $frameRate פריימים לשנייה';
  }

  @override
  String get addToExportQueue => 'הוספה לתור הייצוא';

  @override
  String get exportEnhancedMovie => 'ייצוא הסרטון המשופר';

  @override
  String get aboutTooltip => 'אודות Open Video Enhancer';

  @override
  String get language => 'שפה';

  @override
  String get languageSystemDefault => 'ברירת המחדל של המערכת';

  @override
  String exportFileName(String name) {
    return '$name משופר';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'חינמי וקוד פתוח ברישיון MIT. הכלים המצורפים שומרים על הרישיונות שלהם, המפורטים תחת \"$viewLicenses\".';
  }

  @override
  String aboutMadeBy(String author) {
    return 'נוצר על ידי $author';
  }

  @override
  String get aboutWebsite => 'אתר';

  @override
  String get aboutSourceCode => 'קוד מקור';

  @override
  String get welcomeTitle => 'גוררים סרטון לכאן';

  @override
  String get welcomeDescription =>
      'כל סרטון, מהעברה של פילם או VHS ועד הקלטה בטלפון, מנוקה בלי לאבד את המראה של המדיה המקורית.';

  @override
  String get toolsTitle => 'נדרש ffmpeg';

  @override
  String get toolsBundledFailed =>
      'ה-ffmpeg שמגיע עם Open Video Enhancer לא הצליח לפעול במחשב הזה. אפשר להתקין במקומו עותק משלכם.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer עושה את עבודתו בעזרת ffmpeg, כלי וידאו חינמי וקוד פתוח. יש להתקין גרסה שכוללת את libvidstab, למשל מ-ffmpeg.org, ולבחור את התיקייה שבה היא נמצאת.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer עושה את עבודתו בעזרת ffmpeg, כלי וידאו חינמי וקוד פתוח. כדי להתקין את הגרסה המלאה עם Homebrew, יש להריץ את הפקודה הבאה במסוף:';

  @override
  String get toolsPlainFormula =>
      'גם ה-formula הרגילה של ffmpeg עובדת, עם ייצוב פשוט יותר.';

  @override
  String get toolsCheckAgain => 'בדיקה חוזרת';

  @override
  String get toolsChooseFolder => 'בחירת התיקייה של ffmpeg';

  @override
  String get navEnhance => 'שיפור';

  @override
  String get navQueue => 'תור';

  @override
  String get sectionCleanup => 'ניקוי';

  @override
  String get sectionStabilize => 'ייצוב';

  @override
  String get sectionCharacter => 'אופי';

  @override
  String get sectionDetail => 'פרטים';

  @override
  String get sectionColor => 'צבע';

  @override
  String get sectionFrame => 'מסגרת';

  @override
  String get sectionSound => 'שמע';

  @override
  String get sectionExportFormat => 'פורמט ייצוא';

  @override
  String get sectionFilter => 'פילטר';

  @override
  String get noiseLabel => 'רעש';

  @override
  String get noiseHelp => 'מסיר רעש שמשתנה מפריים לפריים.';

  @override
  String get noiseMethodLabel => 'שיטת ניקוי רעש';

  @override
  String get noiseMethodHelp =>
      '\"מהיר\" מחליק כל פריים לעבר הפריים שלפניו. \"מאוזן\" ממצע רק פיקסלים שנשארים במקום. \"הטוב ביותר\" מוסיף מעבר איטי יותר שמוצא אזורים דומים בתוך כל פריים. \"פיצוי תנועה\" עוקב אחר התנועה מפריים לפריים, ולכן מסיר הרבה יותר גרעיניות בלי למרוח את התמונה.';

  @override
  String get motionUnavailableNote =>
      'ניקוי רעש עם \"פיצוי תנועה\" דורש את VapourSynth שמגיע עם האפליקציה, וב-macOS הוא דורש macOS 15 ואילך. במקומו נעשה שימוש ב\"הטוב ביותר\".';

  @override
  String get colorNoiseLabel => 'רעש צבע';

  @override
  String get colorNoiseHelp =>
      'מחליק כתמי צבע ומריחות צבע בלי לגעת בפרטי הבהירות.';

  @override
  String get compressionBlocksLabel => 'בלוקי דחיסה';

  @override
  String get compressionBlocksHelp =>
      'מרכך את קצוות הבלוקים שנותרו מהעברה בקצב סיביות נמוך.';

  @override
  String get dustLabel => 'אבק ושריטות';

  @override
  String get dustHelp =>
      'מתקן כתמים שמופיעים בפריים אחד בלבד. עלול להסיר גם פרטים קטנים שזזים מהר.';

  @override
  String get flickerLabel => 'הבהוב';

  @override
  String get flickerHelp => 'מאזן בהירות שעולה ויורדת מפריים לפריים.';

  @override
  String get flickerDetail => 'איזון הבהירות';

  @override
  String get steadinessLabel => 'יציבות';

  @override
  String get steadinessHelp =>
      'מחליק רעידות של המצלמה, מה שעוזר גם לניקוי הרעש.';

  @override
  String get movingEdgesLabel => 'קצוות זזים';

  @override
  String get movingEdgesHelp =>
      '\"זום פנימה\" מסתיר את הקצוות שהתמונה המיוצבת מתרחקת מהם. \"מילוי\" חוזר על התמונה באזורים האלה, ו\"השארה בשחור\" מציג אותם.';

  @override
  String get deshakeNote =>
      'נעשה שימוש בייצוב פשוט יותר. לשיטה היציבה יותר בשני מעברים, יש להשתמש ב-ffmpeg עם libvidstab, כמו ffmpeg-full מ-Homebrew.';

  @override
  String get keepTextureLabel => 'שמירת מרקם';

  @override
  String get keepTextureHelp =>
      'מחזיר לתמונה חלק מהגרעיניות והרעש המקוריים, כדי שהיא לא תיראה כמו שעווה.';

  @override
  String get addGrainLabel => 'הוספת גרעיניות';

  @override
  String get addGrainHelp =>
      'מוסיף גרעיניות עדינה דמוית פילם על התמונה הסופית.';

  @override
  String get cadenceLabel => 'קצב מקורי';

  @override
  String get cadenceHelp =>
      'משמיט פריימים חוזרים כדי שהתנועה תרוץ בקצב הפריימים שבו הסרטון צולם.';

  @override
  String get cadenceNone => 'לא נמצאו פריימים חוזרים';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'פריים אחד מכל $cycle פריימים חוזר',
      two: 'פריים אחד מכל $cycle פריימים חוזר',
      one: 'פריים אחד מכל $cycle חוזר',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'צולם במהירות';

  @override
  String get recordedAtHelp =>
      'קצב הפריימים שבו צולם הסרט, לרוב 16 או 18 ב־8 מ\"מ. סרט שנסרק בקצב גבוה יותר מתנגן מהר מדי; זה מחזיר את התמונה ואת השמע למהירות שבה הוקלטו.';

  @override
  String recordedAtRate(int rate) {
    return '$rate פריימים לשנייה';
  }

  @override
  String get heightLabel => 'גובה';

  @override
  String get heightHelp => 'הגובה של הסרטון המיוצא. הרוחב נגזר מצורת התמונה.';

  @override
  String get learnedUpscalingLabel => 'הגדלה חכמה';

  @override
  String get learnedUpscalingHelp =>
      'רשת עצבית משרטטת מחדש פרטים עדינים כמו עיניים, שיער וקצוות בזמן הגדלת התמונה, ומשולבת בהגדלה הרגילה בשיעור הזה. התהליך איטי, בערך פי ארבעה מאורך הסרטון או יותר. הכי טוב סביב 50.';

  @override
  String get upscalingNoGpuNote =>
      'ההגדלה החכמה לא הצליחה לפעול על המעבד הגרפי של המחשב הזה, ולכן נעשה שימוש בהגדלה הרגילה.';

  @override
  String get upscalingMissingNote =>
      'ההגדלה החכמה דורשת את Real-ESRGAN שמגיע עם האפליקציה, ולכן נעשה שימוש בהגדלה הרגילה.';

  @override
  String get upscalingNoEnlargementNote =>
      'הגובה שנבחר לא מגדיל את התמונה, ולכן להגדלה החכמה אין השפעה. יש לבחור גובה גדול יותר.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'נמשך בערך $duration לכל הסרטון, $frames פריימים בקצב של כ-$rate פריימים לשנייה.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'נמשך בערך $duration לקטע שנבחר, $frames פריימים בקצב של כ-$rate פריימים לשנייה.';
  }

  @override
  String get clarityLabel => 'צלילות';

  @override
  String get clarityHelp => 'מגביר את הניגודיות בין אזורים סמוכים.';

  @override
  String get sharpenLabel => 'חידוד';

  @override
  String get sharpenHelp => 'מחדד קצוות עדינים אחרי שינוי הגודל.';

  @override
  String get restoreColorsLabel => 'שחזור צבעים';

  @override
  String get restoreColorsHelp =>
      'מודד כל שוט, מסיר את גוון הצבע שלו ומשחזר את טווח הטונים שלו, לפילם דהוי או צבוע.';

  @override
  String get whiteBalanceLabel => 'איזון לבן';

  @override
  String get whiteBalanceHelp => 'מושך גוון צבע לעבר ניטרלי, סצנה אחר סצנה.';

  @override
  String get levelsLabel => 'רמות';

  @override
  String get levelsHelp => 'מותח שחורים ולבנים דהויים בחזרה החוצה.';

  @override
  String get warmthLabel => 'חמימות';

  @override
  String get brightnessLabel => 'בהירות';

  @override
  String get contrastLabel => 'ניגודיות';

  @override
  String get saturationLabel => 'רוויה';

  @override
  String get midtonesLabel => 'גווני ביניים';

  @override
  String get midtonesHelp => 'מעלה או מוריד את אמצע טווח הבהירות.';

  @override
  String get blackBordersLabel => 'שוליים שחורים';

  @override
  String get blackBordersHelp => 'חותך לאזור שמכיל את התמונה.';

  @override
  String get blackBordersNone => 'לא נמצאו שוליים';

  @override
  String blackBordersFound(int width, int height) {
    return 'התמונה בגודל $width × $height';
  }

  @override
  String get rotateLabel => 'סיבוב';

  @override
  String get rotateHelp =>
      'מסובב תמונה שצולמה או נסרקה הפוך. השוליים השחורים והחיתוכים עוקבים אחרי התמונה המסובבת.';

  @override
  String get rotateNone => 'ללא';

  @override
  String get rotateClockwise => '90° עם כיוון השעון';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° נגד כיוון השעון';

  @override
  String get mirrorLabel => 'מראה';

  @override
  String get mirrorHelp =>
      'הופך את התמונה משמאל לימין, לסרט שנסרק מהצד הלא נכון.';

  @override
  String get mirrorDetail => 'החלפת שמאל וימין';

  @override
  String get aspectLabel => 'צורה';

  @override
  String get aspectHelp =>
      'הצורה שבה מוצגת המסגרת כולה. שנו אותה כשאנשים נראים צרים או רחבים מדי, כמו ב־DV וב־DVD רחבי מסך המסומנים כ־4:3.';

  @override
  String get asStored => 'כפי שנשמר';

  @override
  String get trimTopLabel => 'חיתוך למעלה';

  @override
  String get trimBottomLabel => 'חיתוך למטה';

  @override
  String get trimBottomHelp =>
      'מסתיר את הקו המהבהב בתחתית של קלטת או את הקצה של פריים הפילם הבא.';

  @override
  String get trimLeftLabel => 'חיתוך משמאל';

  @override
  String get trimRightLabel => 'חיתוך מימין';

  @override
  String get deinterlaceLabel => 'ביטול שזירה';

  @override
  String get deinterlaceHelp =>
      'הופך את שני השדות של וידאו שזור לפריימים שלמים, ושומר על התנועה הרציפה של וידאו.';

  @override
  String get deinterlaceAutomaticOn => 'אוטומטי (פועל)';

  @override
  String get deinterlaceAutomaticOff => 'אוטומטי (כבוי)';

  @override
  String get formatLabel => 'פורמט';

  @override
  String get qualityLabel => 'איכות';

  @override
  String get qualityHelp =>
      'איכות גבוהה יותר שומרת יותר גרעיניות ויוצרת קבצים גדולים יותר.';

  @override
  String get encodingLabel => 'קידוד';

  @override
  String get filterLabel => 'פילטר';

  @override
  String get filterHelp =>
      'נותן לתמונה הסופית מראה. הוא מוחל אחרי כל שאר ההגדרות ומופיע בתצוגה המקדימה.';

  @override
  String get filterStrengthLabel => 'עוצמה';

  @override
  String get filterStrengthHelp => 'כמה חזק הפילטר מוחל.';

  @override
  String get lutNoFile => 'לא נבחר קובץ.';

  @override
  String get lutChooseFile => 'בחירת קובץ';

  @override
  String get lutChangeFile => 'החלפת קובץ';

  @override
  String get soundNone => 'לסרטון הזה אין שמע, כך שאין מה לנקות.';

  @override
  String get channelsLabel => 'ערוצים';

  @override
  String get channelsHelp =>
      'משתמש בערוץ אחד בשני הצדדים כשהשני שקט, מזמזם או מרשרש, או מערבב את שניהם לאחד.';

  @override
  String get channelsAsRecorded => 'כפי שהוקלט';

  @override
  String get channelsLeft => 'שמאל בלבד';

  @override
  String get channelsRight => 'ימין בלבד';

  @override
  String get channelsMix => 'ערבוב שניהם';

  @override
  String get rumbleLabel => 'רעש נמוך';

  @override
  String get rumbleHelp => 'מסיר רעש עמוק ונמוך של רוח, טלטול המצלמה ומנועים.';

  @override
  String get rumbleDetail => 'הסרת רעש נמוך';

  @override
  String get humLabel => 'זמזום חשמל';

  @override
  String get humHelp =>
      'מסיר את הזמזום של רשת החשמל ואת ההרמוניות שלו. \"אוטומטי\" מאזין להפסקות ומחפש זמזום של 50 Hz או 60 Hz.';

  @override
  String get hissLabel => 'רחש';

  @override
  String get hissHelp =>
      'מפחית את הרחש הקבוע של הקלטת, כפי שהוא נשמע בקטע השקט ביותר שלה. ערכים גבוהים עלולים לגרום לקולות להישמע דקים.';

  @override
  String get whistleLabel => 'שריקת קווים';

  @override
  String get whistleHelp =>
      'מסיר את השריקה הגבוהה שקווי התמונה של מצלמת וידאו או טלוויזיה מדליפים לשמע.';

  @override
  String get whistleDetail => 'הסרת השריקה';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'הסרת השריקה של $frequency Hz';
  }

  @override
  String get pausesLabel => 'הפסקות';

  @override
  String get pausesHelp => 'מנמיך את הרעש שנשאר בין מילים וצלילים.';

  @override
  String get pausesDetail => 'השקטת ההפסקות';

  @override
  String get loudnessLabel => 'עוצמת קול';

  @override
  String get loudnessHelp =>
      '\"התאמה\" מביאה את הסרטון לעוצמה מקובלת בעזרת הגבר קבוע אחד, ושומרת על ההבדל בין קטעים שקטים לרועשים. \"איזון\" גם מגביר קטעים שקטים ומנמיך קטעים רועשים.';

  @override
  String get soundMeasuring => 'מודד את הרעש והזמזום של השמע.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'רצפת רעש $floor dB, לא נמצא זמזום.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'רצפת רעש $floor dB, נמצא זמזום של $frequency Hz.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'לא ניתן היה למדוד את השמע, ולכן הפחתת הרחש מניחה רצפת רעש של $floor dB.';
  }

  @override
  String get presets => 'הגדרות מוכנות';

  @override
  String get enhancement => 'עוצמת השיפור';

  @override
  String get choosePreset => 'בחירת הגדרה מוכנה';

  @override
  String get presetSuggested => 'מומלץ';

  @override
  String presetSuggestedFor(String reason) {
    return 'מומלץ לסרטון הזה. $reason';
  }

  @override
  String get adjustedByHand => 'כוונן ידנית';

  @override
  String get withFilter => 'עם פילטר';

  @override
  String get backToPreset => 'חזרה להגדרה המוכנה';

  @override
  String get savePreset => 'שמירת הגדרה מוכנה';

  @override
  String get deletePreset => 'מחיקת הגדרה מוכנה';

  @override
  String deletePresetQuestion(String name) {
    return 'למחוק את ההגדרה המוכנה \"$name\"?';
  }

  @override
  String get cancel => 'ביטול';

  @override
  String get delete => 'מחיקה';

  @override
  String get save => 'שמירה';

  @override
  String get overwrite => 'החלפה';

  @override
  String get presetName => 'שם';

  @override
  String get presetBuiltInError => 'אי אפשר להחליף הגדרות מוכנות מובנות.';

  @override
  String presetOverwrites(String name) {
    return 'מחליף את ההגדרה המוכנה שלכם \"$name\".';
  }

  @override
  String get mediumFilm => 'פילם 8 מ״מ';

  @override
  String get mediumFilm16 => 'פילם 16 מ״מ';

  @override
  String get mediumVideo8 => 'Video8 ו-Hi8';

  @override
  String get mediumDigitalCamera => 'מצלמה דיגיטלית ישנה';

  @override
  String get mediumRecent => 'טלפון או מצלמה חדשה';

  @override
  String get strengthGentle => 'עדין';

  @override
  String get strengthBalanced => 'מאוזן';

  @override
  String get strengthStrong => 'חזק';

  @override
  String get denoiseFast => 'מהיר';

  @override
  String get denoiseBalanced => 'מאוזן';

  @override
  String get denoiseBest => 'הטוב ביותר';

  @override
  String get denoiseMotion => 'פיצוי תנועה';

  @override
  String get deinterlaceAutomatic => 'אוטומטי';

  @override
  String get deinterlaceAlways => 'תמיד';

  @override
  String get deinterlaceNever => 'אף פעם';

  @override
  String get edgesZoom => 'זום פנימה';

  @override
  String get edgesFill => 'מילוי';

  @override
  String get edgesBlack => 'השארה בשחור';

  @override
  String get humOff => 'כבוי';

  @override
  String get humAutomatic => 'אוטומטי';

  @override
  String get loudnessOff => 'כבויה';

  @override
  String get loudnessMatch => 'התאמה';

  @override
  String get loudnessEvenOut => 'איזון';

  @override
  String get heightOriginal => 'מקורי';

  @override
  String codecHardware(String codec) {
    return '$codec (חומרה)';
  }

  @override
  String get speedFast => 'מהיר';

  @override
  String get speedBalanced => 'מאוזן';

  @override
  String get speedSmallest => 'הקובץ הקטן ביותר';

  @override
  String get lookGroupWarm => 'חם';

  @override
  String get lookGroupCool => 'קר';

  @override
  String get lookGroupVintage => 'וינטג׳';

  @override
  String get lookGroupFilm => 'פילם';

  @override
  String get lookGroupBlackAndWhite => 'שחור-לבן';

  @override
  String get lookGroupCinematic => 'קולנועי';

  @override
  String get lookGroupVivid => 'עז';

  @override
  String get lookGroupCustom => 'מותאם אישית';

  @override
  String get lookNone => 'ללא';

  @override
  String get lookGoldenHour => 'שעת הזהב';

  @override
  String get lookSepia => 'ספיה';

  @override
  String get lookSunset => 'שקיעה';

  @override
  String get lookNordic => 'נורדי';

  @override
  String get lookMoonlight => 'אור ירח';

  @override
  String get lookArctic => 'ארקטי';

  @override
  String get lookFaded => 'דהוי';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'שנות ה-70';

  @override
  String get lookInstant => 'צילום מיידי';

  @override
  String get lookSlideFilm => 'פילם שקופיות';

  @override
  String get lookNegativeFilm => 'פילם נגטיב';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'ניטרלי';

  @override
  String get lookHighContrast => 'ניגודיות גבוהה';

  @override
  String get lookSilvery => 'כסוף';

  @override
  String get lookNoir => 'נואר';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'עוצמתי';

  @override
  String get lookCustom => 'קובץ LUT משלכם';

  @override
  String get progressAnalyzing => 'ניתוח תנועת המצלמה';

  @override
  String get progressMeasuringColors => 'מדידת הצבעים';

  @override
  String get progressPreparing => 'הכנת הפריימים';

  @override
  String get progressEnhancing => 'משפר';

  @override
  String get progressPreview => 'עיבוד התצוגה המקדימה';

  @override
  String get progressUpscaling => 'הגדלה';

  @override
  String get measuringMovie => 'מדידת הסרטון';

  @override
  String get renderingFirstPreview => 'עיבוד התצוגה המקדימה הראשונה';

  @override
  String get loadingClip => 'טעינת הקליפ';

  @override
  String get renderingPreviewClip => 'עיבוד קליפ התצוגה המקדימה';

  @override
  String get play => 'הפעלה';

  @override
  String get pause => 'השהיה';

  @override
  String get resume => 'המשך';

  @override
  String get close => 'סגירה';

  @override
  String get original => 'מקור';

  @override
  String get enhanced => 'משופר';

  @override
  String playPreview(int seconds) {
    return 'הפעלת תצוגה מקדימה של $seconds שניות';
  }

  @override
  String get backToStillFrame => 'חזרה לתמונה סטטית';

  @override
  String get exportingWholeMovie => 'ייצוא הסרטון כולו';

  @override
  String exportingRange(String start, String end) {
    return 'ייצוא מ-$start עד $end';
  }

  @override
  String get startHere => 'התחלה כאן';

  @override
  String get endHere => 'סיום כאן';

  @override
  String get exportWholeMovie => 'ייצוא הסרטון כולו';

  @override
  String get exportQueue => 'תור ייצוא';

  @override
  String get exportQueueHelp =>
      'הייצואים רצים אחד אחרי השני מלמעלה. אפשר לגרור אותם כדי לשנות את הסדר.';

  @override
  String get clearFinished => 'ניקוי שהושלמו';

  @override
  String queueFromInto(String source, String folder) {
    return 'מ-$source אל $folder';
  }

  @override
  String get cancelAndRemove => 'ביטול והסרה';

  @override
  String get remove => 'הסרה';

  @override
  String timeLeft(String time) {
    return 'נותרו $time';
  }

  @override
  String get queueStarting => 'מתחיל';

  @override
  String queueWaiting(int place, String duration) {
    return 'ממתין, מקום $place בתור, $duration של סרטון';
  }

  @override
  String get statusPaused => 'מושהה';

  @override
  String get statusDone => 'הושלם';

  @override
  String get statusFailed => 'נכשל';

  @override
  String exportingFile(String file) {
    return 'מייצא את $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'מייצא את $file ברקע';
  }

  @override
  String pausedFile(String file) {
    return '$file הושהה';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file הושהה ברקע';
  }

  @override
  String get openAnotherMeanwhile => 'בינתיים אפשר לפתוח סרטון נוסף';

  @override
  String framesPerSecond(String rate) {
    return '$rate פריימים לשנייה';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עוד $count בתור',
      two: 'עוד שניים בתור',
      one: 'עוד אחד בתור',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'נשמר: $path';
  }

  @override
  String get revealInFinder => 'הצגה ב-Finder';

  @override
  String get revealInExplorer => 'הצגה בסייר הקבצים';

  @override
  String get revealInFolder => 'הצגה בתיקייה';

  @override
  String updateAvailable(String version) {
    return 'גרסה $version של Open Video Enhancer זמינה.';
  }

  @override
  String get download => 'הורדה';

  @override
  String get fileTypeMovies => 'סרטונים';

  @override
  String get fileTypeLuts => 'קובצי 3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'הייצוא של $file נכשל.';
  }

  @override
  String errorOpen(String file) {
    return 'לא ניתן לפתוח את $file.';
  }

  @override
  String errorLut(String file) {
    return 'לא ניתן להשתמש ב-$file כפילטר.';
  }

  @override
  String get errorMeasure => 'לא ניתן למדוד את הקטע שנבחר.';

  @override
  String get errorPreviewClip => 'לא ניתן לעבד את קליפ התצוגה המקדימה.';

  @override
  String get errorPreview => 'לא ניתן לעבד את התצוגה המקדימה.';

  @override
  String get errorOverwriteOriginal =>
      'יש לבחור שם אחר. הסרטון המקורי אף פעם לא נדרס.';

  @override
  String errorQueueCollision(String file) {
    return 'ייצוא אחר בתור כבר כותב אל $file. יש לבחור שם אחר.';
  }

  @override
  String get reasonDv => 'הקובץ מכיל וידאו DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'ללא קול ב-$rate פריימים לשנייה, כמו סריקה של פילם.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'רץ ב-$rate פריימים לשנייה, כמו פילם עם פס קול.';
  }

  @override
  String get reasonHeadSwitching =>
      'השורות התחתונות נקרעות כמו בהחלפת הראשים של קלטת וידאו.';

  @override
  String reasonSlowCamera(int rate) {
    return 'תמונה קטנה ב-$rate פריימים לשנייה, כמו של מצלמה דיגיטלית ישנה.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'תמונה קטנה שנשמרה כ-$codec, כמו של מצלמה דיגיטלית ישנה.';
  }

  @override
  String get reasonTapeColorNoise =>
      'הצבעים רועשים כמו אלה של קלטת וידאו אנלוגית.';

  @override
  String get reasonDvd => 'הקובץ מכיל וידאו MPEG-2, כמו DVD.';

  @override
  String reasonSharp(int height) {
    return 'תמונה חדה של $height שורות בלי סימנים של קלטת.';
  }

  @override
  String get reasonStandardDefinition =>
      'תמונה בהפרדה רגילה, שבדרך כלל מגיעה מ-VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'תמונה בהפרדה רגילה בלי סימנים של קלטת, כמו DV.';

  @override
  String get durationUnderMinute => 'פחות מדקה';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שעות',
      two: 'שעתיים',
      one: 'שעה אחת',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דקות',
      two: 'שתי דקות',
      one: 'דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours ו-$minutes';
  }
}
