// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get openMovie => 'Відкрити відео';

  @override
  String get undoTooltip => 'Скасувати';

  @override
  String get redoTooltip => 'Повторити';

  @override
  String get openAnotherMovie => 'Відкрити інше відео';

  @override
  String get openAnotherMovieTooltip =>
      'Експорт триває, поки ви відкриваєте й налаштовуєте інше відео';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate кадр/с';
  }

  @override
  String get addToExportQueue => 'Додати до черги експорту';

  @override
  String get exportEnhancedMovie => 'Експортувати покращене відео';

  @override
  String get aboutTooltip => 'Про Open Video Enhancer';

  @override
  String get language => 'Мова';

  @override
  String get languageSystemDefault => 'Як у системі';

  @override
  String exportFileName(String name) {
    return '$name покращено';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Вільна програма з відкритим кодом за ліцензією MIT. Інструменти, що входять до комплекту, мають власні ліцензії, наведені в розділі «$viewLicenses».';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Автор: $author';
  }

  @override
  String get aboutWebsite => 'Вебсайт';

  @override
  String get aboutSourceCode => 'Вихідний код';

  @override
  String get welcomeTitle => 'Перетягніть відео сюди';

  @override
  String get welcomeDescription =>
      'Будь-яке відео, від оцифрованої плівки чи VHS до запису з телефона, очищується без втрати характерного вигляду носія.';

  @override
  String get toolsTitle => 'Потрібен ffmpeg';

  @override
  String get toolsBundledFailed =>
      'Вбудований в Open Video Enhancer ffmpeg не вдалося запустити на цьому комп’ютері. Натомість можна встановити власну копію.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer працює за допомогою ffmpeg — вільного відеоінструмента з відкритим кодом. Установіть збірку з libvidstab, наприклад з ffmpeg.org, і виберіть папку, у якій вона міститься.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer працює за допомогою ffmpeg — вільного відеоінструмента з відкритим кодом. Установіть повну версію через Homebrew, виконавши в Терміналі:';

  @override
  String get toolsPlainFormula =>
      'Звичайна формула ffmpeg теж підійде, але стабілізація буде простішою.';

  @override
  String get toolsCheckAgain => 'Перевірити знову';

  @override
  String get toolsChooseFolder => 'Вибрати папку з ffmpeg';

  @override
  String get navEnhance => 'Покращення';

  @override
  String get navQueue => 'Черга';

  @override
  String get sectionCleanup => 'Очищення';

  @override
  String get sectionStabilize => 'Стабілізація';

  @override
  String get sectionCharacter => 'Характер';

  @override
  String get sectionDetail => 'Деталізація';

  @override
  String get sectionColor => 'Колір';

  @override
  String get sectionFrame => 'Кадр';

  @override
  String get sectionSound => 'Звук';

  @override
  String get sectionExportFormat => 'Формат експорту';

  @override
  String get sectionFilter => 'Фільтр';

  @override
  String get noiseLabel => 'Шум';

  @override
  String get noiseHelp => 'Прибирає шум, що змінюється від кадру до кадру.';

  @override
  String get noiseMethodLabel => 'Метод';

  @override
  String get noiseMethodHelp =>
      '«Швидкий» згладжує кожен кадр у бік попереднього. «Збалансований» усереднює лише нерухомі пікселі. «Найкращий» додає повільніший прохід, що шукає схожі ділянки всередині кожного кадру. «З компенсацією руху» відстежує рух від кадру до кадру, тому прибирає набагато більше зерна без розмазування.';

  @override
  String get motionUnavailableNote =>
      'Шумозаглушенню з компенсацією руху потрібен вбудований у застосунок VapourSynth, а для нього на macOS потрібна macOS 15 або новіша. Натомість використовується «Найкращий».';

  @override
  String get colorNoiseLabel => 'Кольоровий шум';

  @override
  String get colorNoiseHelp =>
      'Згладжує кольорові цятки й розпливи, не зачіпаючи деталей яскравості.';

  @override
  String get compressionBlocksLabel => 'Блоки стиснення';

  @override
  String get compressionBlocksHelp =>
      'Пом’якшує краї блоків, що лишилися після оцифрування з низьким бітрейтом.';

  @override
  String get dustLabel => 'Пил і подряпини';

  @override
  String get dustHelp =>
      'Виправляє цятки, що з’являються лише на одному кадрі. Може також прибрати дрібні деталі, які швидко рухаються.';

  @override
  String get flickerLabel => 'Мерехтіння';

  @override
  String get flickerHelp => 'Вирівнює яскравість, що скаче від кадру до кадру.';

  @override
  String get flickerDetail => 'Вирівняти яскравість';

  @override
  String get steadinessLabel => 'Стійкість';

  @override
  String get steadinessHelp =>
      'Згладжує тремтіння камери, що також допомагає шумозаглушенню.';

  @override
  String get movingEdgesLabel => 'Рухомі краї';

  @override
  String get movingEdgesHelp =>
      '«Збільшити» приховує краї, від яких зсувається стабілізоване зображення. «Заповнити» повторює там зображення, а «Лишити чорними» показує їх.';

  @override
  String get deshakeNote =>
      'Використовується спрощена стабілізація. Для плавнішого двопрохідного методу використовуйте ffmpeg з libvidstab, наприклад ffmpeg-full з Homebrew.';

  @override
  String get keepTextureLabel => 'Зберегти текстуру';

  @override
  String get keepTextureHelp =>
      'Повертає частину вихідного зерна й шуму, щоб зображення не виглядало восковим.';

  @override
  String get addGrainLabel => 'Додати зерно';

  @override
  String get addGrainHelp =>
      'Накладає дрібне плівкове зерно на готове зображення.';

  @override
  String get cadenceLabel => 'Вихідна частота';

  @override
  String get cadenceHelp =>
      'Прибирає повторювані кадри, щоб рух ішов із тією частотою кадрів, з якою відео знімали.';

  @override
  String get cadenceNone => 'Повторюваних кадрів не знайдено';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Повторюється один із $cycle кадрів',
      many: 'Повторюється один із $cycle кадрів',
      few: 'Повторюється один із $cycle кадрів',
      one: 'Повторюється один із $cycle кадру',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Швидкість зйомки';

  @override
  String get recordedAtHelp =>
      'Частота кадрів, з якою знято фільм, для 8 мм часто 16 або 18. Плівка, відсканована з більшою частотою, йде надто швидко; це повертає зображення і звук до швидкості запису.';

  @override
  String recordedAtRate(int rate) {
    return '$rate кадр/с';
  }

  @override
  String get heightLabel => 'Висота';

  @override
  String get heightHelp =>
      'Висота експортованого відео. Ширина визначається пропорціями зображення.';

  @override
  String get learnedUpscalingLabel => 'ШІ-апскейлінг';

  @override
  String get learnedUpscalingHelp =>
      'Нейромережа домальовує дрібні деталі, як-от очі, волосся й контури, під час збільшення зображення і змішується зі звичайним збільшенням у вказаній мірі. Працює повільно: приблизно вчетверо довше за тривалість відео або більше. Найкраще близько 50.';

  @override
  String get upscalingNoGpuNote =>
      'ШІ-апскейлінг не вдалося запустити на відеокарті цього комп’ютера, тому використовується звичайне збільшення.';

  @override
  String get upscalingMissingNote =>
      'Для ШІ-апскейлінгу потрібен вбудований у застосунок Real-ESRGAN, тому використовується звичайне збільшення.';

  @override
  String get upscalingNoEnlargementNote =>
      'Вибрана висота не збільшує зображення, тому ШІ-апскейлінг нічого не дає. Виберіть більшу висоту.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Час обробки всього відео — приблизно $duration. Кадрів: $frames, швидкість приблизно $rate кадр/с.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Час обробки вибраного фрагмента — приблизно $duration. Кадрів: $frames, швидкість приблизно $rate кадр/с.';
  }

  @override
  String get clarityLabel => 'Чіткість';

  @override
  String get clarityHelp => 'Підвищує контраст між сусідніми ділянками.';

  @override
  String get sharpenLabel => 'Різкість';

  @override
  String get sharpenHelp =>
      'Підвищує різкість дрібних контурів після масштабування.';

  @override
  String get restoreColorsLabel => 'Відновити кольори';

  @override
  String get restoreColorsHelp =>
      'Аналізує кожен план, прибирає кольоровий відтінок і відновлює тональний діапазон. Для вицвілої або тонованої плівки.';

  @override
  String get whiteBalanceLabel => 'Баланс білого';

  @override
  String get whiteBalanceHelp =>
      'Наближає кольоровий відтінок до нейтрального, сцена за сценою.';

  @override
  String get levelsLabel => 'Рівні';

  @override
  String get levelsHelp => 'Повертає глибину вицвілим чорним і білим.';

  @override
  String get warmthLabel => 'Теплота';

  @override
  String get brightnessLabel => 'Яскравість';

  @override
  String get contrastLabel => 'Контраст';

  @override
  String get saturationLabel => 'Насиченість';

  @override
  String get midtonesLabel => 'Середні тони';

  @override
  String get midtonesHelp =>
      'Піднімає або опускає середину діапазону яскравості.';

  @override
  String get blackBordersLabel => 'Чорні поля';

  @override
  String get blackBordersHelp => 'Обрізає до ділянки із зображенням.';

  @override
  String get blackBordersNone => 'Полів не знайдено';

  @override
  String blackBordersFound(int width, int height) {
    return 'Зображення $width x $height';
  }

  @override
  String get rotateLabel => 'Поворот';

  @override
  String get rotateHelp =>
      'Повертає зображення, зняте чи відскановане не тим боком. Чорні поля й обрізання відповідають повернутому зображенню.';

  @override
  String get rotateNone => 'Немає';

  @override
  String get rotateClockwise => '90° за годинниковою стрілкою';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° проти годинникової стрілки';

  @override
  String get mirrorLabel => 'Дзеркально';

  @override
  String get mirrorHelp =>
      'Віддзеркалює зображення зліва направо, для плівки, відсканованої не з того боку.';

  @override
  String get mirrorDetail => 'Поміняти лівий і правий боки';

  @override
  String get aspectLabel => 'Форма';

  @override
  String get aspectHelp =>
      'Форма, у якій показується весь кадр. Змініть її, якщо люди здаються надто вузькими чи широкими, як на широкоекранних DV і DVD з позначкою 4:3.';

  @override
  String get asStored => 'Як збережено';

  @override
  String get trimTopLabel => 'Обрізати згори';

  @override
  String get trimBottomLabel => 'Обрізати знизу';

  @override
  String get trimBottomHelp =>
      'Приховує мерехтливий рядок унизу запису з касети або край сусіднього кадру плівки.';

  @override
  String get trimLeftLabel => 'Обрізати зліва';

  @override
  String get trimRightLabel => 'Обрізати справа';

  @override
  String get deinterlaceLabel => 'Деінтерлейсинг';

  @override
  String get deinterlaceHelp =>
      'Перетворює два поля черезрядкового відео на цілі кадри, зберігаючи плавність руху відео.';

  @override
  String get deinterlaceAutomaticOn => 'Авто (увімк.)';

  @override
  String get deinterlaceAutomaticOff => 'Авто (вимк.)';

  @override
  String get formatLabel => 'Формат';

  @override
  String get qualityLabel => 'Якість';

  @override
  String get qualityHelp =>
      'Що вища якість, то більше зберігається зерна і то більші файли.';

  @override
  String get encodingLabel => 'Кодування';

  @override
  String get filterLabel => 'Фільтр';

  @override
  String get filterHelp =>
      'Надає готовому зображенню стилю. Застосовується після всіх інших налаштувань, і його видно в попередньому перегляді.';

  @override
  String get filterStrengthLabel => 'Сила';

  @override
  String get filterStrengthHelp => 'Наскільки сильно застосовується фільтр.';

  @override
  String get lutNoFile => 'Файл не вибрано.';

  @override
  String get lutChooseFile => 'Вибрати файл';

  @override
  String get lutChangeFile => 'Змінити файл';

  @override
  String get soundNone => 'У цьому відео немає звуку, тож очищати нічого.';

  @override
  String get channelsLabel => 'Канали';

  @override
  String get channelsHelp =>
      'Використовує один канал з обох боків, коли інший мовчить, гуде чи тріщить, або змішує обидва в один.';

  @override
  String get channelsAsRecorded => 'Як записано';

  @override
  String get channelsLeft => 'Лише лівий';

  @override
  String get channelsRight => 'Лише правий';

  @override
  String get channelsMix => 'Змішати обидва';

  @override
  String get rumbleLabel => 'Гуркіт';

  @override
  String get rumbleHelp =>
      'Прибирає низькочастотний гуркіт від вітру, дотиків до камери й моторів.';

  @override
  String get rumbleDetail => 'Прибрати гуркіт';

  @override
  String get humLabel => 'Мережевий фон';

  @override
  String get humHelp =>
      'Прибирає фон електромережі та його обертони. «Автоматично» шукає фон 50 Hz або 60 Hz у паузах.';

  @override
  String get hissLabel => 'Шипіння';

  @override
  String get hissHelp =>
      'Зменшує постійне шипіння стрічки, виміряне в найтихішому фрагменті. За великих значень голоси можуть звучати тонко.';

  @override
  String get whistleLabel => 'Рядковий свист';

  @override
  String get whistleHelp =>
      'Прибирає високий свист, який рядкова розгортка відеокамери чи телевізора вносить у звук.';

  @override
  String get whistleDetail => 'Прибрати свист';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Прибрати свист $frequency Hz';
  }

  @override
  String get pausesLabel => 'Паузи';

  @override
  String get pausesHelp => 'Знижує шум, що лишається між словами та звуками.';

  @override
  String get pausesDetail => 'Приглушити паузи';

  @override
  String get loudnessLabel => 'Гучність';

  @override
  String get loudnessHelp =>
      '«Нормалізувати» доводить відео до загального рівня гучності одним сталим підсиленням і зберігає різницю між тихими й гучними місцями. «Вирівняти» також піднімає тихі місця й приглушує гучні.';

  @override
  String get soundMeasuring => 'Вимірювання шуму й фону в звуці.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Рівень шуму $floor dB, фону не виявлено.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Рівень шуму $floor dB, виявлено фон $frequency Hz.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Не вдалося виміряти звук, тому зменшення шипіння виходить із рівня шуму $floor dB.';
  }

  @override
  String get presets => 'Пресети';

  @override
  String get enhancement => 'Покращення';

  @override
  String get choosePreset => 'Виберіть пресет';

  @override
  String get presetSuggested => 'Рекомендовано';

  @override
  String presetSuggestedFor(String reason) {
    return 'Рекомендовано для цього відео. $reason';
  }

  @override
  String get adjustedByHand => 'Налаштовано вручну';

  @override
  String get withFilter => 'З фільтром';

  @override
  String get backToPreset => 'Повернути пресет';

  @override
  String get savePreset => 'Зберегти пресет';

  @override
  String get deletePreset => 'Видалити пресет';

  @override
  String deletePresetQuestion(String name) {
    return 'Видалити пресет «$name»?';
  }

  @override
  String get cancel => 'Скасувати';

  @override
  String get delete => 'Видалити';

  @override
  String get save => 'Зберегти';

  @override
  String get overwrite => 'Перезаписати';

  @override
  String get presetName => 'Назва';

  @override
  String get presetBuiltInError => 'Вбудовані пресети не можна перезаписати.';

  @override
  String presetOverwrites(String name) {
    return 'Перезапише ваш пресет «$name».';
  }

  @override
  String get mediumFilm => 'Плівка 8 мм';

  @override
  String get mediumFilm16 => 'Плівка 16 мм';

  @override
  String get mediumVideo8 => 'Video8 і Hi8';

  @override
  String get mediumDigitalCamera => 'Рання цифрова камера';

  @override
  String get mediumRecent => 'Телефон або нова камера';

  @override
  String get strengthGentle => 'М’яке';

  @override
  String get strengthBalanced => 'Збалансоване';

  @override
  String get strengthStrong => 'Сильне';

  @override
  String get denoiseFast => 'Швидкий';

  @override
  String get denoiseBalanced => 'Збалансований';

  @override
  String get denoiseBest => 'Найкращий';

  @override
  String get denoiseMotion => 'З компенсацією руху';

  @override
  String get deinterlaceAutomatic => 'Автоматично';

  @override
  String get deinterlaceAlways => 'Завжди';

  @override
  String get deinterlaceNever => 'Ніколи';

  @override
  String get edgesZoom => 'Збільшити';

  @override
  String get edgesFill => 'Заповнити';

  @override
  String get edgesBlack => 'Лишити чорними';

  @override
  String get humOff => 'Вимк.';

  @override
  String get humAutomatic => 'Автоматично';

  @override
  String get loudnessOff => 'Вимк.';

  @override
  String get loudnessMatch => 'Нормалізувати';

  @override
  String get loudnessEvenOut => 'Вирівняти';

  @override
  String get heightOriginal => 'Вихідна';

  @override
  String codecHardware(String codec) {
    return '$codec (апаратний)';
  }

  @override
  String get speedFast => 'Швидке';

  @override
  String get speedBalanced => 'Збалансоване';

  @override
  String get speedSmallest => 'Найменший файл';

  @override
  String get lookGroupWarm => 'Теплі';

  @override
  String get lookGroupCool => 'Холодні';

  @override
  String get lookGroupVintage => 'Вінтаж';

  @override
  String get lookGroupFilm => 'Плівка';

  @override
  String get lookGroupBlackAndWhite => 'Чорно-білі';

  @override
  String get lookGroupCinematic => 'Кінематографічні';

  @override
  String get lookGroupVivid => 'Яскраві';

  @override
  String get lookGroupCustom => 'Власні';

  @override
  String get lookNone => 'Немає';

  @override
  String get lookGoldenHour => 'Золота година';

  @override
  String get lookSepia => 'Сепія';

  @override
  String get lookSunset => 'Захід сонця';

  @override
  String get lookNordic => 'Північний';

  @override
  String get lookMoonlight => 'Місячне світло';

  @override
  String get lookArctic => 'Арктика';

  @override
  String get lookFaded => 'Вицвілий';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Сімдесяті';

  @override
  String get lookInstant => 'Миттєве фото';

  @override
  String get lookSlideFilm => 'Слайдова плівка';

  @override
  String get lookNegativeFilm => 'Негативна плівка';

  @override
  String get lookCrossProcessed => 'Крос-процес';

  @override
  String get lookNeutral => 'Нейтральний';

  @override
  String get lookHighContrast => 'Високий контраст';

  @override
  String get lookSilvery => 'Сріблястий';

  @override
  String get lookNoir => 'Нуар';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Соковитий';

  @override
  String get lookCustom => 'Власний LUT-файл';

  @override
  String get progressAnalyzing => 'Аналіз руху камери';

  @override
  String get progressMeasuringColors => 'Вимірювання кольорів';

  @override
  String get progressPreparing => 'Підготовка кадрів';

  @override
  String get progressEnhancing => 'Покращення';

  @override
  String get progressPreview => 'Рендеринг попереднього перегляду';

  @override
  String get progressUpscaling => 'Апскейлінг';

  @override
  String get measuringMovie => 'Аналіз відео';

  @override
  String get renderingFirstPreview => 'Рендеринг першого перегляду';

  @override
  String get loadingClip => 'Завантаження кліпу';

  @override
  String get renderingPreviewClip => 'Рендеринг кліпу для перегляду';

  @override
  String get play => 'Відтворити';

  @override
  String get pause => 'Пауза';

  @override
  String get resume => 'Продовжити';

  @override
  String get close => 'Закрити';

  @override
  String get original => 'Оригінал';

  @override
  String get enhanced => 'Покращено';

  @override
  String playPreview(int seconds) {
    return 'Відтворити перегляд ($seconds с)';
  }

  @override
  String get backToStillFrame => 'Назад до стоп-кадру';

  @override
  String get exportingWholeMovie => 'Експорт усього відео';

  @override
  String exportingRange(String start, String end) {
    return 'Експорт з $start до $end';
  }

  @override
  String get startHere => 'Почати тут';

  @override
  String get endHere => 'Закінчити тут';

  @override
  String get exportWholeMovie => 'Експортувати все відео';

  @override
  String get exportQueue => 'Черга експорту';

  @override
  String get exportQueueHelp =>
      'Експорт виконується по одному, починаючи згори. Перетягуйте елементи, щоб змінити порядок.';

  @override
  String get clearFinished => 'Прибрати завершені';

  @override
  String queueFromInto(String source, String folder) {
    return 'З $source до $folder';
  }

  @override
  String get cancelAndRemove => 'Скасувати й видалити';

  @override
  String get remove => 'Видалити';

  @override
  String timeLeft(String time) {
    return 'Лишилося $time';
  }

  @override
  String get queueStarting => 'Запуск';

  @override
  String queueWaiting(int place, String duration) {
    return 'Очікування, № $place у черзі, тривалість $duration';
  }

  @override
  String get statusPaused => 'Призупинено';

  @override
  String get statusDone => 'Готово';

  @override
  String get statusFailed => 'Помилка';

  @override
  String exportingFile(String file) {
    return 'Експорт: $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Експорт у фоні: $file';
  }

  @override
  String pausedFile(String file) {
    return 'Призупинено: $file';
  }

  @override
  String pausedFileBackground(String file) {
    return 'Призупинено у фоні: $file';
  }

  @override
  String get openAnotherMeanwhile => 'Тим часом можна відкрити інше відео';

  @override
  String framesPerSecond(String rate) {
    return '$rate кадр/с';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще $count у черзі',
      many: 'Ще $count у черзі',
      few: 'Ще $count у черзі',
      one: 'Ще $count у черзі',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Збережено: $path';
  }

  @override
  String get revealInFinder => 'Показати у Finder';

  @override
  String get revealInExplorer => 'Показати у Провіднику';

  @override
  String get revealInFolder => 'Показати в папці';

  @override
  String updateAvailable(String version) {
    return 'Доступна версія $version Open Video Enhancer.';
  }

  @override
  String get download => 'Завантажити';

  @override
  String get fileTypeMovies => 'Відео';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'Не вдалося експортувати $file.';
  }

  @override
  String errorOpen(String file) {
    return 'Не вдалося відкрити $file.';
  }

  @override
  String errorLut(String file) {
    return 'Не вдалося використати $file як фільтр.';
  }

  @override
  String get errorMeasure => 'Не вдалося проаналізувати вибраний фрагмент.';

  @override
  String get errorPreviewClip => 'Не вдалося відрендерити кліп для перегляду.';

  @override
  String get errorPreview => 'Не вдалося відрендерити попередній перегляд.';

  @override
  String get errorOverwriteOriginal =>
      'Виберіть іншу назву. Вихідне відео ніколи не перезаписується.';

  @override
  String errorQueueCollision(String file) {
    return 'Інший експорт у черзі вже записує до $file. Виберіть іншу назву.';
  }

  @override
  String get reasonDv => 'Файл містить відео DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Без звуку, $rate кадр/с, як скан плівки.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Частота $rate кадр/с, як у звукового кіно.';
  }

  @override
  String get reasonHeadSwitching =>
      'Нижні рядки рвуться, як під час перемикання головок відеомагнітофона.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Маленьке зображення з частотою $rate кадр/с, як у ранньої цифрової камери.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Маленьке зображення у форматі $codec, як у ранньої цифрової камери.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Кольори шумлять так само, як на аналоговій відеокасеті.';

  @override
  String get reasonDvd => 'Файл містить відео MPEG-2, як на DVD.';

  @override
  String reasonSharp(int height) {
    return 'Чітке зображення висотою $height рядків без ознак касети.';
  }

  @override
  String get reasonStandardDefinition =>
      'Зображення стандартної чіткості, найчастіше таке буває з VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Зображення стандартної чіткості без ознак касети, як у DV.';

  @override
  String get durationUnderMinute => 'менше хвилини';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count години',
      many: '$count годин',
      few: '$count години',
      one: '$count година',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилини',
      many: '$count хвилин',
      few: '$count хвилини',
      one: '$count хвилина',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
