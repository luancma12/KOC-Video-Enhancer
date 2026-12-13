// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get openMovie => 'Video openen';

  @override
  String get undoTooltip => 'Ongedaan maken';

  @override
  String get redoTooltip => 'Opnieuw';

  @override
  String get openAnotherMovie => 'Andere video openen';

  @override
  String get openAnotherMovieTooltip =>
      'De export loopt door terwijl je een andere video opent en instelt';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate beelden per seconde';
  }

  @override
  String get addToExportQueue => 'Toevoegen aan wachtrij';

  @override
  String get exportEnhancedMovie => 'Verbeterde video exporteren';

  @override
  String get aboutTooltip => 'Over Open Video Enhancer';

  @override
  String get language => 'Taal';

  @override
  String get languageSystemDefault => 'Systeemstandaard';

  @override
  String exportFileName(String name) {
    return '$name verbeterd';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Vrij en open source onder de MIT-licentie. De meegeleverde tools hebben hun eigen licenties, te vinden onder ‘$viewLicenses’.';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Gemaakt door $author';
  }

  @override
  String get aboutWebsite => 'Website';

  @override
  String get aboutSourceCode => 'Broncode';

  @override
  String get welcomeTitle => 'Sleep een video hierheen';

  @override
  String get welcomeDescription =>
      'Elke video, van gedigitaliseerde film of VHS tot een telefoonopname, wordt opgeschoond zonder de uitstraling van het medium te verliezen.';

  @override
  String get toolsTitle => 'ffmpeg is nodig';

  @override
  String get toolsBundledFailed =>
      'De ffmpeg die bij Open Video Enhancer zit, kon niet starten op deze computer. Je kunt in plaats daarvan je eigen versie installeren.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer doet zijn werk met ffmpeg, een gratis en open source videotool. Installeer een build met libvidstab, bijvoorbeeld van ffmpeg.org, en kies de map waarin die staat.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer doet zijn werk met ffmpeg, een gratis en open source videotool. Installeer de volledige versie met Homebrew door dit in Terminal uit te voeren:';

  @override
  String get toolsPlainFormula =>
      'De gewone ffmpeg-formule werkt ook, met een eenvoudigere stabilisatie.';

  @override
  String get toolsCheckAgain => 'Opnieuw controleren';

  @override
  String get toolsChooseFolder => 'Kies de map met ffmpeg';

  @override
  String get navEnhance => 'Verbeteren';

  @override
  String get navQueue => 'Wachtrij';

  @override
  String get sectionCleanup => 'Opschonen';

  @override
  String get sectionStabilize => 'Stabiliseren';

  @override
  String get sectionCharacter => 'Karakter';

  @override
  String get sectionDetail => 'Detail';

  @override
  String get sectionColor => 'Kleur';

  @override
  String get sectionFrame => 'Beeldrand';

  @override
  String get sectionSound => 'Geluid';

  @override
  String get sectionExportFormat => 'Exportformaat';

  @override
  String get sectionFilter => 'Filter';

  @override
  String get noiseLabel => 'Ruis';

  @override
  String get noiseHelp => 'Verwijdert ruis die van beeld tot beeld verandert.';

  @override
  String get noiseMethodLabel => 'Ruismethode';

  @override
  String get noiseMethodHelp =>
      'Snel trekt elk beeld bij naar het vorige. Gebalanceerd middelt alleen pixels die stilstaan. Beste voegt een tragere stap toe die vergelijkbare plekken binnen elk beeld zoekt. Bewegingscompensatie volgt de beweging van beeld tot beeld en verwijdert zo veel meer korrel zonder te vegen.';

  @override
  String get motionUnavailableNote =>
      'Ruisverwijdering met bewegingscompensatie heeft de meegeleverde VapourSynth nodig, die op macOS macOS 15 of nieuwer vereist. In plaats daarvan wordt Beste gebruikt.';

  @override
  String get colorNoiseLabel => 'Kleurruis';

  @override
  String get colorNoiseHelp =>
      'Egaliseert gekleurde spikkels en vegen zonder helderheidsdetails aan te tasten.';

  @override
  String get compressionBlocksLabel => 'Compressieblokken';

  @override
  String get compressionBlocksHelp =>
      'Verzacht de blokranden die een overzetting met lage bitrate achterlaat.';

  @override
  String get dustLabel => 'Stof en krassen';

  @override
  String get dustHelp =>
      'Herstelt vlekjes die maar in één beeld voorkomen. Kan ook kleine details verwijderen die snel bewegen.';

  @override
  String get flickerLabel => 'Flikkering';

  @override
  String get flickerHelp =>
      'Egaliseert helderheid die van beeld tot beeld op en neer gaat.';

  @override
  String get flickerDetail => 'Helderheid egaliseren';

  @override
  String get steadinessLabel => 'Stabiliteit';

  @override
  String get steadinessHelp =>
      'Vlakt een trillende camera uit, wat ook de ruisverwijdering helpt.';

  @override
  String get movingEdgesLabel => 'Bewegende randen';

  @override
  String get movingEdgesHelp =>
      'Inzoomen verbergt de randen waar het gestabiliseerde beeld van wegbeweegt. Opvullen herhaalt daar het beeld en Zwart laten toont ze.';

  @override
  String get deshakeNote =>
      'Er wordt een eenvoudigere stabilisatie gebruikt. Gebruik een ffmpeg met libvidstab, zoals ffmpeg-full van Homebrew, voor de stabielere methode in twee stappen.';

  @override
  String get keepTextureLabel => 'Textuur behouden';

  @override
  String get keepTextureHelp =>
      'Mengt een deel van de oorspronkelijke korrel en ruis terug, zodat het beeld niet wasachtig wordt.';

  @override
  String get addGrainLabel => 'Korrel toevoegen';

  @override
  String get addGrainHelp =>
      'Legt fijne, filmachtige korrel over het afgewerkte beeld.';

  @override
  String get cadenceLabel => 'Originele cadans';

  @override
  String get cadenceHelp =>
      'Verwijdert herhaalde beelden zodat de beweging loopt op de beeldfrequentie waarmee de video is opgenomen.';

  @override
  String get cadenceNone => 'Geen herhaalde beelden gevonden';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Eén op de $cycle beelden is een herhaling',
      one: 'Eén op $cycle beeld is een herhaling',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Opgenomen met';

  @override
  String get recordedAtHelp =>
      'De beeldsnelheid waarmee de film is gedraaid, vaak 16 of 18 bij 8 mm. Een film die met een hogere beeldsnelheid is gescand speelt te snel af; dit brengt beeld en geluid terug naar de snelheid waarmee ze zijn opgenomen.';

  @override
  String recordedAtRate(int rate) {
    return '$rate beelden per seconde';
  }

  @override
  String get heightLabel => 'Hoogte';

  @override
  String get heightHelp =>
      'De hoogte van de geëxporteerde video. De breedte volgt uit de verhouding van het beeld.';

  @override
  String get learnedUpscalingLabel => 'AI-upscaling';

  @override
  String get learnedUpscalingHelp =>
      'Een neuraal netwerk tekent fijne details zoals ogen, haar en randen opnieuw terwijl het beeld wordt vergroot, en wordt in deze mate gemengd met de gewone vergroting. Het is traag: ongeveer vier keer zo lang als de video duurt, of langer. Het beste rond 50.';

  @override
  String get upscalingNoGpuNote =>
      'AI-upscaling kon niet draaien op de grafische processor van deze computer, dus wordt de gewone vergroting gebruikt.';

  @override
  String get upscalingMissingNote =>
      'AI-upscaling heeft de meegeleverde Real-ESRGAN nodig, dus wordt de gewone vergroting gebruikt.';

  @override
  String get upscalingNoEnlargementNote =>
      'De gekozen hoogte vergroot het beeld niet, dus AI-upscaling doet niets. Kies een grotere hoogte.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Duurt ongeveer $duration voor de hele video, $frames beelden met ongeveer $rate beelden per seconde.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Duurt ongeveer $duration voor het geselecteerde deel, $frames beelden met ongeveer $rate beelden per seconde.';
  }

  @override
  String get clarityLabel => 'Duidelijkheid';

  @override
  String get clarityHelp =>
      'Verhoogt het contrast tussen aangrenzende gebieden.';

  @override
  String get sharpenLabel => 'Verscherpen';

  @override
  String get sharpenHelp => 'Verscherpt fijne randen na het schalen.';

  @override
  String get restoreColorsLabel => 'Kleuren herstellen';

  @override
  String get restoreColorsHelp =>
      'Meet elk shot, verwijdert de kleurzweem en herstelt het toonbereik, voor verbleekte of verkleurde film.';

  @override
  String get whiteBalanceLabel => 'Witbalans';

  @override
  String get whiteBalanceHelp =>
      'Trekt een kleurzweem per scène naar neutraal.';

  @override
  String get levelsLabel => 'Niveaus';

  @override
  String get levelsHelp => 'Rekt verbleekt zwart en wit weer uit.';

  @override
  String get warmthLabel => 'Warmte';

  @override
  String get brightnessLabel => 'Helderheid';

  @override
  String get contrastLabel => 'Contrast';

  @override
  String get saturationLabel => 'Verzadiging';

  @override
  String get midtonesLabel => 'Middentonen';

  @override
  String get midtonesHelp =>
      'Verhoogt of verlaagt het midden van het helderheidsbereik.';

  @override
  String get blackBordersLabel => 'Zwarte randen';

  @override
  String get blackBordersHelp =>
      'Snijdt bij tot het gebied waarin het beeld staat.';

  @override
  String get blackBordersNone => 'Geen randen gevonden';

  @override
  String blackBordersFound(int width, int height) {
    return 'Beeld is $width x $height';
  }

  @override
  String get rotateLabel => 'Draaien';

  @override
  String get rotateHelp =>
      'Draait een beeld dat verkeerd om is gefilmd of gescand. Zwarte randen en bijsnijden volgen het gedraaide beeld.';

  @override
  String get rotateNone => 'Geen';

  @override
  String get rotateClockwise => '90° met de klok mee';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° tegen de klok in';

  @override
  String get mirrorLabel => 'Spiegelen';

  @override
  String get mirrorHelp =>
      'Spiegelt het beeld van links naar rechts, voor een film die van de verkeerde kant is gescand.';

  @override
  String get mirrorDetail => 'Links en rechts omwisselen';

  @override
  String get aspectLabel => 'Vorm';

  @override
  String get aspectHelp =>
      'De vorm waarin het hele beeld wordt getoond. Wijzig deze als mensen te smal of te breed lijken, zoals bij breedbeeld-DV en -dvd die als 4:3 zijn gemarkeerd.';

  @override
  String get asStored => 'Zoals opgeslagen';

  @override
  String get trimTopLabel => 'Boven bijsnijden';

  @override
  String get trimBottomLabel => 'Onder bijsnijden';

  @override
  String get trimBottomHelp =>
      'Verbergt de flikkerende lijn onder aan een band of de rand van het volgende filmbeeld.';

  @override
  String get trimLeftLabel => 'Links bijsnijden';

  @override
  String get trimRightLabel => 'Rechts bijsnijden';

  @override
  String get deinterlaceLabel => 'Deinterlacen';

  @override
  String get deinterlaceHelp =>
      'Zet de twee velden van interlaced video om in hele beelden, wat de vloeiende beweging van video behoudt.';

  @override
  String get deinterlaceAutomaticOn => 'Automatisch (aan)';

  @override
  String get deinterlaceAutomaticOff => 'Automatisch (uit)';

  @override
  String get formatLabel => 'Formaat';

  @override
  String get qualityLabel => 'Kwaliteit';

  @override
  String get qualityHelp =>
      'Hogere kwaliteit behoudt meer korrel en maakt grotere bestanden.';

  @override
  String get encodingLabel => 'Codering';

  @override
  String get filterLabel => 'Filter';

  @override
  String get filterHelp =>
      'Geeft het afgewerkte beeld een look. Het filter wordt na alle andere instellingen toegepast en is te zien in de voorvertoning.';

  @override
  String get filterStrengthLabel => 'Sterkte';

  @override
  String get filterStrengthHelp => 'Hoe sterk het filter wordt toegepast.';

  @override
  String get lutNoFile => 'Geen bestand gekozen.';

  @override
  String get lutChooseFile => 'Bestand kiezen';

  @override
  String get lutChangeFile => 'Ander bestand';

  @override
  String get soundNone =>
      'Deze video heeft geen geluid, dus er valt niets op te schonen.';

  @override
  String get channelsLabel => 'Kanalen';

  @override
  String get channelsHelp =>
      'Gebruikt één kanaal aan beide kanten als het andere stil is, bromt of kraakt, of mengt beide tot één.';

  @override
  String get channelsAsRecorded => 'Zoals opgenomen';

  @override
  String get channelsLeft => 'Alleen links';

  @override
  String get channelsRight => 'Alleen rechts';

  @override
  String get channelsMix => 'Beide mengen';

  @override
  String get rumbleLabel => 'Gerommel';

  @override
  String get rumbleHelp =>
      'Verwijdert laag gerommel van wind, handgeluiden en motoren.';

  @override
  String get rumbleDetail => 'Gerommel verwijderen';

  @override
  String get humLabel => 'Netbrom';

  @override
  String get humHelp =>
      'Verwijdert de brom van het stroomnet en de boventonen ervan. Automatisch luistert in de stiltes naar brom van 50 Hz of 60 Hz.';

  @override
  String get hissLabel => 'Bandruis';

  @override
  String get hissHelp =>
      'Vermindert de constante ruis van de band, zoals die in het stilste stuk te horen is. Hoge waarden kunnen stemmen dun laten klinken.';

  @override
  String get whistleLabel => 'Lijnfluit';

  @override
  String get whistleHelp =>
      'Verwijdert de hoge fluittoon die de beeldlijnen van een videocamera of televisie in het geluid laten lekken.';

  @override
  String get whistleDetail => 'Fluittoon verwijderen';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Fluittoon van $frequency Hz verwijderen';
  }

  @override
  String get pausesLabel => 'Stiltes';

  @override
  String get pausesHelp =>
      'Verlaagt de ruis die tussen woorden en geluiden overblijft.';

  @override
  String get pausesDetail => 'Stiltes dempen';

  @override
  String get loudnessLabel => 'Luidheid';

  @override
  String get loudnessHelp =>
      'Normaliseren brengt de video met één vaste versterking op een gangbaar volume en behoudt het verschil tussen zachte en harde delen. Egaliseren maakt daarnaast zachte delen harder en harde delen zachter.';

  @override
  String get soundMeasuring => 'Ruis en brom van het geluid worden gemeten.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Ruisvloer $floor dB, geen brom gevonden.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Ruisvloer $floor dB, brom van $frequency Hz gevonden.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Het geluid kon niet worden gemeten, dus gaat de bandruisonderdrukking uit van een ruisvloer van $floor dB.';
  }

  @override
  String get presets => 'Presets';

  @override
  String get enhancement => 'Verbetering';

  @override
  String get choosePreset => 'Kies een preset';

  @override
  String get presetSuggested => 'Aanbevolen';

  @override
  String presetSuggestedFor(String reason) {
    return 'Aanbevolen voor deze video. $reason';
  }

  @override
  String get adjustedByHand => 'Handmatig aangepast';

  @override
  String get withFilter => 'Met een filter';

  @override
  String get backToPreset => 'Terug naar preset';

  @override
  String get savePreset => 'Preset opslaan';

  @override
  String get deletePreset => 'Preset verwijderen';

  @override
  String deletePresetQuestion(String name) {
    return 'Preset ‘$name’ verwijderen?';
  }

  @override
  String get cancel => 'Annuleren';

  @override
  String get delete => 'Verwijderen';

  @override
  String get save => 'Opslaan';

  @override
  String get overwrite => 'Overschrijven';

  @override
  String get presetName => 'Naam';

  @override
  String get presetBuiltInError =>
      'Ingebouwde presets kunnen niet worden overschreven.';

  @override
  String presetOverwrites(String name) {
    return 'Overschrijft je preset ‘$name’.';
  }

  @override
  String get mediumFilm => '8mm-film';

  @override
  String get mediumFilm16 => '16mm-film';

  @override
  String get mediumVideo8 => 'Video8 en Hi8';

  @override
  String get mediumDigitalCamera => 'Vroege digitale camera';

  @override
  String get mediumRecent => 'Telefoon of recente camera';

  @override
  String get strengthGentle => 'Zacht';

  @override
  String get strengthBalanced => 'Gebalanceerd';

  @override
  String get strengthStrong => 'Sterk';

  @override
  String get denoiseFast => 'Snel';

  @override
  String get denoiseBalanced => 'Gebalanceerd';

  @override
  String get denoiseBest => 'Beste';

  @override
  String get denoiseMotion => 'Bewegingscompensatie';

  @override
  String get deinterlaceAutomatic => 'Automatisch';

  @override
  String get deinterlaceAlways => 'Altijd';

  @override
  String get deinterlaceNever => 'Nooit';

  @override
  String get edgesZoom => 'Inzoomen';

  @override
  String get edgesFill => 'Opvullen';

  @override
  String get edgesBlack => 'Zwart laten';

  @override
  String get humOff => 'Uit';

  @override
  String get humAutomatic => 'Automatisch';

  @override
  String get loudnessOff => 'Uit';

  @override
  String get loudnessMatch => 'Normaliseren';

  @override
  String get loudnessEvenOut => 'Egaliseren';

  @override
  String get heightOriginal => 'Origineel';

  @override
  String codecHardware(String codec) {
    return '$codec (hardware)';
  }

  @override
  String get speedFast => 'Snel';

  @override
  String get speedBalanced => 'Gebalanceerd';

  @override
  String get speedSmallest => 'Kleinste bestand';

  @override
  String get lookGroupWarm => 'Warm';

  @override
  String get lookGroupCool => 'Koel';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Film';

  @override
  String get lookGroupBlackAndWhite => 'Zwart-wit';

  @override
  String get lookGroupCinematic => 'Filmisch';

  @override
  String get lookGroupVivid => 'Levendig';

  @override
  String get lookGroupCustom => 'Eigen';

  @override
  String get lookNone => 'Geen';

  @override
  String get lookGoldenHour => 'Golden hour';

  @override
  String get lookSepia => 'Sepia';

  @override
  String get lookSunset => 'Zonsondergang';

  @override
  String get lookNordic => 'Noords';

  @override
  String get lookMoonlight => 'Maanlicht';

  @override
  String get lookArctic => 'Arctisch';

  @override
  String get lookFaded => 'Vervaagd';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Jaren zeventig';

  @override
  String get lookInstant => 'Instantfoto';

  @override
  String get lookSlideFilm => 'Diafilm';

  @override
  String get lookNegativeFilm => 'Negatieffilm';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'Neutraal';

  @override
  String get lookHighContrast => 'Hoog contrast';

  @override
  String get lookSilvery => 'Zilverachtig';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Krachtig';

  @override
  String get lookCustom => 'Eigen LUT-bestand';

  @override
  String get progressAnalyzing => 'Camerabeweging analyseren';

  @override
  String get progressMeasuringColors => 'Kleuren meten';

  @override
  String get progressPreparing => 'Beelden voorbereiden';

  @override
  String get progressEnhancing => 'Verbeteren';

  @override
  String get progressPreview => 'Voorvertoning renderen';

  @override
  String get progressUpscaling => 'Upscalen';

  @override
  String get measuringMovie => 'Video analyseren';

  @override
  String get renderingFirstPreview => 'Eerste voorvertoning renderen';

  @override
  String get loadingClip => 'Clip laden';

  @override
  String get renderingPreviewClip => 'Voorvertoningsclip renderen';

  @override
  String get play => 'Afspelen';

  @override
  String get pause => 'Pauzeren';

  @override
  String get resume => 'Hervatten';

  @override
  String get close => 'Sluiten';

  @override
  String get original => 'Origineel';

  @override
  String get enhanced => 'Verbeterd';

  @override
  String playPreview(int seconds) {
    return 'Voorvertoning van $seconds seconden afspelen';
  }

  @override
  String get backToStillFrame => 'Terug naar stilstaand beeld';

  @override
  String get exportingWholeMovie => 'De hele video wordt geëxporteerd';

  @override
  String exportingRange(String start, String end) {
    return '$start tot $end wordt geëxporteerd';
  }

  @override
  String get startHere => 'Hier beginnen';

  @override
  String get endHere => 'Hier eindigen';

  @override
  String get exportWholeMovie => 'Hele video exporteren';

  @override
  String get exportQueue => 'Exportwachtrij';

  @override
  String get exportQueueHelp =>
      'Exports worden één voor één van boven naar beneden uitgevoerd. Sleep ze om de volgorde te wijzigen.';

  @override
  String get clearFinished => 'Voltooide wissen';

  @override
  String queueFromInto(String source, String folder) {
    return 'Van $source naar $folder';
  }

  @override
  String get cancelAndRemove => 'Annuleren en verwijderen';

  @override
  String get remove => 'Verwijderen';

  @override
  String timeLeft(String time) {
    return 'Nog $time';
  }

  @override
  String get queueStarting => 'Starten';

  @override
  String queueWaiting(int place, String duration) {
    return 'Wacht, nummer $place in de rij, $duration video';
  }

  @override
  String get statusPaused => 'Gepauzeerd';

  @override
  String get statusDone => 'Klaar';

  @override
  String get statusFailed => 'Mislukt';

  @override
  String exportingFile(String file) {
    return '$file wordt geëxporteerd';
  }

  @override
  String exportingFileBackground(String file) {
    return '$file wordt op de achtergrond geëxporteerd';
  }

  @override
  String pausedFile(String file) {
    return '$file gepauzeerd';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file op de achtergrond gepauzeerd';
  }

  @override
  String get openAnotherMeanwhile => 'Je kunt intussen een andere video openen';

  @override
  String framesPerSecond(String rate) {
    return '$rate beelden per seconde';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count in de wachtrij',
      one: 'Nog 1 in de wachtrij',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path opgeslagen';
  }

  @override
  String get revealInFinder => 'Toon in Finder';

  @override
  String get revealInExplorer => 'Toon in Verkenner';

  @override
  String get revealInFolder => 'Toon in map';

  @override
  String updateAvailable(String version) {
    return 'Versie $version van Open Video Enhancer is beschikbaar.';
  }

  @override
  String get download => 'Downloaden';

  @override
  String get fileTypeMovies => 'Video\'s';

  @override
  String get fileTypeLuts => '3D LUTs';

  @override
  String errorExportFailed(String file) {
    return 'Het exporteren van $file is mislukt.';
  }

  @override
  String errorOpen(String file) {
    return 'Kan $file niet openen.';
  }

  @override
  String errorLut(String file) {
    return 'Kan $file niet als filter gebruiken.';
  }

  @override
  String get errorMeasure => 'Kan het geselecteerde deel niet meten.';

  @override
  String get errorPreviewClip => 'Kan de voorvertoningsclip niet renderen.';

  @override
  String get errorPreview => 'Kan de voorvertoning niet renderen.';

  @override
  String get errorOverwriteOriginal =>
      'Kies een andere naam. De originele video wordt nooit overschreven.';

  @override
  String errorQueueCollision(String file) {
    return 'Een andere export in de wachtrij schrijft al naar $file. Kies een andere naam.';
  }

  @override
  String get reasonDv => 'Het bestand bevat DV-video.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Zonder geluid op $rate beelden per seconde, zoals een filmscan.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Loopt op $rate beelden per seconde, zoals geluidsfilm.';
  }

  @override
  String get reasonHeadSwitching =>
      'De onderste lijnen scheuren zoals bij de kopwisseling van een videoband.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Een klein beeld op $rate beelden per seconde, zoals van een vroege digitale camera.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Een klein beeld opgeslagen als $codec, zoals van een vroege digitale camera.';
  }

  @override
  String get reasonTapeColorNoise =>
      'De kleuren ruisen net zo sterk als die van een analoge videoband.';

  @override
  String get reasonDvd => 'Het bestand bevat MPEG-2-video, zoals een DVD.';

  @override
  String reasonSharp(int height) {
    return 'Een scherp beeld van $height lijnen zonder sporen van een band.';
  }

  @override
  String get reasonStandardDefinition =>
      'Een beeld in standaarddefinitie, dat meestal van VHS komt.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Een beeld in standaarddefinitie zonder sporen van een band, zoals DV.';

  @override
  String get durationUnderMinute => 'minder dan een minuut';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur',
      one: '1 uur',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten',
      one: '1 minuut',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours en $minutes';
  }
}
