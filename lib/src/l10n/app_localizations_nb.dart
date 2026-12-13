// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get openMovie => 'Åpne video';

  @override
  String get undoTooltip => 'Angre';

  @override
  String get redoTooltip => 'Gjør om';

  @override
  String get openAnotherMovie => 'Åpne en annen video';

  @override
  String get openAnotherMovieTooltip =>
      'Eksporten fortsetter mens du åpner og stiller inn en annen video';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate bilder per sekund';
  }

  @override
  String get addToExportQueue => 'Legg til i eksportkøen';

  @override
  String get exportEnhancedMovie => 'Eksporter forbedret video';

  @override
  String get aboutTooltip => 'Om Open Video Enhancer';

  @override
  String get language => 'Språk';

  @override
  String get languageSystemDefault => 'Systemstandard';

  @override
  String exportFileName(String name) {
    return '$name forbedret';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Fri og åpen kildekode under MIT-lisensen. De medfølgende verktøyene har sine egne lisenser, som er oppført under «$viewLicenses».';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Laget av $author';
  }

  @override
  String get aboutWebsite => 'Nettsted';

  @override
  String get aboutSourceCode => 'Kildekode';

  @override
  String get welcomeTitle => 'Slipp en video her';

  @override
  String get welcomeDescription =>
      'Alle videoer, fra overført film eller VHS til mobilopptak, blir renset opp uten at mediets særpreg går tapt.';

  @override
  String get toolsTitle => 'ffmpeg trengs';

  @override
  String get toolsBundledFailed =>
      'ffmpeg-versjonen som følger med Open Video Enhancer, kunne ikke starte på denne datamaskinen. Du kan installere din egen i stedet.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer gjør jobben sin med ffmpeg, et gratis videoverktøy med åpen kildekode. Installer en versjon som inneholder libvidstab, for eksempel fra ffmpeg.org, og velg mappen den ligger i.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer gjør jobben sin med ffmpeg, et gratis videoverktøy med åpen kildekode. Installer fullversjonen med Homebrew ved å kjøre dette i Terminal:';

  @override
  String get toolsPlainFormula =>
      'Den vanlige ffmpeg-formelen fungerer også, med en enklere stabilisering.';

  @override
  String get toolsCheckAgain => 'Sjekk igjen';

  @override
  String get toolsChooseFolder => 'Velg mappen med ffmpeg';

  @override
  String get navEnhance => 'Forbedre';

  @override
  String get navQueue => 'Kø';

  @override
  String get sectionCleanup => 'Rensing';

  @override
  String get sectionStabilize => 'Stabilisering';

  @override
  String get sectionCharacter => 'Særpreg';

  @override
  String get sectionDetail => 'Detaljer';

  @override
  String get sectionColor => 'Farge';

  @override
  String get sectionFrame => 'Bildekant';

  @override
  String get sectionSound => 'Lyd';

  @override
  String get sectionExportFormat => 'Eksportformat';

  @override
  String get sectionFilter => 'Filter';

  @override
  String get noiseLabel => 'Støy';

  @override
  String get noiseHelp => 'Fjerner støy som endrer seg fra bilde til bilde.';

  @override
  String get noiseMethodLabel => 'Støymetode';

  @override
  String get noiseMethodHelp =>
      'Rask jevner ut hvert bilde mot det forrige. Balansert tar bare gjennomsnittet av piksler som står stille. Best legger til en langsommere gjennomgang som finner lignende områder i hvert bilde. Bevegelseskompensert følger bevegelsen fra bilde til bilde og fjerner derfor mye mer korn uten å smøre ut.';

  @override
  String get motionUnavailableNote =>
      'Bevegelseskompensert støyfjerning krever VapourSynth-versjonen som følger med appen, og på macOS krever den macOS 15 eller nyere. Best brukes i stedet.';

  @override
  String get colorNoiseLabel => 'Fargestøy';

  @override
  String get colorNoiseHelp =>
      'Jevner ut fargede prikker og utsmøring uten å røre detaljene i lysstyrken.';

  @override
  String get compressionBlocksLabel => 'Komprimeringsblokker';

  @override
  String get compressionBlocksHelp =>
      'Myker opp blokkantene etter en overføring med lav bithastighet.';

  @override
  String get dustLabel => 'Støv og riper';

  @override
  String get dustHelp =>
      'Reparerer prikker som bare vises i ett enkelt bilde. Kan også fjerne små detaljer som beveger seg raskt.';

  @override
  String get flickerLabel => 'Flimring';

  @override
  String get flickerHelp =>
      'Jevner ut lysstyrke som pumper fra bilde til bilde.';

  @override
  String get flickerDetail => 'Jevn ut lysstyrken';

  @override
  String get steadinessLabel => 'Stabilitet';

  @override
  String get steadinessHelp =>
      'Jevner ut et ustøtt kamera, noe som også hjelper støyfjerningen.';

  @override
  String get movingEdgesLabel => 'Bevegelige kanter';

  @override
  String get movingEdgesHelp =>
      'Zoom inn skjuler kantene som det stabiliserte bildet beveger seg bort fra. Fyll ut gjentar bildet der, og La være svart viser dem.';

  @override
  String get deshakeNote =>
      'En enklere stabilisering brukes. Bruk en ffmpeg med libvidstab, for eksempel ffmpeg-full fra Homebrew, for den stødigere metoden med to gjennomganger.';

  @override
  String get keepTextureLabel => 'Bevar tekstur';

  @override
  String get keepTextureHelp =>
      'Blander en del av det opprinnelige kornet og støyen tilbake, slik at bildet ikke blir voksaktig.';

  @override
  String get addGrainLabel => 'Legg til korn';

  @override
  String get addGrainHelp =>
      'Legger et fint, filmaktig korn over det ferdige bildet.';

  @override
  String get cadenceLabel => 'Opprinnelig kadens';

  @override
  String get cadenceHelp =>
      'Fjerner gjentatte bilder slik at bevegelsen går i bildefrekvensen videoen ble tatt opp med.';

  @override
  String get cadenceNone => 'Ingen gjentatte bilder funnet';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Ett av $cycle bilder er en gjentakelse',
      one: 'Ett av $cycle bilde er en gjentakelse',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Filmet med';

  @override
  String get recordedAtHelp =>
      'Bildefrekvensen filmen ble tatt opp med, ofte 16 eller 18 for 8 mm. En film som er skannet med høyere bildefrekvens spiller for fort; dette bringer bilde og lyd tilbake til hastigheten de ble tatt opp med.';

  @override
  String recordedAtRate(int rate) {
    return '$rate bilder per sekund';
  }

  @override
  String get heightLabel => 'Høyde';

  @override
  String get heightHelp =>
      'Høyden på den eksporterte videoen. Bredden følger av bildets format.';

  @override
  String get learnedUpscalingLabel => 'AI-oppskalering';

  @override
  String get learnedUpscalingHelp =>
      'Et nevralt nettverk tegner fine detaljer som øyne, hår og kanter på nytt mens bildet forstørres, blandet med den vanlige forstørrelsen i denne graden. Det går sakte og tar omtrent fire ganger så lang tid som videoen varer, eller mer. Best rundt 50.';

  @override
  String get upscalingNoGpuNote =>
      'AI-oppskalering kunne ikke kjøre på grafikkprosessoren i denne datamaskinen, så den vanlige forstørrelsen brukes.';

  @override
  String get upscalingMissingNote =>
      'AI-oppskalering krever Real-ESRGAN-versjonen som følger med appen, så den vanlige forstørrelsen brukes.';

  @override
  String get upscalingNoEnlargementNote =>
      'Den valgte høyden forstørrer ikke bildet, så AI-oppskalering gjør ingenting. Velg en større høyde.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Tar omtrent $duration for hele videoen, $frames bilder med omtrent $rate bilder per sekund.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Tar omtrent $duration for den valgte delen, $frames bilder med omtrent $rate bilder per sekund.';
  }

  @override
  String get clarityLabel => 'Klarhet';

  @override
  String get clarityHelp => 'Øker kontrasten mellom nærliggende områder.';

  @override
  String get sharpenLabel => 'Skarphet';

  @override
  String get sharpenHelp => 'Gjør fine kanter skarpere etter skaleringen.';

  @override
  String get restoreColorsLabel => 'Gjenopprett farger';

  @override
  String get restoreColorsHelp =>
      'Måler hvert opptak, fjerner fargestikket og gjenoppretter toneomfanget, for falmet eller misfarget film.';

  @override
  String get whiteBalanceLabel => 'Hvitbalanse';

  @override
  String get whiteBalanceHelp =>
      'Trekker et fargestikk mot nøytralt, scene for scene.';

  @override
  String get levelsLabel => 'Nivåer';

  @override
  String get levelsHelp => 'Strekker ut falmede svarte og hvite toner igjen.';

  @override
  String get warmthLabel => 'Varme';

  @override
  String get brightnessLabel => 'Lysstyrke';

  @override
  String get contrastLabel => 'Kontrast';

  @override
  String get saturationLabel => 'Metning';

  @override
  String get midtonesLabel => 'Mellomtoner';

  @override
  String get midtonesHelp => 'Hever eller senker midten av lysstyrkeområdet.';

  @override
  String get blackBordersLabel => 'Svarte kanter';

  @override
  String get blackBordersHelp => 'Beskjærer til området som inneholder bildet.';

  @override
  String get blackBordersNone => 'Ingen kanter funnet';

  @override
  String blackBordersFound(int width, int height) {
    return 'Bildet er $width x $height';
  }

  @override
  String get rotateLabel => 'Roter';

  @override
  String get rotateHelp =>
      'Snur et bilde som er filmet eller skannet feil vei. Svarte kanter og beskjæring følger det snudde bildet.';

  @override
  String get rotateNone => 'Ingen';

  @override
  String get rotateClockwise => '90° med klokken';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° mot klokken';

  @override
  String get mirrorLabel => 'Speilvend';

  @override
  String get mirrorHelp =>
      'Snur bildet fra venstre mot høyre, for en film som er skannet fra feil side.';

  @override
  String get mirrorDetail => 'Bytt venstre og høyre';

  @override
  String get aspectLabel => 'Form';

  @override
  String get aspectHelp =>
      'Formen hele bildet vises i. Endre den når folk ser for tynne eller for brede ut, som på widescreen-DV og -DVD som er merket som 4:3.';

  @override
  String get asStored => 'Som lagret';

  @override
  String get trimTopLabel => 'Beskjær topp';

  @override
  String get trimBottomLabel => 'Beskjær bunn';

  @override
  String get trimBottomHelp =>
      'Skjuler den flimrende linjen nederst på et bånd eller kanten av neste filmbilde.';

  @override
  String get trimLeftLabel => 'Beskjær venstre';

  @override
  String get trimRightLabel => 'Beskjær høyre';

  @override
  String get deinterlaceLabel => 'Deinterlacing';

  @override
  String get deinterlaceHelp =>
      'Gjør de to feltene i interlaced video om til hele bilder, noe som bevarer videoens flytende bevegelse.';

  @override
  String get deinterlaceAutomaticOn => 'Automatisk (på)';

  @override
  String get deinterlaceAutomaticOff => 'Automatisk (av)';

  @override
  String get formatLabel => 'Format';

  @override
  String get qualityLabel => 'Kvalitet';

  @override
  String get qualityHelp =>
      'Høyere kvalitet bevarer mer korn og gir større filer.';

  @override
  String get encodingLabel => 'Koding';

  @override
  String get filterLabel => 'Filter';

  @override
  String get filterHelp =>
      'Gir det ferdige bildet et uttrykk. Filteret legges på etter alle andre innstillinger og vises i forhåndsvisningen.';

  @override
  String get filterStrengthLabel => 'Styrke';

  @override
  String get filterStrengthHelp => 'Hvor sterkt filteret legges på.';

  @override
  String get lutNoFile => 'Ingen fil valgt.';

  @override
  String get lutChooseFile => 'Velg fil';

  @override
  String get lutChangeFile => 'Bytt fil';

  @override
  String get soundNone =>
      'Denne videoen har ikke lyd, så det er ingenting å rense.';

  @override
  String get channelsLabel => 'Kanaler';

  @override
  String get channelsHelp =>
      'Bruker én kanal på begge sider når den andre er stille, brummer eller knitrer, eller blander begge til én.';

  @override
  String get channelsAsRecorded => 'Som tatt opp';

  @override
  String get channelsLeft => 'Bare venstre';

  @override
  String get channelsRight => 'Bare høyre';

  @override
  String get channelsMix => 'Bland begge';

  @override
  String get rumbleLabel => 'Rumling';

  @override
  String get rumbleHelp =>
      'Fjerner dyp rumling fra vind, håndtering og motorer.';

  @override
  String get rumbleDetail => 'Fjern rumling';

  @override
  String get humLabel => 'Nettbrum';

  @override
  String get humHelp =>
      'Fjerner brummen fra strømnettet og overtonene. Automatisk lytter etter brum på 50 Hz eller 60 Hz i pausene.';

  @override
  String get hissLabel => 'Båndsus';

  @override
  String get hissHelp =>
      'Reduserer det jevne suset fra båndet, slik det høres i den stilleste delen. Høye verdier kan få stemmer til å låte tynne.';

  @override
  String get whistleLabel => 'Linjepiping';

  @override
  String get whistleHelp =>
      'Fjerner den høye pipetonen som bildelinjene i et videokamera eller en TV lekker inn i lyden.';

  @override
  String get whistleDetail => 'Fjern pipetonen';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Fjern pipetonen på $frequency Hz';
  }

  @override
  String get pausesLabel => 'Pauser';

  @override
  String get pausesHelp => 'Senker støyen som er igjen mellom ord og lyder.';

  @override
  String get pausesDetail => 'Demp pausene';

  @override
  String get loudnessLabel => 'Lydnivå';

  @override
  String get loudnessHelp =>
      'Normaliser gir videoen et standard lydnivå med én fast forsterkning og bevarer forskjellen mellom stille og kraftige partier. Jevn ut hever også stille partier og senker kraftige.';

  @override
  String get soundMeasuring => 'Måler støy og brum i lyden.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Støygulv $floor dB, ingen brum funnet.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Støygulv $floor dB, brum på $frequency Hz funnet.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Lyden kunne ikke måles, så fjerningen av båndsus går ut fra et støygulv på $floor dB.';
  }

  @override
  String get presets => 'Presets';

  @override
  String get enhancement => 'Forbedring';

  @override
  String get choosePreset => 'Velg en preset';

  @override
  String get presetSuggested => 'Foreslått';

  @override
  String presetSuggestedFor(String reason) {
    return 'Foreslått for denne videoen. $reason';
  }

  @override
  String get adjustedByHand => 'Justert manuelt';

  @override
  String get withFilter => 'Med et filter';

  @override
  String get backToPreset => 'Tilbake til preset';

  @override
  String get savePreset => 'Lagre preset';

  @override
  String get deletePreset => 'Slett preset';

  @override
  String deletePresetQuestion(String name) {
    return 'Vil du slette presetten «$name»?';
  }

  @override
  String get cancel => 'Avbryt';

  @override
  String get delete => 'Slett';

  @override
  String get save => 'Lagre';

  @override
  String get overwrite => 'Overskriv';

  @override
  String get presetName => 'Navn';

  @override
  String get presetBuiltInError => 'Innebygde presets kan ikke overskrives.';

  @override
  String presetOverwrites(String name) {
    return 'Overskriver presetten din «$name».';
  }

  @override
  String get mediumFilm => '8 mm-film';

  @override
  String get mediumFilm16 => '16 mm-film';

  @override
  String get mediumVideo8 => 'Video8 og Hi8';

  @override
  String get mediumDigitalCamera => 'Tidlig digitalkamera';

  @override
  String get mediumRecent => 'Mobil eller nytt kamera';

  @override
  String get strengthGentle => 'Skånsom';

  @override
  String get strengthBalanced => 'Balansert';

  @override
  String get strengthStrong => 'Kraftig';

  @override
  String get denoiseFast => 'Rask';

  @override
  String get denoiseBalanced => 'Balansert';

  @override
  String get denoiseBest => 'Best';

  @override
  String get denoiseMotion => 'Bevegelseskompensert';

  @override
  String get deinterlaceAutomatic => 'Automatisk';

  @override
  String get deinterlaceAlways => 'Alltid';

  @override
  String get deinterlaceNever => 'Aldri';

  @override
  String get edgesZoom => 'Zoom inn';

  @override
  String get edgesFill => 'Fyll ut';

  @override
  String get edgesBlack => 'La være svart';

  @override
  String get humOff => 'Av';

  @override
  String get humAutomatic => 'Automatisk';

  @override
  String get loudnessOff => 'Av';

  @override
  String get loudnessMatch => 'Normaliser';

  @override
  String get loudnessEvenOut => 'Jevn ut';

  @override
  String get heightOriginal => 'Original';

  @override
  String codecHardware(String codec) {
    return '$codec (maskinvare)';
  }

  @override
  String get speedFast => 'Rask';

  @override
  String get speedBalanced => 'Balansert';

  @override
  String get speedSmallest => 'Minste fil';

  @override
  String get lookGroupWarm => 'Varm';

  @override
  String get lookGroupCool => 'Kald';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Film';

  @override
  String get lookGroupBlackAndWhite => 'Svart-hvitt';

  @override
  String get lookGroupCinematic => 'Filmatisk';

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
  String get lookMoonlight => 'Måneskinn';

  @override
  String get lookArctic => 'Arktisk';

  @override
  String get lookFaded => 'Falmet';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => '70-tallet';

  @override
  String get lookInstant => 'Instantbilde';

  @override
  String get lookSlideFilm => 'Lysbildefilm';

  @override
  String get lookNegativeFilm => 'Negativfilm';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'Nøytral';

  @override
  String get lookHighContrast => 'Høy kontrast';

  @override
  String get lookSilvery => 'Sølvaktig';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Kraftfull';

  @override
  String get lookCustom => 'Egen LUT-fil';

  @override
  String get progressAnalyzing => 'Analyserer kamerabevegelser';

  @override
  String get progressMeasuringColors => 'Måler fargene';

  @override
  String get progressPreparing => 'Forbereder bildene';

  @override
  String get progressEnhancing => 'Forbedrer';

  @override
  String get progressPreview => 'Gjengir forhåndsvisningen';

  @override
  String get progressUpscaling => 'Oppskalerer';

  @override
  String get measuringMovie => 'Analyserer videoen';

  @override
  String get renderingFirstPreview => 'Gjengir den første forhåndsvisningen';

  @override
  String get loadingClip => 'Laster inn klippet';

  @override
  String get renderingPreviewClip => 'Gjengir forhåndsklippet';

  @override
  String get play => 'Spill av';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Fortsett';

  @override
  String get close => 'Lukk';

  @override
  String get original => 'Original';

  @override
  String get enhanced => 'Forbedret';

  @override
  String playPreview(int seconds) {
    return 'Spill av $seconds sekunders forhåndsvisning';
  }

  @override
  String get backToStillFrame => 'Tilbake til stillbilde';

  @override
  String get exportingWholeMovie => 'Eksporterer hele videoen';

  @override
  String exportingRange(String start, String end) {
    return 'Eksporterer $start til $end';
  }

  @override
  String get startHere => 'Start her';

  @override
  String get endHere => 'Slutt her';

  @override
  String get exportWholeMovie => 'Eksporter hele videoen';

  @override
  String get exportQueue => 'Eksportkø';

  @override
  String get exportQueueHelp =>
      'Eksportene kjøres én om gangen ovenfra. Dra dem for å endre rekkefølgen.';

  @override
  String get clearFinished => 'Fjern ferdige';

  @override
  String queueFromInto(String source, String folder) {
    return 'Fra $source til $folder';
  }

  @override
  String get cancelAndRemove => 'Avbryt og fjern';

  @override
  String get remove => 'Fjern';

  @override
  String timeLeft(String time) {
    return '$time igjen';
  }

  @override
  String get queueStarting => 'Starter';

  @override
  String queueWaiting(int place, String duration) {
    return 'Venter, nummer $place i køen, $duration video';
  }

  @override
  String get statusPaused => 'Satt på pause';

  @override
  String get statusDone => 'Ferdig';

  @override
  String get statusFailed => 'Mislyktes';

  @override
  String exportingFile(String file) {
    return 'Eksporterer $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Eksporterer $file i bakgrunnen';
  }

  @override
  String pausedFile(String file) {
    return '$file er satt på pause';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file er satt på pause i bakgrunnen';
  }

  @override
  String get openAnotherMeanwhile => 'Du kan åpne en annen video i mellomtiden';

  @override
  String framesPerSecond(String rate) {
    return '$rate bilder per sekund';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count til i køen',
      one: '1 til i køen',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Lagret $path';
  }

  @override
  String get revealInFinder => 'Vis i Finder';

  @override
  String get revealInExplorer => 'Vis i Filutforsker';

  @override
  String get revealInFolder => 'Vis i mappe';

  @override
  String updateAvailable(String version) {
    return 'Versjon $version av Open Video Enhancer er tilgjengelig.';
  }

  @override
  String get download => 'Last ned';

  @override
  String get fileTypeMovies => 'Videoer';

  @override
  String get fileTypeLuts => '3D LUTs';

  @override
  String errorExportFailed(String file) {
    return 'Eksporten av $file mislyktes.';
  }

  @override
  String errorOpen(String file) {
    return 'Kunne ikke åpne $file.';
  }

  @override
  String errorLut(String file) {
    return 'Kunne ikke bruke $file som filter.';
  }

  @override
  String get errorMeasure => 'Kunne ikke måle den valgte delen.';

  @override
  String get errorPreviewClip => 'Kunne ikke gjengi forhåndsklippet.';

  @override
  String get errorPreview => 'Kunne ikke gjengi forhåndsvisningen.';

  @override
  String get errorOverwriteOriginal =>
      'Velg et annet navn. Originalvideoen blir aldri overskrevet.';

  @override
  String errorQueueCollision(String file) {
    return 'En annen eksport i køen skriver allerede til $file. Velg et annet navn.';
  }

  @override
  String get reasonDv => 'Filen inneholder DV-video.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Uten lyd med $rate bilder per sekund, som en filmskanning.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Går med $rate bilder per sekund, som lydfilm.';
  }

  @override
  String get reasonHeadSwitching =>
      'De nederste linjene rives opp som ved hodeskiftet på et videobånd.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Et lite bilde med $rate bilder per sekund, som fra et tidlig digitalkamera.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Et lite bilde lagret som $codec, som fra et tidlig digitalkamera.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Fargene er like støyete som på et analogt videobånd.';

  @override
  String get reasonDvd => 'Filen inneholder MPEG-2-video, som en DVD.';

  @override
  String reasonSharp(int height) {
    return 'Et skarpt bilde med $height linjer uten spor av bånd.';
  }

  @override
  String get reasonStandardDefinition =>
      'Et bilde i standardoppløsning, som oftest kommer fra VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Et bilde i standardoppløsning uten spor av bånd, som DV.';

  @override
  String get durationUnderMinute => 'under ett minutt';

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
      one: '1 minutt',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours og $minutes';
  }
}
