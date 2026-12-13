// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get openMovie => 'Öppna video';

  @override
  String get undoTooltip => 'Ångra';

  @override
  String get redoTooltip => 'Gör om';

  @override
  String get openAnotherMovie => 'Öppna en annan video';

  @override
  String get openAnotherMovieTooltip =>
      'Exporten fortsätter medan du öppnar och ställer in en annan video';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate bildrutor per sekund';
  }

  @override
  String get addToExportQueue => 'Lägg till i exportkön';

  @override
  String get exportEnhancedMovie => 'Exportera förbättrad video';

  @override
  String get aboutTooltip => 'Om Open Video Enhancer';

  @override
  String get language => 'Språk';

  @override
  String get languageSystemDefault => 'Systemstandard';

  @override
  String exportFileName(String name) {
    return '$name förbättrad';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Fri och öppen källkod under MIT-licensen. De medföljande verktygen har sina egna licenser, som listas under ”$viewLicenses”.';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Skapad av $author';
  }

  @override
  String get aboutWebsite => 'Webbplats';

  @override
  String get aboutSourceCode => 'Källkod';

  @override
  String get welcomeTitle => 'Släpp en video här';

  @override
  String get welcomeDescription =>
      'Alla videor, från överförd film eller VHS till mobilinspelningar, rensas upp utan att mediets karaktär går förlorad.';

  @override
  String get toolsTitle => 'ffmpeg behövs';

  @override
  String get toolsBundledFailed =>
      'Den ffmpeg som följer med Open Video Enhancer kunde inte starta på den här datorn. Du kan installera en egen version i stället.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer gör sitt arbete med ffmpeg, ett fritt videoverktyg med öppen källkod. Installera en version som innehåller libvidstab, till exempel från ffmpeg.org, och välj mappen den ligger i.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer gör sitt arbete med ffmpeg, ett fritt videoverktyg med öppen källkod. Installera den fullständiga versionen med Homebrew genom att köra detta i Terminal:';

  @override
  String get toolsPlainFormula =>
      'Den vanliga ffmpeg-formeln fungerar också, med en enklare stabilisering.';

  @override
  String get toolsCheckAgain => 'Kontrollera igen';

  @override
  String get toolsChooseFolder => 'Välj mappen med ffmpeg';

  @override
  String get navEnhance => 'Förbättra';

  @override
  String get navQueue => 'Kö';

  @override
  String get sectionCleanup => 'Rensning';

  @override
  String get sectionStabilize => 'Stabilisering';

  @override
  String get sectionCharacter => 'Karaktär';

  @override
  String get sectionDetail => 'Detaljer';

  @override
  String get sectionColor => 'Färg';

  @override
  String get sectionFrame => 'Bildkant';

  @override
  String get sectionSound => 'Ljud';

  @override
  String get sectionExportFormat => 'Exportformat';

  @override
  String get sectionFilter => 'Filter';

  @override
  String get noiseLabel => 'Brus';

  @override
  String get noiseHelp =>
      'Tar bort brus som ändras från bildruta till bildruta.';

  @override
  String get noiseMethodLabel => 'Brusmetod';

  @override
  String get noiseMethodHelp =>
      'Snabb jämnar ut varje bildruta mot den föregående. Balanserad tar bara medelvärdet av pixlar som står stilla. Bäst lägger till ett långsammare steg som hittar liknande partier inom varje bildruta. Rörelsekompenserad följer rörelsen från bildruta till bildruta och tar därför bort mycket mer korn utan att smeta.';

  @override
  String get motionUnavailableNote =>
      'Rörelsekompenserad brusreducering kräver den VapourSynth som följer med appen, och på macOS kräver den macOS 15 eller senare. Bäst används i stället.';

  @override
  String get colorNoiseLabel => 'Färgbrus';

  @override
  String get colorNoiseHelp =>
      'Jämnar ut färgade prickar och smetar utan att röra detaljerna i ljusstyrkan.';

  @override
  String get compressionBlocksLabel => 'Kompressionsblock';

  @override
  String get compressionBlocksHelp =>
      'Mjukar upp blockkanterna efter en överföring med låg bithastighet.';

  @override
  String get dustLabel => 'Damm och repor';

  @override
  String get dustHelp =>
      'Lagar prickar som bara syns i en enda bildruta. Kan också ta bort små detaljer som rör sig snabbt.';

  @override
  String get flickerLabel => 'Flimmer';

  @override
  String get flickerHelp =>
      'Jämnar ut ljusstyrka som pumpar från bildruta till bildruta.';

  @override
  String get flickerDetail => 'Jämna ut ljusstyrkan';

  @override
  String get steadinessLabel => 'Stabilitet';

  @override
  String get steadinessHelp =>
      'Jämnar ut en skakig kamera, vilket också hjälper brusreduceringen.';

  @override
  String get movingEdgesLabel => 'Rörliga kanter';

  @override
  String get movingEdgesHelp =>
      'Zooma in döljer kanterna som den stabiliserade bilden rör sig bort från. Fyll i upprepar bilden där och Lämna svart visar dem.';

  @override
  String get deshakeNote =>
      'En enklare stabilisering används. Använd en ffmpeg med libvidstab, till exempel ffmpeg-full från Homebrew, för den stadigare metoden med två pass.';

  @override
  String get keepTextureLabel => 'Behåll textur';

  @override
  String get keepTextureHelp =>
      'Blandar tillbaka en del av det ursprungliga kornet och bruset så att bilden inte blir vaxartad.';

  @override
  String get addGrainLabel => 'Lägg till korn';

  @override
  String get addGrainHelp =>
      'Lägger ett fint, filmliknande korn över den färdiga bilden.';

  @override
  String get cadenceLabel => 'Ursprunglig kadens';

  @override
  String get cadenceHelp =>
      'Tar bort upprepade bildrutor så att rörelsen går i den bildfrekvens som videon spelades in med.';

  @override
  String get cadenceNone => 'Inga upprepade bildrutor hittades';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'En av $cycle bildrutor är en upprepning',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Inspelad med';

  @override
  String get recordedAtHelp =>
      'Bildfrekvensen filmen spelades in med, ofta 16 eller 18 för 8 mm. En film som skannats med högre bildfrekvens spelas för fort; detta återställer bild och ljud till den hastighet de spelades in med.';

  @override
  String recordedAtRate(int rate) {
    return '$rate bildrutor per sekund';
  }

  @override
  String get heightLabel => 'Höjd';

  @override
  String get heightHelp =>
      'Höjden på den exporterade videon. Bredden följer av bildens proportioner.';

  @override
  String get learnedUpscalingLabel => 'AI-uppskalning';

  @override
  String get learnedUpscalingHelp =>
      'Ett neuralt nätverk ritar om fina detaljer som ögon, hår och kanter när bilden förstoras, blandat med den vanliga förstoringen i den här graden. Det är långsamt och tar ungefär fyra gånger så lång tid som videon eller längre. Bäst runt 50.';

  @override
  String get upscalingNoGpuNote =>
      'AI-uppskalning kunde inte köras på den här datorns grafikprocessor, så den vanliga förstoringen används.';

  @override
  String get upscalingMissingNote =>
      'AI-uppskalning kräver den Real-ESRGAN som följer med appen, så den vanliga förstoringen används.';

  @override
  String get upscalingNoEnlargementNote =>
      'Den valda höjden förstorar inte bilden, så AI-uppskalning gör ingenting. Välj en större höjd.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Tar ungefär $duration för hela videon, $frames bildrutor med ungefär $rate bildrutor per sekund.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Tar ungefär $duration för den valda delen, $frames bildrutor med ungefär $rate bildrutor per sekund.';
  }

  @override
  String get clarityLabel => 'Klarhet';

  @override
  String get clarityHelp => 'Ökar kontrasten mellan närliggande områden.';

  @override
  String get sharpenLabel => 'Skärpa';

  @override
  String get sharpenHelp => 'Skärper fina kanter efter skalningen.';

  @override
  String get restoreColorsLabel => 'Återställ färger';

  @override
  String get restoreColorsHelp =>
      'Mäter varje tagning, tar bort dess färgstick och återställer dess tonomfång, för blekt eller missfärgad film.';

  @override
  String get whiteBalanceLabel => 'Vitbalans';

  @override
  String get whiteBalanceHelp =>
      'Drar ett färgstick mot neutralt, scen för scen.';

  @override
  String get levelsLabel => 'Nivåer';

  @override
  String get levelsHelp => 'Sträcker ut blekta svarta och vita toner igen.';

  @override
  String get warmthLabel => 'Värme';

  @override
  String get brightnessLabel => 'Ljusstyrka';

  @override
  String get contrastLabel => 'Kontrast';

  @override
  String get saturationLabel => 'Mättnad';

  @override
  String get midtonesLabel => 'Mellantoner';

  @override
  String get midtonesHelp => 'Höjer eller sänker mitten av ljusomfånget.';

  @override
  String get blackBordersLabel => 'Svarta kanter';

  @override
  String get blackBordersHelp => 'Beskär till området som innehåller bilden.';

  @override
  String get blackBordersNone => 'Inga kanter hittades';

  @override
  String blackBordersFound(int width, int height) {
    return 'Bilden är $width x $height';
  }

  @override
  String get rotateLabel => 'Rotera';

  @override
  String get rotateHelp =>
      'Vrider en bild som filmats eller skannats åt fel håll. Svarta kanter och beskärning följer den vridna bilden.';

  @override
  String get rotateNone => 'Ingen';

  @override
  String get rotateClockwise => '90° medurs';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° moturs';

  @override
  String get mirrorLabel => 'Spegelvänd';

  @override
  String get mirrorHelp =>
      'Vänder bilden från vänster till höger, för en film som skannats från fel sida.';

  @override
  String get mirrorDetail => 'Byt vänster och höger';

  @override
  String get aspectLabel => 'Form';

  @override
  String get aspectHelp =>
      'Formen hela bilden visas i. Ändra den när folk ser för smala eller för breda ut, som på bredbilds-DV och -DVD som är märkta 4:3.';

  @override
  String get asStored => 'Som sparad';

  @override
  String get trimTopLabel => 'Beskär överkant';

  @override
  String get trimBottomLabel => 'Beskär nederkant';

  @override
  String get trimBottomHelp =>
      'Döljer den flimrande linjen längst ner på ett band eller kanten av nästa filmruta.';

  @override
  String get trimLeftLabel => 'Beskär vänster';

  @override
  String get trimRightLabel => 'Beskär höger';

  @override
  String get deinterlaceLabel => 'Avflätning';

  @override
  String get deinterlaceHelp =>
      'Gör om de två fälten i sammanflätad video till hela bildrutor, vilket behåller videons flytande rörelse.';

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
      'Högre kvalitet behåller mer korn och ger större filer.';

  @override
  String get encodingLabel => 'Kodning';

  @override
  String get filterLabel => 'Filter';

  @override
  String get filterHelp =>
      'Ger den färdiga bilden en stil. Filtret läggs på efter alla andra inställningar och syns i förhandsvisningen.';

  @override
  String get filterStrengthLabel => 'Styrka';

  @override
  String get filterStrengthHelp => 'Hur starkt filtret läggs på.';

  @override
  String get lutNoFile => 'Ingen fil vald.';

  @override
  String get lutChooseFile => 'Välj fil';

  @override
  String get lutChangeFile => 'Byt fil';

  @override
  String get soundNone =>
      'Den här videon har inget ljud, så det finns inget att rensa.';

  @override
  String get channelsLabel => 'Kanaler';

  @override
  String get channelsHelp =>
      'Använder en kanal på båda sidor när den andra är tyst, brummar eller sprakar, eller blandar båda till en.';

  @override
  String get channelsAsRecorded => 'Som inspelat';

  @override
  String get channelsLeft => 'Bara vänster';

  @override
  String get channelsRight => 'Bara höger';

  @override
  String get channelsMix => 'Blanda båda';

  @override
  String get rumbleLabel => 'Muller';

  @override
  String get rumbleHelp =>
      'Tar bort djupt muller från vind, hantering och motorer.';

  @override
  String get rumbleDetail => 'Ta bort muller';

  @override
  String get humLabel => 'Nätbrum';

  @override
  String get humHelp =>
      'Tar bort elnätets brum och dess övertoner. Automatiskt lyssnar efter brum på 50 Hz eller 60 Hz i pauserna.';

  @override
  String get hissLabel => 'Bandbrus';

  @override
  String get hissHelp =>
      'Minskar bandets jämna brus, så som det hörs i dess tystaste avsnitt. Höga värden kan få röster att låta tunna.';

  @override
  String get whistleLabel => 'Linjevissling';

  @override
  String get whistleHelp =>
      'Tar bort den höga vissling som bildlinjerna i en videokamera eller tv läcker in i ljudet.';

  @override
  String get whistleDetail => 'Ta bort visslingen';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Ta bort visslingen på $frequency Hz';
  }

  @override
  String get pausesLabel => 'Pauser';

  @override
  String get pausesHelp => 'Sänker bruset som finns kvar mellan ord och ljud.';

  @override
  String get pausesDetail => 'Tysta pauserna';

  @override
  String get loudnessLabel => 'Ljudnivå';

  @override
  String get loudnessHelp =>
      'Normalisera ger videon en standardvolym med en fast förstärkning och behåller skillnaden mellan tysta och starka partier. Jämna ut höjer även tysta partier och sänker starka.';

  @override
  String get soundMeasuring => 'Mäter ljudets brus och brum.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Brusgolv $floor dB, inget brum hittades.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Brusgolv $floor dB, brum på $frequency Hz hittades.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Ljudet kunde inte mätas, så bandbrusreduceringen utgår från ett brusgolv på $floor dB.';
  }

  @override
  String get presets => 'Presets';

  @override
  String get enhancement => 'Förbättring';

  @override
  String get choosePreset => 'Välj ett preset';

  @override
  String get presetSuggested => 'Föreslaget';

  @override
  String presetSuggestedFor(String reason) {
    return 'Föreslaget för den här videon. $reason';
  }

  @override
  String get adjustedByHand => 'Justerat för hand';

  @override
  String get withFilter => 'Med ett filter';

  @override
  String get backToPreset => 'Tillbaka till preset';

  @override
  String get savePreset => 'Spara preset';

  @override
  String get deletePreset => 'Ta bort preset';

  @override
  String deletePresetQuestion(String name) {
    return 'Ta bort presetet ”$name”?';
  }

  @override
  String get cancel => 'Avbryt';

  @override
  String get delete => 'Ta bort';

  @override
  String get save => 'Spara';

  @override
  String get overwrite => 'Skriv över';

  @override
  String get presetName => 'Namn';

  @override
  String get presetBuiltInError => 'Inbyggda presets kan inte skrivas över.';

  @override
  String presetOverwrites(String name) {
    return 'Skriver över ditt preset ”$name”.';
  }

  @override
  String get mediumFilm => '8 mm-film';

  @override
  String get mediumFilm16 => '16 mm-film';

  @override
  String get mediumVideo8 => 'Video8 och Hi8';

  @override
  String get mediumDigitalCamera => 'Tidig digitalkamera';

  @override
  String get mediumRecent => 'Mobil eller ny kamera';

  @override
  String get strengthGentle => 'Varsam';

  @override
  String get strengthBalanced => 'Balanserad';

  @override
  String get strengthStrong => 'Kraftig';

  @override
  String get denoiseFast => 'Snabb';

  @override
  String get denoiseBalanced => 'Balanserad';

  @override
  String get denoiseBest => 'Bäst';

  @override
  String get denoiseMotion => 'Rörelsekompenserad';

  @override
  String get deinterlaceAutomatic => 'Automatiskt';

  @override
  String get deinterlaceAlways => 'Alltid';

  @override
  String get deinterlaceNever => 'Aldrig';

  @override
  String get edgesZoom => 'Zooma in';

  @override
  String get edgesFill => 'Fyll i';

  @override
  String get edgesBlack => 'Lämna svart';

  @override
  String get humOff => 'Av';

  @override
  String get humAutomatic => 'Automatiskt';

  @override
  String get loudnessOff => 'Av';

  @override
  String get loudnessMatch => 'Normalisera';

  @override
  String get loudnessEvenOut => 'Jämna ut';

  @override
  String get heightOriginal => 'Original';

  @override
  String codecHardware(String codec) {
    return '$codec (hårdvara)';
  }

  @override
  String get speedFast => 'Snabb';

  @override
  String get speedBalanced => 'Balanserad';

  @override
  String get speedSmallest => 'Minsta fil';

  @override
  String get lookGroupWarm => 'Varm';

  @override
  String get lookGroupCool => 'Kall';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Film';

  @override
  String get lookGroupBlackAndWhite => 'Svartvitt';

  @override
  String get lookGroupCinematic => 'Filmisk';

  @override
  String get lookGroupVivid => 'Livfull';

  @override
  String get lookGroupCustom => 'Egna';

  @override
  String get lookNone => 'Inget';

  @override
  String get lookGoldenHour => 'Golden hour';

  @override
  String get lookSepia => 'Sepia';

  @override
  String get lookSunset => 'Solnedgång';

  @override
  String get lookNordic => 'Nordisk';

  @override
  String get lookMoonlight => 'Månsken';

  @override
  String get lookArctic => 'Arktisk';

  @override
  String get lookFaded => 'Blekt';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => '70-tal';

  @override
  String get lookInstant => 'Direktbild';

  @override
  String get lookSlideFilm => 'Diafilm';

  @override
  String get lookNegativeFilm => 'Negativfilm';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'Neutral';

  @override
  String get lookHighContrast => 'Hög kontrast';

  @override
  String get lookSilvery => 'Silvrig';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Mustig';

  @override
  String get lookCustom => 'Egen LUT-fil';

  @override
  String get progressAnalyzing => 'Analyserar kamerarörelser';

  @override
  String get progressMeasuringColors => 'Mäter färgerna';

  @override
  String get progressPreparing => 'Förbereder bildrutorna';

  @override
  String get progressEnhancing => 'Förbättrar';

  @override
  String get progressPreview => 'Renderar förhandsvisningen';

  @override
  String get progressUpscaling => 'Skalar upp';

  @override
  String get measuringMovie => 'Analyserar videon';

  @override
  String get renderingFirstPreview => 'Renderar den första förhandsvisningen';

  @override
  String get loadingClip => 'Läser in klippet';

  @override
  String get renderingPreviewClip => 'Renderar förhandsklippet';

  @override
  String get play => 'Spela upp';

  @override
  String get pause => 'Pausa';

  @override
  String get resume => 'Återuppta';

  @override
  String get close => 'Stäng';

  @override
  String get original => 'Original';

  @override
  String get enhanced => 'Förbättrad';

  @override
  String playPreview(int seconds) {
    return 'Spela upp $seconds sekunders förhandsvisning';
  }

  @override
  String get backToStillFrame => 'Tillbaka till stillbild';

  @override
  String get exportingWholeMovie => 'Exporterar hela videon';

  @override
  String exportingRange(String start, String end) {
    return 'Exporterar $start till $end';
  }

  @override
  String get startHere => 'Börja här';

  @override
  String get endHere => 'Sluta här';

  @override
  String get exportWholeMovie => 'Exportera hela videon';

  @override
  String get exportQueue => 'Exportkö';

  @override
  String get exportQueueHelp =>
      'Exporterna körs en i taget uppifrån. Dra dem för att ändra ordningen.';

  @override
  String get clearFinished => 'Rensa klara';

  @override
  String queueFromInto(String source, String folder) {
    return 'Från $source till $folder';
  }

  @override
  String get cancelAndRemove => 'Avbryt och ta bort';

  @override
  String get remove => 'Ta bort';

  @override
  String timeLeft(String time) {
    return '$time kvar';
  }

  @override
  String get queueStarting => 'Startar';

  @override
  String queueWaiting(int place, String duration) {
    return 'Väntar, nummer $place i kön, $duration video';
  }

  @override
  String get statusPaused => 'Pausad';

  @override
  String get statusDone => 'Klar';

  @override
  String get statusFailed => 'Misslyckades';

  @override
  String exportingFile(String file) {
    return 'Exporterar $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Exporterar $file i bakgrunden';
  }

  @override
  String pausedFile(String file) {
    return '$file pausad';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file pausad i bakgrunden';
  }

  @override
  String get openAnotherMeanwhile => 'Du kan öppna en annan video under tiden';

  @override
  String framesPerSecond(String rate) {
    return '$rate bildrutor per sekund';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count till i kön',
      one: '1 till i kön',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Sparade $path';
  }

  @override
  String get revealInFinder => 'Visa i Finder';

  @override
  String get revealInExplorer => 'Visa i Utforskaren';

  @override
  String get revealInFolder => 'Visa i mapp';

  @override
  String updateAvailable(String version) {
    return 'Version $version av Open Video Enhancer finns tillgänglig.';
  }

  @override
  String get download => 'Ladda ner';

  @override
  String get fileTypeMovies => 'Videor';

  @override
  String get fileTypeLuts => '3D LUTs';

  @override
  String errorExportFailed(String file) {
    return 'Exporten av $file misslyckades.';
  }

  @override
  String errorOpen(String file) {
    return 'Kunde inte öppna $file.';
  }

  @override
  String errorLut(String file) {
    return 'Kunde inte använda $file som filter.';
  }

  @override
  String get errorMeasure => 'Kunde inte mäta den valda delen.';

  @override
  String get errorPreviewClip => 'Kunde inte rendera förhandsklippet.';

  @override
  String get errorPreview => 'Kunde inte rendera förhandsvisningen.';

  @override
  String get errorOverwriteOriginal =>
      'Välj ett annat namn. Originalvideon skrivs aldrig över.';

  @override
  String errorQueueCollision(String file) {
    return 'En annan export i kön skriver redan till $file. Välj ett annat namn.';
  }

  @override
  String get reasonDv => 'Filen innehåller DV-video.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Utan ljud i $rate bildrutor per sekund, som en filmskanning.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Går i $rate bildrutor per sekund, som ljudfilm.';
  }

  @override
  String get reasonHeadSwitching =>
      'De nedersta raderna slits isär som vid huvudväxlingen på ett videoband.';

  @override
  String reasonSlowCamera(int rate) {
    return 'En liten bild i $rate bildrutor per sekund, som från en tidig digitalkamera.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'En liten bild lagrad som $codec, som från en tidig digitalkamera.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Färgerna är lika brusiga som på ett analogt videoband.';

  @override
  String get reasonDvd => 'Filen innehåller MPEG-2-video, som en DVD.';

  @override
  String reasonSharp(int height) {
    return 'En skarp bild med $height linjer utan spår av band.';
  }

  @override
  String get reasonStandardDefinition =>
      'En bild i standardupplösning, som oftast kommer från VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'En bild i standardupplösning utan spår av band, som DV.';

  @override
  String get durationUnderMinute => 'under en minut';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timmar',
      one: '1 timme',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuter',
      one: '1 minut',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours och $minutes';
  }
}
