// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get openMovie => 'Открыть видео';

  @override
  String get undoTooltip => 'Отменить';

  @override
  String get redoTooltip => 'Повторить';

  @override
  String get openAnotherMovie => 'Открыть другое видео';

  @override
  String get openAnotherMovieTooltip =>
      'Экспорт продолжится, пока вы открываете и настраиваете другое видео';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate кадр/с';
  }

  @override
  String get addToExportQueue => 'Добавить в очередь экспорта';

  @override
  String get exportEnhancedMovie => 'Экспортировать улучшенное видео';

  @override
  String get aboutTooltip => 'О программе Open Video Enhancer';

  @override
  String get language => 'Язык';

  @override
  String get languageSystemDefault => 'Как в системе';

  @override
  String exportFileName(String name) {
    return '$name улучшено';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Свободная программа с открытым исходным кодом под лицензией MIT. Входящие в комплект инструменты распространяются под своими лицензиями, перечисленными в разделе «$viewLicenses».';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Автор: $author';
  }

  @override
  String get aboutWebsite => 'Веб-сайт';

  @override
  String get aboutSourceCode => 'Исходный код';

  @override
  String get welcomeTitle => 'Перетащите видео сюда';

  @override
  String get welcomeDescription =>
      'Любое видео, от оцифровки плёнки или VHS до записи с телефона, очищается без потери характерного вида носителя.';

  @override
  String get toolsTitle => 'Нужен ffmpeg';

  @override
  String get toolsBundledFailed =>
      'Встроенный в Open Video Enhancer ffmpeg не удалось запустить на этом компьютере. Вместо него можно установить собственную копию.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer работает с помощью ffmpeg — свободного видеоинструмента с открытым исходным кодом. Установите сборку с libvidstab, например с ffmpeg.org, и выберите папку, в которой она находится.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer работает с помощью ffmpeg — свободного видеоинструмента с открытым исходным кодом. Установите полную версию через Homebrew, выполнив в Терминале:';

  @override
  String get toolsPlainFormula =>
      'Обычная формула ffmpeg тоже подойдёт, но стабилизация будет проще.';

  @override
  String get toolsCheckAgain => 'Проверить снова';

  @override
  String get toolsChooseFolder => 'Выбрать папку с ffmpeg';

  @override
  String get navEnhance => 'Улучшение';

  @override
  String get navQueue => 'Очередь';

  @override
  String get sectionCleanup => 'Очистка';

  @override
  String get sectionStabilize => 'Стабилизация';

  @override
  String get sectionCharacter => 'Характер';

  @override
  String get sectionDetail => 'Детализация';

  @override
  String get sectionColor => 'Цвет';

  @override
  String get sectionFrame => 'Кадр';

  @override
  String get sectionSound => 'Звук';

  @override
  String get sectionExportFormat => 'Формат экспорта';

  @override
  String get sectionFilter => 'Фильтр';

  @override
  String get noiseLabel => 'Шум';

  @override
  String get noiseHelp => 'Удаляет шум, который меняется от кадра к кадру.';

  @override
  String get noiseMethodLabel => 'Метод';

  @override
  String get noiseMethodHelp =>
      '«Быстрый» сглаживает каждый кадр в сторону предыдущего. «Сбалансированный» усредняет только неподвижные пиксели. «Лучший» добавляет более медленный проход, который ищет похожие участки внутри каждого кадра. «С компенсацией движения» отслеживает движение от кадра к кадру, поэтому убирает гораздо больше зерна без размазывания.';

  @override
  String get motionUnavailableNote =>
      'Шумоподавлению с компенсацией движения нужен встроенный в приложение VapourSynth, а для него на macOS требуется macOS 15 или новее. Вместо этого используется «Лучший».';

  @override
  String get colorNoiseLabel => 'Цветовой шум';

  @override
  String get colorNoiseHelp =>
      'Сглаживает цветные крапинки и расплывы, не затрагивая детали яркости.';

  @override
  String get compressionBlocksLabel => 'Блоки сжатия';

  @override
  String get compressionBlocksHelp =>
      'Смягчает края блоков, оставшиеся после оцифровки с низким битрейтом.';

  @override
  String get dustLabel => 'Пыль и царапины';

  @override
  String get dustHelp =>
      'Устраняет пятнышки, которые появляются только на одном кадре. Может также удалить мелкие быстро движущиеся детали.';

  @override
  String get flickerLabel => 'Мерцание';

  @override
  String get flickerHelp =>
      'Выравнивает яркость, которая скачет от кадра к кадру.';

  @override
  String get flickerDetail => 'Выровнять яркость';

  @override
  String get steadinessLabel => 'Устойчивость';

  @override
  String get steadinessHelp =>
      'Сглаживает дрожание камеры, что также помогает шумоподавлению.';

  @override
  String get movingEdgesLabel => 'Подвижные края';

  @override
  String get movingEdgesHelp =>
      '«Увеличить» скрывает края, от которых смещается стабилизированное изображение. «Заполнить» повторяет там изображение, а «Оставить чёрными» показывает их.';

  @override
  String get deshakeNote =>
      'Используется упрощённая стабилизация. Для более плавного двухпроходного метода используйте ffmpeg с libvidstab, например ffmpeg-full из Homebrew.';

  @override
  String get keepTextureLabel => 'Сохранить текстуру';

  @override
  String get keepTextureHelp =>
      'Возвращает часть исходного зерна и шума, чтобы изображение не выглядело восковым.';

  @override
  String get addGrainLabel => 'Добавить зерно';

  @override
  String get addGrainHelp =>
      'Накладывает мелкое плёночное зерно на готовое изображение.';

  @override
  String get cadenceLabel => 'Исходная частота';

  @override
  String get cadenceHelp =>
      'Удаляет повторяющиеся кадры, чтобы движение шло с той частотой кадров, с которой видео было снято.';

  @override
  String get cadenceNone => 'Повторяющихся кадров не найдено';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Повторяется один из $cycle кадров',
      many: 'Повторяется один из $cycle кадров',
      few: 'Повторяется один из $cycle кадров',
      one: 'Повторяется один из $cycle кадра',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Скорость съёмки';

  @override
  String get recordedAtHelp =>
      'Частота кадров, с которой снят фильм, для 8 мм часто 16 или 18. Плёнка, отсканированная с большей частотой, идёт слишком быстро; это возвращает изображение и звук к скорости записи.';

  @override
  String recordedAtRate(int rate) {
    return '$rate кадр/с';
  }

  @override
  String get heightLabel => 'Высота';

  @override
  String get heightHelp =>
      'Высота экспортируемого видео. Ширина определяется пропорциями изображения.';

  @override
  String get learnedUpscalingLabel => 'ИИ-апскейлинг';

  @override
  String get learnedUpscalingHelp =>
      'Нейросеть дорисовывает мелкие детали, такие как глаза, волосы и контуры, при увеличении изображения и смешивается с обычным увеличением в указанной мере. Работает медленно: примерно в четыре раза дольше длительности видео или больше. Лучше всего около 50.';

  @override
  String get upscalingNoGpuNote =>
      'ИИ-апскейлинг не удалось запустить на видеокарте этого компьютера, поэтому используется обычное увеличение.';

  @override
  String get upscalingMissingNote =>
      'Для ИИ-апскейлинга нужен встроенный в приложение Real-ESRGAN, поэтому используется обычное увеличение.';

  @override
  String get upscalingNoEnlargementNote =>
      'Выбранная высота не увеличивает изображение, поэтому ИИ-апскейлинг ничего не даёт. Выберите высоту побольше.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Время обработки всего видео — примерно $duration. Кадров: $frames, скорость примерно $rate кадр/с.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Время обработки выбранного фрагмента — примерно $duration. Кадров: $frames, скорость примерно $rate кадр/с.';
  }

  @override
  String get clarityLabel => 'Чёткость';

  @override
  String get clarityHelp => 'Повышает контраст между соседними областями.';

  @override
  String get sharpenLabel => 'Резкость';

  @override
  String get sharpenHelp =>
      'Повышает резкость мелких контуров после масштабирования.';

  @override
  String get restoreColorsLabel => 'Восстановить цвета';

  @override
  String get restoreColorsHelp =>
      'Анализирует каждый план, убирает цветовой оттенок и восстанавливает тональный диапазон. Для выцветшей или тонированной плёнки.';

  @override
  String get whiteBalanceLabel => 'Баланс белого';

  @override
  String get whiteBalanceHelp =>
      'Приводит цветовой оттенок к нейтральному, сцена за сценой.';

  @override
  String get levelsLabel => 'Уровни';

  @override
  String get levelsHelp => 'Возвращает глубину выцветшим чёрным и белым.';

  @override
  String get warmthLabel => 'Теплота';

  @override
  String get brightnessLabel => 'Яркость';

  @override
  String get contrastLabel => 'Контраст';

  @override
  String get saturationLabel => 'Насыщенность';

  @override
  String get midtonesLabel => 'Средние тона';

  @override
  String get midtonesHelp =>
      'Поднимает или опускает середину диапазона яркости.';

  @override
  String get blackBordersLabel => 'Чёрные поля';

  @override
  String get blackBordersHelp => 'Обрезает до области с изображением.';

  @override
  String get blackBordersNone => 'Полей не найдено';

  @override
  String blackBordersFound(int width, int height) {
    return 'Изображение $width x $height';
  }

  @override
  String get rotateLabel => 'Поворот';

  @override
  String get rotateHelp =>
      'Поворачивает изображение, снятое или отсканированное не той стороной. Чёрные поля и обрезка следуют повёрнутому изображению.';

  @override
  String get rotateNone => 'Нет';

  @override
  String get rotateClockwise => '90° по часовой стрелке';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° против часовой стрелки';

  @override
  String get mirrorLabel => 'Зеркально';

  @override
  String get mirrorHelp =>
      'Отражает изображение слева направо, для плёнки, отсканированной не с той стороны.';

  @override
  String get mirrorDetail => 'Поменять левую и правую стороны';

  @override
  String get aspectLabel => 'Форма';

  @override
  String get aspectHelp =>
      'Форма, в которой показывается весь кадр. Измените её, если люди выглядят слишком узкими или широкими, как на широкоэкранных DV и DVD с пометкой 4:3.';

  @override
  String get asStored => 'Как сохранено';

  @override
  String get trimTopLabel => 'Обрезать сверху';

  @override
  String get trimBottomLabel => 'Обрезать снизу';

  @override
  String get trimBottomHelp =>
      'Скрывает мерцающую строку внизу записи с кассеты или край соседнего кадра плёнки.';

  @override
  String get trimLeftLabel => 'Обрезать слева';

  @override
  String get trimRightLabel => 'Обрезать справа';

  @override
  String get deinterlaceLabel => 'Деинтерлейсинг';

  @override
  String get deinterlaceHelp =>
      'Превращает два поля чересстрочного видео в целые кадры, сохраняя плавность движения видео.';

  @override
  String get deinterlaceAutomaticOn => 'Авто (вкл.)';

  @override
  String get deinterlaceAutomaticOff => 'Авто (выкл.)';

  @override
  String get formatLabel => 'Формат';

  @override
  String get qualityLabel => 'Качество';

  @override
  String get qualityHelp =>
      'Чем выше качество, тем больше сохраняется зерна и тем больше размер файла.';

  @override
  String get encodingLabel => 'Кодирование';

  @override
  String get filterLabel => 'Фильтр';

  @override
  String get filterHelp =>
      'Придаёт готовому изображению стиль. Применяется после всех остальных настроек и виден в предпросмотре.';

  @override
  String get filterStrengthLabel => 'Сила';

  @override
  String get filterStrengthHelp => 'Насколько сильно применяется фильтр.';

  @override
  String get lutNoFile => 'Файл не выбран.';

  @override
  String get lutChooseFile => 'Выбрать файл';

  @override
  String get lutChangeFile => 'Сменить файл';

  @override
  String get soundNone => 'В этом видео нет звука, так что очищать нечего.';

  @override
  String get channelsLabel => 'Каналы';

  @override
  String get channelsHelp =>
      'Использует один канал с обеих сторон, когда другой молчит, гудит или трещит, или смешивает оба в один.';

  @override
  String get channelsAsRecorded => 'Как записано';

  @override
  String get channelsLeft => 'Только левый';

  @override
  String get channelsRight => 'Только правый';

  @override
  String get channelsMix => 'Смешать оба';

  @override
  String get rumbleLabel => 'Рокот';

  @override
  String get rumbleHelp =>
      'Убирает низкочастотный рокот от ветра, касаний камеры и моторов.';

  @override
  String get rumbleDetail => 'Убрать рокот';

  @override
  String get humLabel => 'Сетевой фон';

  @override
  String get humHelp =>
      'Убирает фон электросети и его обертоны. «Автоматически» ищет фон 50 Hz или 60 Hz в паузах.';

  @override
  String get hissLabel => 'Шипение';

  @override
  String get hissHelp =>
      'Уменьшает постоянное шипение ленты, измеренное в самом тихом фрагменте. При больших значениях голоса могут звучать тонко.';

  @override
  String get whistleLabel => 'Строчный свист';

  @override
  String get whistleHelp =>
      'Убирает высокий свист, который строчная развёртка видеокамеры или телевизора вносит в звук.';

  @override
  String get whistleDetail => 'Убрать свист';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Убрать свист $frequency Hz';
  }

  @override
  String get pausesLabel => 'Паузы';

  @override
  String get pausesHelp => 'Снижает шум, остающийся между словами и звуками.';

  @override
  String get pausesDetail => 'Приглушить паузы';

  @override
  String get loudnessLabel => 'Громкость';

  @override
  String get loudnessHelp =>
      '«Нормализовать» приводит видео к общему уровню громкости одним постоянным усилением и сохраняет разницу между тихими и громкими местами. «Выровнять» также поднимает тихие места и приглушает громкие.';

  @override
  String get soundMeasuring => 'Измерение шума и фона в звуке.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Уровень шума $floor dB, фон не обнаружен.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Уровень шума $floor dB, обнаружен фон $frequency Hz.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Не удалось измерить звук, поэтому подавление шипения исходит из уровня шума $floor dB.';
  }

  @override
  String get presets => 'Пресеты';

  @override
  String get enhancement => 'Улучшение';

  @override
  String get choosePreset => 'Выберите пресет';

  @override
  String get presetSuggested => 'Рекомендуется';

  @override
  String presetSuggestedFor(String reason) {
    return 'Рекомендуется для этого видео. $reason';
  }

  @override
  String get adjustedByHand => 'Настроено вручную';

  @override
  String get withFilter => 'С фильтром';

  @override
  String get backToPreset => 'Вернуть пресет';

  @override
  String get savePreset => 'Сохранить пресет';

  @override
  String get deletePreset => 'Удалить пресет';

  @override
  String deletePresetQuestion(String name) {
    return 'Удалить пресет «$name»?';
  }

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String get save => 'Сохранить';

  @override
  String get overwrite => 'Перезаписать';

  @override
  String get presetName => 'Название';

  @override
  String get presetBuiltInError => 'Встроенные пресеты нельзя перезаписать.';

  @override
  String presetOverwrites(String name) {
    return 'Перезапишет ваш пресет «$name».';
  }

  @override
  String get mediumFilm => 'Плёнка 8 мм';

  @override
  String get mediumFilm16 => 'Плёнка 16 мм';

  @override
  String get mediumVideo8 => 'Video8 и Hi8';

  @override
  String get mediumDigitalCamera => 'Ранняя цифровая камера';

  @override
  String get mediumRecent => 'Телефон или новая камера';

  @override
  String get strengthGentle => 'Мягкое';

  @override
  String get strengthBalanced => 'Сбалансированное';

  @override
  String get strengthStrong => 'Сильное';

  @override
  String get denoiseFast => 'Быстрый';

  @override
  String get denoiseBalanced => 'Сбалансированный';

  @override
  String get denoiseBest => 'Лучший';

  @override
  String get denoiseMotion => 'С компенсацией движения';

  @override
  String get deinterlaceAutomatic => 'Автоматически';

  @override
  String get deinterlaceAlways => 'Всегда';

  @override
  String get deinterlaceNever => 'Никогда';

  @override
  String get edgesZoom => 'Увеличить';

  @override
  String get edgesFill => 'Заполнить';

  @override
  String get edgesBlack => 'Оставить чёрными';

  @override
  String get humOff => 'Выкл.';

  @override
  String get humAutomatic => 'Автоматически';

  @override
  String get loudnessOff => 'Выкл.';

  @override
  String get loudnessMatch => 'Нормализовать';

  @override
  String get loudnessEvenOut => 'Выровнять';

  @override
  String get heightOriginal => 'Исходная';

  @override
  String codecHardware(String codec) {
    return '$codec (аппаратный)';
  }

  @override
  String get speedFast => 'Быстрое';

  @override
  String get speedBalanced => 'Сбалансированное';

  @override
  String get speedSmallest => 'Наименьший файл';

  @override
  String get lookGroupWarm => 'Тёплые';

  @override
  String get lookGroupCool => 'Холодные';

  @override
  String get lookGroupVintage => 'Винтаж';

  @override
  String get lookGroupFilm => 'Плёнка';

  @override
  String get lookGroupBlackAndWhite => 'Чёрно-белые';

  @override
  String get lookGroupCinematic => 'Кинематографичные';

  @override
  String get lookGroupVivid => 'Яркие';

  @override
  String get lookGroupCustom => 'Свои';

  @override
  String get lookNone => 'Нет';

  @override
  String get lookGoldenHour => 'Золотой час';

  @override
  String get lookSepia => 'Сепия';

  @override
  String get lookSunset => 'Закат';

  @override
  String get lookNordic => 'Северный';

  @override
  String get lookMoonlight => 'Лунный свет';

  @override
  String get lookArctic => 'Арктика';

  @override
  String get lookFaded => 'Выцветший';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Семидесятые';

  @override
  String get lookInstant => 'Моментальное фото';

  @override
  String get lookSlideFilm => 'Слайдовая плёнка';

  @override
  String get lookNegativeFilm => 'Негативная плёнка';

  @override
  String get lookCrossProcessed => 'Кросс-процесс';

  @override
  String get lookNeutral => 'Нейтральный';

  @override
  String get lookHighContrast => 'Высокий контраст';

  @override
  String get lookSilvery => 'Серебристый';

  @override
  String get lookNoir => 'Нуар';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Сочный';

  @override
  String get lookCustom => 'Свой LUT-файл';

  @override
  String get progressAnalyzing => 'Анализ движения камеры';

  @override
  String get progressMeasuringColors => 'Измерение цветов';

  @override
  String get progressPreparing => 'Подготовка кадров';

  @override
  String get progressEnhancing => 'Улучшение';

  @override
  String get progressPreview => 'Отрисовка предпросмотра';

  @override
  String get progressUpscaling => 'Апскейлинг';

  @override
  String get measuringMovie => 'Анализ видео';

  @override
  String get renderingFirstPreview => 'Отрисовка первого предпросмотра';

  @override
  String get loadingClip => 'Загрузка клипа';

  @override
  String get renderingPreviewClip => 'Отрисовка клипа предпросмотра';

  @override
  String get play => 'Воспроизвести';

  @override
  String get pause => 'Пауза';

  @override
  String get resume => 'Продолжить';

  @override
  String get close => 'Закрыть';

  @override
  String get original => 'Оригинал';

  @override
  String get enhanced => 'Улучшено';

  @override
  String playPreview(int seconds) {
    return 'Воспроизвести предпросмотр ($seconds с)';
  }

  @override
  String get backToStillFrame => 'Назад к стоп-кадру';

  @override
  String get exportingWholeMovie => 'Экспорт всего видео';

  @override
  String exportingRange(String start, String end) {
    return 'Экспорт с $start по $end';
  }

  @override
  String get startHere => 'Начать здесь';

  @override
  String get endHere => 'Закончить здесь';

  @override
  String get exportWholeMovie => 'Экспортировать всё видео';

  @override
  String get exportQueue => 'Очередь экспорта';

  @override
  String get exportQueueHelp =>
      'Экспорт выполняется по одному, начиная сверху. Перетаскивайте элементы, чтобы изменить порядок.';

  @override
  String get clearFinished => 'Убрать завершённые';

  @override
  String queueFromInto(String source, String folder) {
    return 'Из $source в $folder';
  }

  @override
  String get cancelAndRemove => 'Отменить и удалить';

  @override
  String get remove => 'Удалить';

  @override
  String timeLeft(String time) {
    return 'Осталось $time';
  }

  @override
  String get queueStarting => 'Запуск';

  @override
  String queueWaiting(int place, String duration) {
    return 'Ожидание, № $place в очереди, длительность $duration';
  }

  @override
  String get statusPaused => 'Приостановлено';

  @override
  String get statusDone => 'Готово';

  @override
  String get statusFailed => 'Ошибка';

  @override
  String exportingFile(String file) {
    return 'Экспорт: $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Экспорт в фоне: $file';
  }

  @override
  String pausedFile(String file) {
    return 'Приостановлено: $file';
  }

  @override
  String pausedFileBackground(String file) {
    return 'Приостановлено в фоне: $file';
  }

  @override
  String get openAnotherMeanwhile => 'Тем временем можно открыть другое видео';

  @override
  String framesPerSecond(String rate) {
    return '$rate кадр/с';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count в очереди',
      many: 'Ещё $count в очереди',
      few: 'Ещё $count в очереди',
      one: 'Ещё $count в очереди',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Сохранено: $path';
  }

  @override
  String get revealInFinder => 'Показать в Finder';

  @override
  String get revealInExplorer => 'Показать в Проводнике';

  @override
  String get revealInFolder => 'Показать в папке';

  @override
  String updateAvailable(String version) {
    return 'Доступна версия $version Open Video Enhancer.';
  }

  @override
  String get download => 'Скачать';

  @override
  String get fileTypeMovies => 'Видео';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'Не удалось экспортировать $file.';
  }

  @override
  String errorOpen(String file) {
    return 'Не удалось открыть $file.';
  }

  @override
  String errorLut(String file) {
    return 'Не удалось использовать $file как фильтр.';
  }

  @override
  String get errorMeasure => 'Не удалось проанализировать выбранный фрагмент.';

  @override
  String get errorPreviewClip => 'Не удалось отрисовать клип предпросмотра.';

  @override
  String get errorPreview => 'Не удалось отрисовать предпросмотр.';

  @override
  String get errorOverwriteOriginal =>
      'Выберите другое имя. Исходное видео никогда не перезаписывается.';

  @override
  String errorQueueCollision(String file) {
    return 'Другой экспорт в очереди уже записывает в $file. Выберите другое имя.';
  }

  @override
  String get reasonDv => 'Файл содержит видео DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Без звука, $rate кадр/с, как скан плёнки.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Частота $rate кадр/с, как у звукового кино.';
  }

  @override
  String get reasonHeadSwitching =>
      'Нижние строки рвутся, как при переключении головок видеомагнитофона.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Маленькое изображение с частотой $rate кадр/с, как у ранней цифровой камеры.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Маленькое изображение в формате $codec, как у ранней цифровой камеры.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Цвета шумят так же, как на аналоговой видеокассете.';

  @override
  String get reasonDvd => 'Файл содержит видео MPEG-2, как на DVD.';

  @override
  String reasonSharp(int height) {
    return 'Чёткое изображение высотой $height строк без признаков кассеты.';
  }

  @override
  String get reasonStandardDefinition =>
      'Изображение стандартной чёткости, чаще всего такое бывает с VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Изображение стандартной чёткости без признаков кассеты, как у DV.';

  @override
  String get durationUnderMinute => 'меньше минуты';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа',
      many: '$count часов',
      few: '$count часа',
      one: '$count час',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минуты',
      many: '$count минут',
      few: '$count минуты',
      one: '$count минута',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
