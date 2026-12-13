// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get openMovie => 'Otwórz wideo';

  @override
  String get undoTooltip => 'Cofnij';

  @override
  String get redoTooltip => 'Ponów';

  @override
  String get openAnotherMovie => 'Otwórz inne wideo';

  @override
  String get openAnotherMovieTooltip =>
      'Eksport trwa dalej, gdy otwierasz i konfigurujesz inne wideo';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate kl./s';
  }

  @override
  String get addToExportQueue => 'Dodaj do kolejki eksportu';

  @override
  String get exportEnhancedMovie => 'Eksportuj ulepszone wideo';

  @override
  String get aboutTooltip => 'O programie Open Video Enhancer';

  @override
  String get language => 'Język';

  @override
  String get languageSystemDefault => 'Domyślny systemu';

  @override
  String exportFileName(String name) {
    return '$name ulepszone';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Wolne i otwarte oprogramowanie na licencji MIT. Dołączone narzędzia mają własne licencje, wymienione w sekcji „$viewLicenses”.';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Autor: $author';
  }

  @override
  String get aboutWebsite => 'Strona internetowa';

  @override
  String get aboutSourceCode => 'Kod źródłowy';

  @override
  String get welcomeTitle => 'Upuść tutaj wideo';

  @override
  String get welcomeDescription =>
      'Każde wideo, od zgranej taśmy filmowej lub kasety VHS po nagranie z telefonu, zostanie oczyszczone bez utraty charakteru nośnika.';

  @override
  String get toolsTitle => 'Potrzebny jest ffmpeg';

  @override
  String get toolsBundledFailed =>
      'Nie udało się uruchomić na tym komputerze ffmpeg dołączonego do Open Video Enhancer. Zamiast niego możesz zainstalować własną kopię.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer działa dzięki ffmpeg, wolnemu i otwartemu narzędziu do wideo. Zainstaluj wersję z libvidstab, na przykład z ffmpeg.org, i wybierz folder, w którym się znajduje.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer działa dzięki ffmpeg, wolnemu i otwartemu narzędziu do wideo. Zainstaluj pełną wersję za pomocą Homebrew, uruchamiając w aplikacji Terminal:';

  @override
  String get toolsPlainFormula =>
      'Zwykła formuła ffmpeg też zadziała, ale z prostszą stabilizacją.';

  @override
  String get toolsCheckAgain => 'Sprawdź ponownie';

  @override
  String get toolsChooseFolder => 'Wybierz folder z ffmpeg';

  @override
  String get navEnhance => 'Ulepszanie';

  @override
  String get navQueue => 'Kolejka';

  @override
  String get sectionCleanup => 'Oczyszczanie';

  @override
  String get sectionStabilize => 'Stabilizacja';

  @override
  String get sectionCharacter => 'Charakter';

  @override
  String get sectionDetail => 'Szczegóły';

  @override
  String get sectionColor => 'Kolor';

  @override
  String get sectionFrame => 'Kadr';

  @override
  String get sectionSound => 'Dźwięk';

  @override
  String get sectionExportFormat => 'Format eksportu';

  @override
  String get sectionFilter => 'Filtr';

  @override
  String get noiseLabel => 'Szum';

  @override
  String get noiseHelp => 'Usuwa szum, który zmienia się z klatki na klatkę.';

  @override
  String get noiseMethodLabel => 'Metoda';

  @override
  String get noiseMethodHelp =>
      'Szybka wygładza każdą klatkę w stronę poprzedniej. Zrównoważona uśrednia tylko piksele, które się nie ruszają. Najlepsza dodaje wolniejszy przebieg, który szuka podobnych miejsc w obrębie każdej klatki. Z kompensacją ruchu śledzi ruch z klatki na klatkę, więc usuwa znacznie więcej ziarna bez rozmazywania.';

  @override
  String get motionUnavailableNote =>
      'Odszumianie z kompensacją ruchu wymaga dołączonego do aplikacji VapourSynth, który na macOS wymaga macOS 15 lub nowszego. Zamiast niego używana jest metoda Najlepsza.';

  @override
  String get colorNoiseLabel => 'Szum kolorów';

  @override
  String get colorNoiseHelp =>
      'Wygładza kolorowe plamki i smugi bez naruszania szczegółów jasności.';

  @override
  String get compressionBlocksLabel => 'Bloki kompresji';

  @override
  String get compressionBlocksHelp =>
      'Zmiękcza krawędzie bloków pozostawione przez zgranie z niskim bitrate.';

  @override
  String get dustLabel => 'Kurz i rysy';

  @override
  String get dustHelp =>
      'Naprawia plamki, które pojawiają się tylko na jednej klatce. Może też usunąć drobne, szybko poruszające się szczegóły.';

  @override
  String get flickerLabel => 'Migotanie';

  @override
  String get flickerHelp =>
      'Wyrównuje jasność, która pulsuje z klatki na klatkę.';

  @override
  String get flickerDetail => 'Wyrównaj jasność';

  @override
  String get steadinessLabel => 'Stabilność';

  @override
  String get steadinessHelp =>
      'Wygładza drgania kamery, co pomaga też w odszumianiu.';

  @override
  String get movingEdgesLabel => 'Ruchome krawędzie';

  @override
  String get movingEdgesHelp =>
      'Powiększ ukrywa krawędzie, od których odsuwa się ustabilizowany obraz. Wypełnij powtarza tam obraz, a Zostaw czarne je pokazuje.';

  @override
  String get deshakeNote =>
      'Używana jest prostsza stabilizacja. Aby skorzystać ze stabilniejszej metody dwuprzebiegowej, użyj ffmpeg z libvidstab, na przykład ffmpeg-full z Homebrew.';

  @override
  String get keepTextureLabel => 'Zachowaj fakturę';

  @override
  String get keepTextureHelp =>
      'Przywraca część oryginalnego ziarna i szumu, aby obraz nie wyglądał jak z wosku.';

  @override
  String get addGrainLabel => 'Dodaj ziarno';

  @override
  String get addGrainHelp => 'Nakłada drobne, filmowe ziarno na gotowy obraz.';

  @override
  String get cadenceLabel => 'Oryginalna kadencja';

  @override
  String get cadenceHelp =>
      'Usuwa powtórzone klatki, aby ruch płynął z liczbą klatek na sekundę, z jaką wideo zostało nagrane.';

  @override
  String get cadenceNone => 'Nie znaleziono powtórzonych klatek';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Jedna na $cycle klatki jest powtórzeniem',
      many: 'Jedna na $cycle klatek jest powtórzeniem',
      few: 'Jedna na $cycle klatki jest powtórzeniem',
      one: 'Jedna na $cycle klatkę jest powtórzeniem',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Nagrany z prędkością';

  @override
  String get recordedAtHelp =>
      'Liczba klatek na sekundę, z jaką nakręcono film, w 8 mm często 16 lub 18. Film zeskanowany z większą liczbą klatek odtwarza się za szybko; to przywraca obrazowi i dźwiękowi prędkość nagrania.';

  @override
  String recordedAtRate(int rate) {
    return '$rate kl./s';
  }

  @override
  String get heightLabel => 'Wysokość';

  @override
  String get heightHelp =>
      'Wysokość eksportowanego wideo. Szerokość wynika z proporcji obrazu.';

  @override
  String get learnedUpscalingLabel => 'Skalowanie AI';

  @override
  String get learnedUpscalingHelp =>
      'Sieć neuronowa odtwarza drobne szczegóły, takie jak oczy, włosy i krawędzie, podczas powiększania obrazu i miesza je ze zwykłym powiększeniem w tej proporcji. Działa wolno, około cztery razy dłużej niż trwa wideo lub dłużej. Najlepiej około 50.';

  @override
  String get upscalingNoGpuNote =>
      'Nie udało się uruchomić skalowania AI na karcie graficznej tego komputera, więc używane jest zwykłe powiększenie.';

  @override
  String get upscalingMissingNote =>
      'Skalowanie AI wymaga dołączonego do aplikacji Real-ESRGAN, więc używane jest zwykłe powiększenie.';

  @override
  String get upscalingNoEnlargementNote =>
      'Wybrana wysokość nie powiększa obrazu, więc skalowanie AI nic nie daje. Wybierz większą wysokość.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Szacowany czas dla całego wideo: $duration. Liczba klatek: $frames, około $rate kl./s.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Szacowany czas dla zaznaczonego fragmentu: $duration. Liczba klatek: $frames, około $rate kl./s.';
  }

  @override
  String get clarityLabel => 'Przejrzystość';

  @override
  String get clarityHelp => 'Zwiększa kontrast między sąsiednimi obszarami.';

  @override
  String get sharpenLabel => 'Wyostrzanie';

  @override
  String get sharpenHelp => 'Wyostrza drobne krawędzie po skalowaniu.';

  @override
  String get restoreColorsLabel => 'Przywróć kolory';

  @override
  String get restoreColorsHelp =>
      'Mierzy każde ujęcie, usuwa jego zafarb i przywraca zakres tonalny. Do wyblakłej lub zabarwionej taśmy filmowej.';

  @override
  String get whiteBalanceLabel => 'Balans bieli';

  @override
  String get whiteBalanceHelp =>
      'Sprowadza zafarb do neutralnego, scena po scenie.';

  @override
  String get levelsLabel => 'Poziomy';

  @override
  String get levelsHelp => 'Rozciąga z powrotem wyblakłe czernie i biele.';

  @override
  String get warmthLabel => 'Ciepło';

  @override
  String get brightnessLabel => 'Jasność';

  @override
  String get contrastLabel => 'Kontrast';

  @override
  String get saturationLabel => 'Nasycenie';

  @override
  String get midtonesLabel => 'Półcienie';

  @override
  String get midtonesHelp => 'Podnosi lub obniża środek zakresu jasności.';

  @override
  String get blackBordersLabel => 'Czarne pasy';

  @override
  String get blackBordersHelp => 'Przycina do obszaru, w którym jest obraz.';

  @override
  String get blackBordersNone => 'Nie znaleziono pasów';

  @override
  String blackBordersFound(int width, int height) {
    return 'Obraz ma $width x $height';
  }

  @override
  String get rotateLabel => 'Obróć';

  @override
  String get rotateHelp =>
      'Obraca obraz nagrany lub zeskanowany odwrotnie. Czarne pasy i przycięcia odnoszą się do obróconego obrazu.';

  @override
  String get rotateNone => 'Brak';

  @override
  String get rotateClockwise => '90° w prawo';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° w lewo';

  @override
  String get mirrorLabel => 'Odbicie lustrzane';

  @override
  String get mirrorHelp =>
      'Odwraca obraz z lewej na prawą, dla filmu zeskanowanego od złej strony.';

  @override
  String get mirrorDetail => 'Zamień lewą i prawą stronę';

  @override
  String get aspectLabel => 'Kształt';

  @override
  String get aspectHelp =>
      'Kształt, w jakim wyświetlany jest cały kadr. Zmień go, gdy ludzie wyglądają na zbyt wąskich lub zbyt szerokich, jak w panoramicznym DV i DVD oznaczonym jako 4:3.';

  @override
  String get asStored => 'Jak zapisano';

  @override
  String get trimTopLabel => 'Przytnij górę';

  @override
  String get trimBottomLabel => 'Przytnij dół';

  @override
  String get trimBottomHelp =>
      'Ukrywa migoczącą linię na dole nagrania z kasety lub krawędź następnej klatki taśmy filmowej.';

  @override
  String get trimLeftLabel => 'Przytnij lewo';

  @override
  String get trimRightLabel => 'Przytnij prawo';

  @override
  String get deinterlaceLabel => 'Usuń przeplot';

  @override
  String get deinterlaceHelp =>
      'Zamienia dwa półobrazy wideo z przeplotem w pełne klatki, co zachowuje płynny ruch wideo.';

  @override
  String get deinterlaceAutomaticOn => 'Automatycznie (wł.)';

  @override
  String get deinterlaceAutomaticOff => 'Automatycznie (wył.)';

  @override
  String get formatLabel => 'Format';

  @override
  String get qualityLabel => 'Jakość';

  @override
  String get qualityHelp =>
      'Wyższa jakość zachowuje więcej ziarna i daje większe pliki.';

  @override
  String get encodingLabel => 'Kodowanie';

  @override
  String get filterLabel => 'Filtr';

  @override
  String get filterHelp =>
      'Nadaje gotowemu obrazowi wygląd. Jest stosowany po wszystkich innych ustawieniach i widać go na podglądzie.';

  @override
  String get filterStrengthLabel => 'Siła';

  @override
  String get filterStrengthHelp => 'Jak mocno zastosować filtr.';

  @override
  String get lutNoFile => 'Nie wybrano pliku.';

  @override
  String get lutChooseFile => 'Wybierz plik';

  @override
  String get lutChangeFile => 'Zmień plik';

  @override
  String get soundNone =>
      'To wideo nie ma dźwięku, więc nie ma czego oczyszczać.';

  @override
  String get channelsLabel => 'Kanały';

  @override
  String get channelsHelp =>
      'Używa jednego kanału po obu stronach, gdy drugi jest cichy, buczy lub trzeszczy, albo miesza oba w jeden.';

  @override
  String get channelsAsRecorded => 'Jak nagrano';

  @override
  String get channelsLeft => 'Tylko lewy';

  @override
  String get channelsRight => 'Tylko prawy';

  @override
  String get channelsMix => 'Zmieszaj oba';

  @override
  String get rumbleLabel => 'Dudnienie';

  @override
  String get rumbleHelp =>
      'Usuwa niskie dudnienie od wiatru, dotykania kamery i silników.';

  @override
  String get rumbleDetail => 'Usuń dudnienie';

  @override
  String get humLabel => 'Przydźwięk sieci';

  @override
  String get humHelp =>
      'Usuwa przydźwięk sieci elektrycznej i jego harmoniczne. Automatycznie nasłuchuje w przerwach przydźwięku 50 Hz lub 60 Hz.';

  @override
  String get hissLabel => 'Syczenie';

  @override
  String get hissHelp =>
      'Redukuje stałe syczenie taśmy, zmierzone w jej najcichszym fragmencie. Duże wartości mogą sprawić, że głosy zabrzmią cienko.';

  @override
  String get whistleLabel => 'Pisk linii';

  @override
  String get whistleHelp =>
      'Usuwa wysoki pisk, który linie obrazu kamery wideo lub telewizora przenoszą do dźwięku.';

  @override
  String get whistleDetail => 'Usuń pisk';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Usuń pisk $frequency Hz';
  }

  @override
  String get pausesLabel => 'Przerwy';

  @override
  String get pausesHelp =>
      'Obniża szum, który pozostaje między słowami i dźwiękami.';

  @override
  String get pausesDetail => 'Wycisz przerwy';

  @override
  String get loudnessLabel => 'Głośność';

  @override
  String get loudnessHelp =>
      'Dopasuj ustawia wideo na wspólną głośność jednym stałym wzmocnieniem i zachowuje różnicę między cichymi a głośnymi fragmentami. Wyrównaj dodatkowo podnosi ciche fragmenty i ścisza głośne.';

  @override
  String get soundMeasuring => 'Mierzenie szumu i przydźwięku w dźwięku.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Poziom szumu $floor dB, nie znaleziono przydźwięku.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Poziom szumu $floor dB, znaleziono przydźwięk $frequency Hz.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Nie udało się zmierzyć dźwięku, więc redukcja syczenia przyjmuje poziom szumu $floor dB.';
  }

  @override
  String get presets => 'Presety';

  @override
  String get enhancement => 'Ulepszenie';

  @override
  String get choosePreset => 'Wybierz preset';

  @override
  String get presetSuggested => 'Sugerowany';

  @override
  String presetSuggestedFor(String reason) {
    return 'Sugerowany dla tego wideo. $reason';
  }

  @override
  String get adjustedByHand => 'Dostosowano ręcznie';

  @override
  String get withFilter => 'Z filtrem';

  @override
  String get backToPreset => 'Wróć do presetu';

  @override
  String get savePreset => 'Zapisz preset';

  @override
  String get deletePreset => 'Usuń preset';

  @override
  String deletePresetQuestion(String name) {
    return 'Usunąć preset „$name”?';
  }

  @override
  String get cancel => 'Anuluj';

  @override
  String get delete => 'Usuń';

  @override
  String get save => 'Zapisz';

  @override
  String get overwrite => 'Zastąp';

  @override
  String get presetName => 'Nazwa';

  @override
  String get presetBuiltInError => 'Wbudowanych presetów nie można zastąpić.';

  @override
  String presetOverwrites(String name) {
    return 'Zastąpi Twój preset „$name”.';
  }

  @override
  String get mediumFilm => 'Taśma 8 mm';

  @override
  String get mediumFilm16 => 'Taśma 16 mm';

  @override
  String get mediumVideo8 => 'Video8 i Hi8';

  @override
  String get mediumDigitalCamera => 'Wczesny aparat cyfrowy';

  @override
  String get mediumRecent => 'Telefon lub nowy aparat';

  @override
  String get strengthGentle => 'Delikatne';

  @override
  String get strengthBalanced => 'Zrównoważone';

  @override
  String get strengthStrong => 'Mocne';

  @override
  String get denoiseFast => 'Szybka';

  @override
  String get denoiseBalanced => 'Zrównoważona';

  @override
  String get denoiseBest => 'Najlepsza';

  @override
  String get denoiseMotion => 'Z kompensacją ruchu';

  @override
  String get deinterlaceAutomatic => 'Automatycznie';

  @override
  String get deinterlaceAlways => 'Zawsze';

  @override
  String get deinterlaceNever => 'Nigdy';

  @override
  String get edgesZoom => 'Powiększ';

  @override
  String get edgesFill => 'Wypełnij';

  @override
  String get edgesBlack => 'Zostaw czarne';

  @override
  String get humOff => 'Wyłączone';

  @override
  String get humAutomatic => 'Automatycznie';

  @override
  String get loudnessOff => 'Wyłączona';

  @override
  String get loudnessMatch => 'Dopasuj';

  @override
  String get loudnessEvenOut => 'Wyrównaj';

  @override
  String get heightOriginal => 'Oryginalna';

  @override
  String codecHardware(String codec) {
    return '$codec (sprzętowo)';
  }

  @override
  String get speedFast => 'Szybkie';

  @override
  String get speedBalanced => 'Zrównoważone';

  @override
  String get speedSmallest => 'Najmniejszy plik';

  @override
  String get lookGroupWarm => 'Ciepłe';

  @override
  String get lookGroupCool => 'Chłodne';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Film';

  @override
  String get lookGroupBlackAndWhite => 'Czarno-białe';

  @override
  String get lookGroupCinematic => 'Kinowe';

  @override
  String get lookGroupVivid => 'Żywe';

  @override
  String get lookGroupCustom => 'Własne';

  @override
  String get lookNone => 'Brak';

  @override
  String get lookGoldenHour => 'Złota godzina';

  @override
  String get lookSepia => 'Sepia';

  @override
  String get lookSunset => 'Zachód słońca';

  @override
  String get lookNordic => 'Nordycki';

  @override
  String get lookMoonlight => 'Światło księżyca';

  @override
  String get lookArctic => 'Arktyka';

  @override
  String get lookFaded => 'Wyblakły';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Lata 70.';

  @override
  String get lookInstant => 'Zdjęcie natychmiastowe';

  @override
  String get lookSlideFilm => 'Slajd';

  @override
  String get lookNegativeFilm => 'Negatyw';

  @override
  String get lookCrossProcessed => 'Cross processing';

  @override
  String get lookNeutral => 'Neutralny';

  @override
  String get lookHighContrast => 'Wysoki kontrast';

  @override
  String get lookSilvery => 'Srebrzysty';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Wyrazisty';

  @override
  String get lookCustom => 'Własny plik LUT';

  @override
  String get progressAnalyzing => 'Analizowanie ruchu kamery';

  @override
  String get progressMeasuringColors => 'Mierzenie kolorów';

  @override
  String get progressPreparing => 'Przygotowywanie klatek';

  @override
  String get progressEnhancing => 'Ulepszanie';

  @override
  String get progressPreview => 'Renderowanie podglądu';

  @override
  String get progressUpscaling => 'Skalowanie';

  @override
  String get measuringMovie => 'Analizowanie wideo';

  @override
  String get renderingFirstPreview => 'Renderowanie pierwszego podglądu';

  @override
  String get loadingClip => 'Wczytywanie klipu';

  @override
  String get renderingPreviewClip => 'Renderowanie klipu podglądu';

  @override
  String get play => 'Odtwórz';

  @override
  String get pause => 'Wstrzymaj';

  @override
  String get resume => 'Wznów';

  @override
  String get close => 'Zamknij';

  @override
  String get original => 'Oryginał';

  @override
  String get enhanced => 'Ulepszone';

  @override
  String playPreview(int seconds) {
    return 'Odtwórz podgląd ($seconds s)';
  }

  @override
  String get backToStillFrame => 'Wróć do stopklatki';

  @override
  String get exportingWholeMovie => 'Eksport całego wideo';

  @override
  String exportingRange(String start, String end) {
    return 'Eksport od $start do $end';
  }

  @override
  String get startHere => 'Zacznij tutaj';

  @override
  String get endHere => 'Zakończ tutaj';

  @override
  String get exportWholeMovie => 'Eksportuj całe wideo';

  @override
  String get exportQueue => 'Kolejka eksportu';

  @override
  String get exportQueueHelp =>
      'Eksporty są wykonywane po kolei od góry. Przeciągnij je, aby zmienić kolejność.';

  @override
  String get clearFinished => 'Wyczyść zakończone';

  @override
  String queueFromInto(String source, String folder) {
    return 'Z $source do $folder';
  }

  @override
  String get cancelAndRemove => 'Anuluj i usuń';

  @override
  String get remove => 'Usuń';

  @override
  String timeLeft(String time) {
    return 'Pozostało $time';
  }

  @override
  String get queueStarting => 'Uruchamianie';

  @override
  String queueWaiting(int place, String duration) {
    return 'Oczekuje, nr $place w kolejce, $duration wideo';
  }

  @override
  String get statusPaused => 'Wstrzymano';

  @override
  String get statusDone => 'Gotowe';

  @override
  String get statusFailed => 'Niepowodzenie';

  @override
  String exportingFile(String file) {
    return 'Eksportowanie $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Eksportowanie $file w tle';
  }

  @override
  String pausedFile(String file) {
    return 'Wstrzymano $file';
  }

  @override
  String pausedFileBackground(String file) {
    return 'Wstrzymano $file w tle';
  }

  @override
  String get openAnotherMeanwhile =>
      'W międzyczasie możesz otworzyć inne wideo';

  @override
  String framesPerSecond(String rate) {
    return '$rate kl./s';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze $count w kolejce',
      many: 'Jeszcze $count w kolejce',
      few: 'Jeszcze $count w kolejce',
      one: 'Jeszcze $count w kolejce',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Zapisano $path';
  }

  @override
  String get revealInFinder => 'Pokaż w Finderze';

  @override
  String get revealInExplorer => 'Pokaż w Eksploratorze plików';

  @override
  String get revealInFolder => 'Pokaż w folderze';

  @override
  String updateAvailable(String version) {
    return 'Dostępna jest wersja $version Open Video Enhancer.';
  }

  @override
  String get download => 'Pobierz';

  @override
  String get fileTypeMovies => 'Wideo';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'Eksport $file nie powiódł się.';
  }

  @override
  String errorOpen(String file) {
    return 'Nie można otworzyć $file.';
  }

  @override
  String errorLut(String file) {
    return 'Nie można użyć $file jako filtra.';
  }

  @override
  String get errorMeasure => 'Nie można zmierzyć zaznaczonego fragmentu.';

  @override
  String get errorPreviewClip => 'Nie można wyrenderować klipu podglądu.';

  @override
  String get errorPreview => 'Nie można wyrenderować podglądu.';

  @override
  String get errorOverwriteOriginal =>
      'Wybierz inną nazwę. Oryginalne wideo nigdy nie jest zastępowane.';

  @override
  String errorQueueCollision(String file) {
    return 'Inny eksport w kolejce już zapisuje do $file. Wybierz inną nazwę.';
  }

  @override
  String get reasonDv => 'Plik zawiera wideo DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Bez dźwięku, $rate kl./s, jak skan taśmy filmowej.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Odtwarzane z $rate kl./s, jak film dźwiękowy.';
  }

  @override
  String get reasonHeadSwitching =>
      'Dolne linie są poszarpane jak przy przełączaniu głowic magnetowidu.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Mały obraz z $rate kl./s, jak z wczesnego aparatu cyfrowego.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Mały obraz zapisany jako $codec, jak z wczesnego aparatu cyfrowego.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Kolory szumią jak na analogowej kasecie wideo.';

  @override
  String get reasonDvd => 'Plik zawiera wideo MPEG-2, jak na DVD.';

  @override
  String reasonSharp(int height) {
    return 'Ostry obraz o wysokości $height linii, bez śladów taśmy.';
  }

  @override
  String get reasonStandardDefinition =>
      'Obraz w standardowej rozdzielczości, najczęściej pochodzący z VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Obraz w standardowej rozdzielczości bez śladów taśmy, jak z DV.';

  @override
  String get durationUnderMinute => 'poniżej minuty';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godziny',
      many: '$count godzin',
      few: '$count godziny',
      one: '$count godzina',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuty',
      many: '$count minut',
      few: '$count minuty',
      one: '$count minuta',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
