// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get openMovie => 'Åbn video';

  @override
  String get undoTooltip => 'Fortryd';

  @override
  String get redoTooltip => 'Annuller fortryd';

  @override
  String get openAnotherMovie => 'Åbn en anden video';

  @override
  String get openAnotherMovieTooltip =>
      'Eksporten fortsætter, mens du åbner og indstiller en anden video';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate billeder pr. sekund';
  }

  @override
  String get addToExportQueue => 'Føj til eksportkøen';

  @override
  String get exportEnhancedMovie => 'Eksportér forbedret video';

  @override
  String get aboutTooltip => 'Om Open Video Enhancer';

  @override
  String get language => 'Sprog';

  @override
  String get languageSystemDefault => 'Systemstandard';

  @override
  String exportFileName(String name) {
    return '$name forbedret';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Fri og open source under MIT-licensen. De medfølgende værktøjer har deres egne licenser, som er angivet under »$viewLicenses«.';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Lavet af $author';
  }

  @override
  String get aboutWebsite => 'Websted';

  @override
  String get aboutSourceCode => 'Kildekode';

  @override
  String get welcomeTitle => 'Slip en video her';

  @override
  String get welcomeDescription =>
      'Alle videoer, fra overført film eller VHS til optagelser fra en mobil, bliver renset op uden at miste mediets særpræg.';

  @override
  String get toolsTitle => 'ffmpeg er påkrævet';

  @override
  String get toolsBundledFailed =>
      'Den ffmpeg, der følger med Open Video Enhancer, kunne ikke starte på denne computer. Du kan installere din egen version i stedet.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer udfører sit arbejde med ffmpeg, et gratis videoværktøj med åben kildekode. Installér en version, der indeholder libvidstab, for eksempel fra ffmpeg.org, og vælg den mappe, den ligger i.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer udfører sit arbejde med ffmpeg, et gratis videoværktøj med åben kildekode. Installér den fulde version med Homebrew ved at køre dette i Terminal:';

  @override
  String get toolsPlainFormula =>
      'Den almindelige ffmpeg-formel virker også, med en enklere stabilisering.';

  @override
  String get toolsCheckAgain => 'Tjek igen';

  @override
  String get toolsChooseFolder => 'Vælg mappen med ffmpeg';

  @override
  String get navEnhance => 'Forbedr';

  @override
  String get navQueue => 'Kø';

  @override
  String get sectionCleanup => 'Rensning';

  @override
  String get sectionStabilize => 'Stabilisering';

  @override
  String get sectionCharacter => 'Særpræg';

  @override
  String get sectionDetail => 'Detaljer';

  @override
  String get sectionColor => 'Farve';

  @override
  String get sectionFrame => 'Billedkant';

  @override
  String get sectionSound => 'Lyd';

  @override
  String get sectionExportFormat => 'Eksportformat';

  @override
  String get sectionFilter => 'Filter';

  @override
  String get noiseLabel => 'Støj';

  @override
  String get noiseHelp =>
      'Fjerner støj, der ændrer sig fra billede til billede.';

  @override
  String get noiseMethodLabel => 'Støjmetode';

  @override
  String get noiseMethodHelp =>
      'Hurtig udjævner hvert billede mod det forrige. Afbalanceret tager kun gennemsnittet af pixels, der står stille. Bedst tilføjer en langsommere gennemgang, der finder lignende områder inden for hvert billede. Bevægelseskompenseret følger bevægelsen fra billede til billede og fjerner derfor meget mere korn uden at udtvære.';

  @override
  String get motionUnavailableNote =>
      'Bevægelseskompenseret støjfjernelse kræver den VapourSynth, der følger med appen, og på macOS kræver det macOS 15 eller nyere. Bedst bruges i stedet.';

  @override
  String get colorNoiseLabel => 'Farvestøj';

  @override
  String get colorNoiseHelp =>
      'Udjævner farvede prikker og udtværing uden at røre detaljerne i lysstyrken.';

  @override
  String get compressionBlocksLabel => 'Komprimeringsblokke';

  @override
  String get compressionBlocksHelp =>
      'Blødgør blokkanterne efter en overførsel med lav bithastighed.';

  @override
  String get dustLabel => 'Støv og ridser';

  @override
  String get dustHelp =>
      'Reparerer prikker, der kun ses på et enkelt billede. Kan også fjerne små detaljer, der bevæger sig hurtigt.';

  @override
  String get flickerLabel => 'Flimmer';

  @override
  String get flickerHelp =>
      'Udjævner lysstyrke, der pumper fra billede til billede.';

  @override
  String get flickerDetail => 'Udjævn lysstyrken';

  @override
  String get steadinessLabel => 'Stabilitet';

  @override
  String get steadinessHelp =>
      'Udglatter et rystet kamera, hvilket også hjælper støjfjernelsen.';

  @override
  String get movingEdgesLabel => 'Bevægelige kanter';

  @override
  String get movingEdgesHelp =>
      'Zoom ind skjuler de kanter, som det stabiliserede billede bevæger sig væk fra. Udfyld gentager billedet der, og Lad være sort viser dem.';

  @override
  String get deshakeNote =>
      'En enklere stabilisering bruges. Brug en ffmpeg med libvidstab, for eksempel ffmpeg-full fra Homebrew, for at få den mere stabile metode med to gennemløb.';

  @override
  String get keepTextureLabel => 'Bevar tekstur';

  @override
  String get keepTextureHelp =>
      'Blander en del af det oprindelige korn og den oprindelige støj tilbage, så billedet ikke bliver voksagtigt.';

  @override
  String get addGrainLabel => 'Tilføj korn';

  @override
  String get addGrainHelp =>
      'Lægger et fint, filmagtigt korn over det færdige billede.';

  @override
  String get cadenceLabel => 'Original kadence';

  @override
  String get cadenceHelp =>
      'Fjerner gentagne billeder, så bevægelsen kører med den billedfrekvens, videoen blev optaget med.';

  @override
  String get cadenceNone => 'Ingen gentagne billeder fundet';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Ét ud af $cycle billeder er en gentagelse',
      one: 'Ét ud af $cycle billede er en gentagelse',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Optaget med';

  @override
  String get recordedAtHelp =>
      'Den billedfrekvens filmen blev optaget med, ofte 16 eller 18 for 8 mm. En film, der er scannet med en højere billedfrekvens, spiller for hurtigt; dette bringer billede og lyd tilbage til den hastighed, de blev optaget med.';

  @override
  String recordedAtRate(int rate) {
    return '$rate billeder pr. sekund';
  }

  @override
  String get heightLabel => 'Højde';

  @override
  String get heightHelp =>
      'Højden på den eksporterede video. Bredden følger af billedets format.';

  @override
  String get learnedUpscalingLabel => 'AI-opskalering';

  @override
  String get learnedUpscalingHelp =>
      'Et neuralt netværk gentegner fine detaljer som øjne, hår og kanter, mens billedet forstørres, blandet med den almindelige forstørrelse i denne grad. Det er langsomt og tager omkring fire gange så lang tid, som videoen varer, eller mere. Bedst omkring 50.';

  @override
  String get upscalingNoGpuNote =>
      'AI-opskalering kunne ikke køre på denne computers grafikprocessor, så den almindelige forstørrelse bruges.';

  @override
  String get upscalingMissingNote =>
      'AI-opskalering kræver den Real-ESRGAN, der følger med appen, så den almindelige forstørrelse bruges.';

  @override
  String get upscalingNoEnlargementNote =>
      'Den valgte højde forstørrer ikke billedet, så AI-opskalering gør ingenting. Vælg en større højde.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Tager omkring $duration for hele videoen, $frames billeder med omkring $rate billeder pr. sekund.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Tager omkring $duration for den valgte del, $frames billeder med omkring $rate billeder pr. sekund.';
  }

  @override
  String get clarityLabel => 'Klarhed';

  @override
  String get clarityHelp => 'Øger kontrasten mellem tilstødende områder.';

  @override
  String get sharpenLabel => 'Skarphed';

  @override
  String get sharpenHelp => 'Gør fine kanter skarpere efter skaleringen.';

  @override
  String get restoreColorsLabel => 'Gendan farver';

  @override
  String get restoreColorsHelp =>
      'Måler hver optagelse, fjerner dens farvestik og gendanner dens toneomfang, til falmet eller misfarvet film.';

  @override
  String get whiteBalanceLabel => 'Hvidbalance';

  @override
  String get whiteBalanceHelp =>
      'Trækker et farvestik mod neutralt, scene for scene.';

  @override
  String get levelsLabel => 'Niveauer';

  @override
  String get levelsHelp => 'Strækker falmede sorte og hvide toner ud igen.';

  @override
  String get warmthLabel => 'Varme';

  @override
  String get brightnessLabel => 'Lysstyrke';

  @override
  String get contrastLabel => 'Kontrast';

  @override
  String get saturationLabel => 'Mætning';

  @override
  String get midtonesLabel => 'Mellemtoner';

  @override
  String get midtonesHelp => 'Hæver eller sænker midten af lysstyrkeområdet.';

  @override
  String get blackBordersLabel => 'Sorte kanter';

  @override
  String get blackBordersHelp =>
      'Beskærer til det område, der indeholder billedet.';

  @override
  String get blackBordersNone => 'Ingen kanter fundet';

  @override
  String blackBordersFound(int width, int height) {
    return 'Billedet er $width x $height';
  }

  @override
  String get rotateLabel => 'Rotér';

  @override
  String get rotateHelp =>
      'Drejer et billede, der er filmet eller scannet forkert vej. Sorte kanter og beskæring følger det drejede billede.';

  @override
  String get rotateNone => 'Ingen';

  @override
  String get rotateClockwise => '90° med uret';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° mod uret';

  @override
  String get mirrorLabel => 'Spejlvend';

  @override
  String get mirrorHelp =>
      'Vender billedet fra venstre mod højre, til en film der er scannet fra den forkerte side.';

  @override
  String get mirrorDetail => 'Byt venstre og højre';

  @override
  String get aspectLabel => 'Form';

  @override
  String get aspectHelp =>
      'Den form hele billedet vises i. Skift den, når folk ser for tynde eller for brede ud, som på widescreen-DV og -DVD, der er markeret som 4:3.';

  @override
  String get asStored => 'Som gemt';

  @override
  String get trimTopLabel => 'Beskær top';

  @override
  String get trimBottomLabel => 'Beskær bund';

  @override
  String get trimBottomHelp =>
      'Skjuler den flimrende linje nederst på et bånd eller kanten af det næste filmbillede.';

  @override
  String get trimLeftLabel => 'Beskær venstre';

  @override
  String get trimRightLabel => 'Beskær højre';

  @override
  String get deinterlaceLabel => 'Deinterlacing';

  @override
  String get deinterlaceHelp =>
      'Laver de to felter i interlaced video om til hele billeder, hvilket bevarer videoens flydende bevægelse.';

  @override
  String get deinterlaceAutomaticOn => 'Automatisk (til)';

  @override
  String get deinterlaceAutomaticOff => 'Automatisk (fra)';

  @override
  String get formatLabel => 'Format';

  @override
  String get qualityLabel => 'Kvalitet';

  @override
  String get qualityHelp =>
      'Højere kvalitet bevarer mere korn og giver større filer.';

  @override
  String get encodingLabel => 'Kodning';

  @override
  String get filterLabel => 'Filter';

  @override
  String get filterHelp =>
      'Giver det færdige billede et udtryk. Filteret anvendes efter alle andre indstillinger og ses i forhåndsvisningen.';

  @override
  String get filterStrengthLabel => 'Styrke';

  @override
  String get filterStrengthHelp => 'Hvor kraftigt filteret anvendes.';

  @override
  String get lutNoFile => 'Ingen fil valgt.';

  @override
  String get lutChooseFile => 'Vælg fil';

  @override
  String get lutChangeFile => 'Skift fil';

  @override
  String get soundNone =>
      'Denne video har ingen lyd, så der er intet at rense.';

  @override
  String get channelsLabel => 'Kanaler';

  @override
  String get channelsHelp =>
      'Bruger én kanal i begge sider, når den anden er tavs, brummer eller knaser, eller blander begge til én.';

  @override
  String get channelsAsRecorded => 'Som optaget';

  @override
  String get channelsLeft => 'Kun venstre';

  @override
  String get channelsRight => 'Kun højre';

  @override
  String get channelsMix => 'Bland begge';

  @override
  String get rumbleLabel => 'Rumlen';

  @override
  String get rumbleHelp =>
      'Fjerner dyb rumlen fra vind, håndtering og motorer.';

  @override
  String get rumbleDetail => 'Fjern rumlen';

  @override
  String get humLabel => 'Netbrum';

  @override
  String get humHelp =>
      'Fjerner brummen fra elnettet og dens overtoner. Automatisk lytter efter brum på 50 Hz eller 60 Hz i pauserne.';

  @override
  String get hissLabel => 'Båndsus';

  @override
  String get hissHelp =>
      'Mindsker båndets jævne sus, sådan som det høres i den stilleste passage. Høje værdier kan få stemmer til at lyde tynde.';

  @override
  String get whistleLabel => 'Linjefløjt';

  @override
  String get whistleHelp =>
      'Fjerner den høje fløjtetone, som billedlinjerne i et videokamera eller fjernsyn lækker ind i lyden.';

  @override
  String get whistleDetail => 'Fjern fløjtetonen';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Fjern fløjtetonen på $frequency Hz';
  }

  @override
  String get pausesLabel => 'Pauser';

  @override
  String get pausesHelp =>
      'Sænker den støj, der er tilbage mellem ord og lyde.';

  @override
  String get pausesDetail => 'Gør pauserne stille';

  @override
  String get loudnessLabel => 'Lydstyrke';

  @override
  String get loudnessHelp =>
      'Normalisér giver videoen en standardlydstyrke med én fast forstærkning og bevarer forskellen mellem stille og høje passager. Udjævn hæver også stille passager og sænker høje.';

  @override
  String get soundMeasuring => 'Måler lydens støj og brum.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Støjgulv $floor dB, ingen brum fundet.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Støjgulv $floor dB, brum på $frequency Hz fundet.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Lyden kunne ikke måles, så fjernelsen af båndsus går ud fra et støjgulv på $floor dB.';
  }

  @override
  String get presets => 'Presets';

  @override
  String get enhancement => 'Forbedring';

  @override
  String get choosePreset => 'Vælg et preset';

  @override
  String get presetSuggested => 'Foreslået';

  @override
  String presetSuggestedFor(String reason) {
    return 'Foreslået til denne video. $reason';
  }

  @override
  String get adjustedByHand => 'Justeret manuelt';

  @override
  String get withFilter => 'Med et filter';

  @override
  String get backToPreset => 'Tilbage til preset';

  @override
  String get savePreset => 'Gem preset';

  @override
  String get deletePreset => 'Slet preset';

  @override
  String deletePresetQuestion(String name) {
    return 'Slet presettet »$name«?';
  }

  @override
  String get cancel => 'Annuller';

  @override
  String get delete => 'Slet';

  @override
  String get save => 'Gem';

  @override
  String get overwrite => 'Overskriv';

  @override
  String get presetName => 'Navn';

  @override
  String get presetBuiltInError => 'Indbyggede presets kan ikke overskrives.';

  @override
  String presetOverwrites(String name) {
    return 'Overskriver dit preset »$name«.';
  }

  @override
  String get mediumFilm => '8 mm-film';

  @override
  String get mediumFilm16 => '16 mm-film';

  @override
  String get mediumVideo8 => 'Video8 og Hi8';

  @override
  String get mediumDigitalCamera => 'Tidligt digitalkamera';

  @override
  String get mediumRecent => 'Mobil eller nyt kamera';

  @override
  String get strengthGentle => 'Skånsom';

  @override
  String get strengthBalanced => 'Afbalanceret';

  @override
  String get strengthStrong => 'Kraftig';

  @override
  String get denoiseFast => 'Hurtig';

  @override
  String get denoiseBalanced => 'Afbalanceret';

  @override
  String get denoiseBest => 'Bedst';

  @override
  String get denoiseMotion => 'Bevægelseskompenseret';

  @override
  String get deinterlaceAutomatic => 'Automatisk';

  @override
  String get deinterlaceAlways => 'Altid';

  @override
  String get deinterlaceNever => 'Aldrig';

  @override
  String get edgesZoom => 'Zoom ind';

  @override
  String get edgesFill => 'Udfyld';

  @override
  String get edgesBlack => 'Lad være sort';

  @override
  String get humOff => 'Fra';

  @override
  String get humAutomatic => 'Automatisk';

  @override
  String get loudnessOff => 'Fra';

  @override
  String get loudnessMatch => 'Normalisér';

  @override
  String get loudnessEvenOut => 'Udjævn';

  @override
  String get heightOriginal => 'Original';

  @override
  String codecHardware(String codec) {
    return '$codec (hardware)';
  }

  @override
  String get speedFast => 'Hurtig';

  @override
  String get speedBalanced => 'Afbalanceret';

  @override
  String get speedSmallest => 'Mindste fil';

  @override
  String get lookGroupWarm => 'Varm';

  @override
  String get lookGroupCool => 'Kold';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Film';

  @override
  String get lookGroupBlackAndWhite => 'Sort-hvid';

  @override
  String get lookGroupCinematic => 'Filmisk';

  @override
  String get lookGroupVivid => 'Livlig';

  @override
  String get lookGroupCustom => 'Egne';

  @override
  String get lookNone => 'Ingen';

  @override
  String get lookGoldenHour => 'Golden hour';

  @override
  String get lookSepia => 'Sepia';

  @override
  String get lookSunset => 'Solnedgang';

  @override
  String get lookNordic => 'Nordisk';

  @override
  String get lookMoonlight => 'Måneskin';

  @override
  String get lookArctic => 'Arktisk';

  @override
  String get lookFaded => 'Falmet';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => '70\'erne';

  @override
  String get lookInstant => 'Instantbillede';

  @override
  String get lookSlideFilm => 'Diasfilm';

  @override
  String get lookNegativeFilm => 'Negativfilm';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'Neutral';

  @override
  String get lookHighContrast => 'Høj kontrast';

  @override
  String get lookSilvery => 'Sølvagtig';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Kraftfuld';

  @override
  String get lookCustom => 'Egen LUT-fil';

  @override
  String get progressAnalyzing => 'Analyserer kamerabevægelser';

  @override
  String get progressMeasuringColors => 'Måler farverne';

  @override
  String get progressPreparing => 'Forbereder billederne';

  @override
  String get progressEnhancing => 'Forbedrer';

  @override
  String get progressPreview => 'Renderer forhåndsvisningen';

  @override
  String get progressUpscaling => 'Opskalerer';

  @override
  String get measuringMovie => 'Analyserer videoen';

  @override
  String get renderingFirstPreview => 'Renderer den første forhåndsvisning';

  @override
  String get loadingClip => 'Indlæser klippet';

  @override
  String get renderingPreviewClip => 'Renderer forhåndsklippet';

  @override
  String get play => 'Afspil';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Genoptag';

  @override
  String get close => 'Luk';

  @override
  String get original => 'Original';

  @override
  String get enhanced => 'Forbedret';

  @override
  String playPreview(int seconds) {
    return 'Afspil $seconds sekunders forhåndsvisning';
  }

  @override
  String get backToStillFrame => 'Tilbage til stillbillede';

  @override
  String get exportingWholeMovie => 'Eksporterer hele videoen';

  @override
  String exportingRange(String start, String end) {
    return 'Eksporterer $start til $end';
  }

  @override
  String get startHere => 'Start her';

  @override
  String get endHere => 'Slut her';

  @override
  String get exportWholeMovie => 'Eksportér hele videoen';

  @override
  String get exportQueue => 'Eksportkø';

  @override
  String get exportQueueHelp =>
      'Eksporterne kører én ad gangen fra toppen. Træk i dem for at ændre rækkefølgen.';

  @override
  String get clearFinished => 'Ryd færdige';

  @override
  String queueFromInto(String source, String folder) {
    return 'Fra $source til $folder';
  }

  @override
  String get cancelAndRemove => 'Annuller og fjern';

  @override
  String get remove => 'Fjern';

  @override
  String timeLeft(String time) {
    return '$time tilbage';
  }

  @override
  String get queueStarting => 'Starter';

  @override
  String queueWaiting(int place, String duration) {
    return 'Venter, nummer $place i køen, $duration video';
  }

  @override
  String get statusPaused => 'Sat på pause';

  @override
  String get statusDone => 'Færdig';

  @override
  String get statusFailed => 'Mislykkedes';

  @override
  String exportingFile(String file) {
    return 'Eksporterer $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Eksporterer $file i baggrunden';
  }

  @override
  String pausedFile(String file) {
    return '$file er sat på pause';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file er sat på pause i baggrunden';
  }

  @override
  String get openAnotherMeanwhile => 'Du kan åbne en anden video imens';

  @override
  String framesPerSecond(String rate) {
    return '$rate billeder pr. sekund';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mere i køen',
      one: '1 mere i køen',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Gemte $path';
  }

  @override
  String get revealInFinder => 'Vis i Finder';

  @override
  String get revealInExplorer => 'Vis i Stifinder';

  @override
  String get revealInFolder => 'Vis i mappe';

  @override
  String updateAvailable(String version) {
    return 'Version $version af Open Video Enhancer er tilgængelig.';
  }

  @override
  String get download => 'Hent';

  @override
  String get fileTypeMovies => 'Videoer';

  @override
  String get fileTypeLuts => '3D LUTs';

  @override
  String errorExportFailed(String file) {
    return 'Eksporten af $file mislykkedes.';
  }

  @override
  String errorOpen(String file) {
    return 'Kunne ikke åbne $file.';
  }

  @override
  String errorLut(String file) {
    return 'Kunne ikke bruge $file som filter.';
  }

  @override
  String get errorMeasure => 'Kunne ikke måle den valgte del.';

  @override
  String get errorPreviewClip => 'Kunne ikke rendere forhåndsklippet.';

  @override
  String get errorPreview => 'Kunne ikke rendere forhåndsvisningen.';

  @override
  String get errorOverwriteOriginal =>
      'Vælg et andet navn. Den originale video bliver aldrig overskrevet.';

  @override
  String errorQueueCollision(String file) {
    return 'En anden eksport i køen skriver allerede til $file. Vælg et andet navn.';
  }

  @override
  String get reasonDv => 'Filen indeholder DV-video.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Uden lyd med $rate billeder pr. sekund, ligesom en filmscanning.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Kører med $rate billeder pr. sekund, ligesom lydfilm.';
  }

  @override
  String get reasonHeadSwitching =>
      'De nederste linjer rives i stykker som ved hovedskiftet på et videobånd.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Et lille billede med $rate billeder pr. sekund, ligesom fra et tidligt digitalkamera.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Et lille billede gemt som $codec, ligesom fra et tidligt digitalkamera.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Farverne er lige så støjende som på et analogt videobånd.';

  @override
  String get reasonDvd => 'Filen indeholder MPEG-2-video, ligesom en DVD.';

  @override
  String reasonSharp(int height) {
    return 'Et skarpt billede med $height linjer uden tegn på bånd.';
  }

  @override
  String get reasonStandardDefinition =>
      'Et billede i standardopløsning, som oftest kommer fra VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Et billede i standardopløsning uden tegn på bånd, ligesom DV.';

  @override
  String get durationUnderMinute => 'under et minut';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timer',
      one: '1 time',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutter',
      one: '1 minut',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours og $minutes';
  }
}
