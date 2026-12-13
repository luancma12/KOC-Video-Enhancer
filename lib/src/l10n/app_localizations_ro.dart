// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get openMovie => 'Deschide un videoclip';

  @override
  String get undoTooltip => 'Anulează';

  @override
  String get redoTooltip => 'Refă';

  @override
  String get openAnotherMovie => 'Deschide alt videoclip';

  @override
  String get openAnotherMovieTooltip =>
      'Exportul continuă cât timp deschideți și configurați alt videoclip';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate cadre/s';
  }

  @override
  String get addToExportQueue => 'Adaugă în coada de export';

  @override
  String get exportEnhancedMovie => 'Exportă videoclipul îmbunătățit';

  @override
  String get aboutTooltip => 'Despre Open Video Enhancer';

  @override
  String get language => 'Limbă';

  @override
  String get languageSystemDefault => 'Limba sistemului';

  @override
  String exportFileName(String name) {
    return '$name îmbunătățit';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Gratuit și cu sursă deschisă, sub licența MIT. Instrumentele incluse își păstrează propriile licențe, enumerate la „$viewLicenses”.';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Creat de $author';
  }

  @override
  String get aboutWebsite => 'Site web';

  @override
  String get aboutSourceCode => 'Cod sursă';

  @override
  String get welcomeTitle => 'Trageți un videoclip aici';

  @override
  String get welcomeDescription =>
      'Orice videoclip, de la o digitalizare de pe film sau VHS până la o înregistrare de pe telefon, este curățat fără a pierde aspectul suportului original.';

  @override
  String get toolsTitle => 'Este necesar ffmpeg';

  @override
  String get toolsBundledFailed =>
      'Versiunea ffmpeg inclusă în Open Video Enhancer nu a putut porni pe acest computer. Puteți instala în schimb propria copie.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer lucrează cu ffmpeg, un instrument video gratuit și cu sursă deschisă. Instalați o versiune care include libvidstab, de exemplu de pe ffmpeg.org, și alegeți folderul în care se află.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer lucrează cu ffmpeg, un instrument video gratuit și cu sursă deschisă. Instalați versiunea completă cu Homebrew, rulând această comandă în Terminal:';

  @override
  String get toolsPlainFormula =>
      'Funcționează și pachetul ffmpeg simplu, cu o stabilizare mai simplă.';

  @override
  String get toolsCheckAgain => 'Verifică din nou';

  @override
  String get toolsChooseFolder => 'Alege folderul cu ffmpeg';

  @override
  String get navEnhance => 'Îmbunătățire';

  @override
  String get navQueue => 'Coadă';

  @override
  String get sectionCleanup => 'Curățare';

  @override
  String get sectionStabilize => 'Stabilizare';

  @override
  String get sectionCharacter => 'Caracter';

  @override
  String get sectionDetail => 'Detalii';

  @override
  String get sectionColor => 'Culoare';

  @override
  String get sectionFrame => 'Cadru';

  @override
  String get sectionSound => 'Sunet';

  @override
  String get sectionExportFormat => 'Format export';

  @override
  String get sectionFilter => 'Filtru';

  @override
  String get noiseLabel => 'Zgomot';

  @override
  String get noiseHelp =>
      'Elimină zgomotul care se schimbă de la un cadru la altul.';

  @override
  String get noiseMethodLabel => 'Metodă de reducere';

  @override
  String get noiseMethodHelp =>
      'Rapidă netezește fiecare cadru spre cel dinainte. Echilibrată face media doar pixelilor care rămân nemișcați. Cea mai bună adaugă o trecere mai lentă, care caută zone asemănătoare în interiorul fiecărui cadru. Compensare mișcare urmărește mișcarea de la un cadru la altul, așa că elimină mult mai multă granulație fără a întinde imaginea.';

  @override
  String get motionUnavailableNote =>
      'Reducerea zgomotului cu compensarea mișcării are nevoie de VapourSynth inclus în aplicație, care pe macOS necesită macOS 15 sau mai nou. Se folosește în schimb Cea mai bună.';

  @override
  String get colorNoiseLabel => 'Zgomot de culoare';

  @override
  String get colorNoiseHelp =>
      'Netezește punctele colorate și petele întinse fără a atinge detaliile de luminozitate.';

  @override
  String get compressionBlocksLabel => 'Blocuri de compresie';

  @override
  String get compressionBlocksHelp =>
      'Înmoaie marginile blocurilor lăsate de o digitalizare cu bitrate scăzut.';

  @override
  String get dustLabel => 'Praf și zgârieturi';

  @override
  String get dustHelp =>
      'Repară punctele care apar pe un singur cadru. Poate elimina și detalii mici care se mișcă repede.';

  @override
  String get flickerLabel => 'Pâlpâire';

  @override
  String get flickerHelp =>
      'Uniformizează luminozitatea care pulsează de la un cadru la altul.';

  @override
  String get flickerDetail => 'Uniformizează luminozitatea';

  @override
  String get steadinessLabel => 'Stabilitate';

  @override
  String get steadinessHelp =>
      'Netezește mișcările unei camere tremurate, ceea ce ajută și la reducerea zgomotului.';

  @override
  String get movingEdgesLabel => 'Margini mobile';

  @override
  String get movingEdgesHelp =>
      'Mărire ascunde marginile de care se îndepărtează imaginea stabilizată. Umplere repetă imaginea acolo, iar Lasă negru le lasă vizibile.';

  @override
  String get deshakeNote =>
      'Se folosește o stabilizare mai simplă. Pentru metoda în două treceri, mai stabilă, folosiți un ffmpeg cu libvidstab, cum ar fi ffmpeg-full din Homebrew.';

  @override
  String get keepTextureLabel => 'Păstrează textura';

  @override
  String get keepTextureHelp =>
      'Amestecă înapoi o parte din granulația și zgomotul original, ca imaginea să nu arate ca de ceară.';

  @override
  String get addGrainLabel => 'Adaugă granulație';

  @override
  String get addGrainHelp =>
      'Așază o granulație fină, ca de film, peste imaginea finală.';

  @override
  String get cadenceLabel => 'Cadență originală';

  @override
  String get cadenceHelp =>
      'Elimină cadrele repetate, ca mișcarea să ruleze la rata de cadre cu care a fost înregistrat videoclipul.';

  @override
  String get cadenceNone => 'Nu s-au găsit cadre repetate';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Unul din $cycle de cadre este o repetare',
      few: 'Unul din $cycle cadre este o repetare',
      one: 'Unul din $cycle cadru este o repetare',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Filmat la';

  @override
  String get recordedAtHelp =>
      'Frecvența de cadre la care a fost filmat filmul, adesea 16 sau 18 la 8 mm. Un film scanat la o frecvență mai mare rulează prea repede; aceasta readuce imaginea și sunetul la viteza la care au fost înregistrate.';

  @override
  String recordedAtRate(int rate) {
    return '$rate cadre/s';
  }

  @override
  String get heightLabel => 'Înălțime';

  @override
  String get heightHelp =>
      'Înălțimea videoclipului exportat. Lățimea rezultă din proporțiile imaginii.';

  @override
  String get learnedUpscalingLabel => 'Upscaling AI';

  @override
  String get learnedUpscalingHelp =>
      'O rețea neuronală redesenează detaliile fine, ca ochii, părul și marginile, în timp ce imaginea este mărită, iar rezultatul se amestecă în această proporție cu mărirea obișnuită. Este lent, durează cam de patru ori cât rulează videoclipul sau mai mult. Optim în jur de 50.';

  @override
  String get upscalingNoGpuNote =>
      'Upscaling-ul AI nu a putut rula pe procesorul grafic al acestui computer, așa că se folosește mărirea obișnuită.';

  @override
  String get upscalingMissingNote =>
      'Upscaling-ul AI are nevoie de Real-ESRGAN inclus în aplicație, așa că se folosește mărirea obișnuită.';

  @override
  String get upscalingNoEnlargementNote =>
      'Înălțimea aleasă nu mărește imaginea, așa că upscaling-ul AI nu are efect. Alegeți o înălțime mai mare.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Durează aproximativ $duration pentru tot videoclipul. Cadre: $frames, la aproximativ $rate cadre/s.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Durează aproximativ $duration pentru partea selectată. Cadre: $frames, la aproximativ $rate cadre/s.';
  }

  @override
  String get clarityLabel => 'Claritate';

  @override
  String get clarityHelp => 'Crește contrastul dintre zonele vecine.';

  @override
  String get sharpenLabel => 'Accentuare';

  @override
  String get sharpenHelp => 'Accentuează marginile fine după scalare.';

  @override
  String get restoreColorsLabel => 'Restaurează culorile';

  @override
  String get restoreColorsHelp =>
      'Măsoară fiecare plan, îi elimină dominanta de culoare și îi restaurează gama de tonuri. Pentru film decolorat sau nuanțat.';

  @override
  String get whiteBalanceLabel => 'Balans de alb';

  @override
  String get whiteBalanceHelp =>
      'Aduce o dominantă de culoare spre neutru, scenă cu scenă.';

  @override
  String get levelsLabel => 'Niveluri';

  @override
  String get levelsHelp => 'Întinde la loc negrii și albii decolorați.';

  @override
  String get warmthLabel => 'Căldură';

  @override
  String get brightnessLabel => 'Luminozitate';

  @override
  String get contrastLabel => 'Contrast';

  @override
  String get saturationLabel => 'Saturație';

  @override
  String get midtonesLabel => 'Tonuri medii';

  @override
  String get midtonesHelp =>
      'Ridică sau coboară mijlocul gamei de luminozitate.';

  @override
  String get blackBordersLabel => 'Margini negre';

  @override
  String get blackBordersHelp => 'Decupează la zona care conține imaginea.';

  @override
  String get blackBordersNone => 'Nu s-au găsit margini';

  @override
  String blackBordersFound(int width, int height) {
    return 'Imaginea este $width x $height';
  }

  @override
  String get rotateLabel => 'Rotire';

  @override
  String get rotateHelp =>
      'Rotește o imagine filmată sau scanată invers. Marginile negre și tăierile urmează imaginea rotită.';

  @override
  String get rotateNone => 'Niciuna';

  @override
  String get rotateClockwise => '90° în sens orar';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° în sens antiorar';

  @override
  String get mirrorLabel => 'Oglindire';

  @override
  String get mirrorHelp =>
      'Întoarce imaginea de la stânga la dreapta, pentru un film scanat pe partea greșită.';

  @override
  String get mirrorDetail => 'Inversează stânga și dreapta';

  @override
  String get aspectLabel => 'Formă';

  @override
  String get aspectHelp =>
      'Forma în care este afișat întregul cadru. Schimbați-o când oamenii par prea subțiri sau prea lați, ca la DV și DVD panoramice marcate ca 4:3.';

  @override
  String get asStored => 'Așa cum este salvat';

  @override
  String get trimTopLabel => 'Taie sus';

  @override
  String get trimBottomLabel => 'Taie jos';

  @override
  String get trimBottomHelp =>
      'Ascunde linia care pâlpâie în partea de jos a unei casete sau marginea cadrului următor de pe film.';

  @override
  String get trimLeftLabel => 'Taie stânga';

  @override
  String get trimRightLabel => 'Taie dreapta';

  @override
  String get deinterlaceLabel => 'Deîntrețesere';

  @override
  String get deinterlaceHelp =>
      'Transformă cele două câmpuri ale videoclipului întrețesut în cadre întregi, ceea ce păstrează mișcarea fluidă a videoclipului.';

  @override
  String get deinterlaceAutomaticOn => 'Automat (pornit)';

  @override
  String get deinterlaceAutomaticOff => 'Automat (oprit)';

  @override
  String get formatLabel => 'Format';

  @override
  String get qualityLabel => 'Calitate';

  @override
  String get qualityHelp =>
      'O calitate mai mare păstrează mai multă granulație și creează fișiere mai mari.';

  @override
  String get encodingLabel => 'Codare';

  @override
  String get filterLabel => 'Filtru';

  @override
  String get filterHelp =>
      'Dă imaginii finale un anumit aspect. Se aplică după toate celelalte setări și se vede în previzualizare.';

  @override
  String get filterStrengthLabel => 'Intensitate';

  @override
  String get filterStrengthHelp => 'Cât de puternic se aplică filtrul.';

  @override
  String get lutNoFile => 'Niciun fișier ales.';

  @override
  String get lutChooseFile => 'Alege fișierul';

  @override
  String get lutChangeFile => 'Schimbă fișierul';

  @override
  String get soundNone =>
      'Acest videoclip nu are sunet, deci nu este nimic de curățat.';

  @override
  String get channelsLabel => 'Canale';

  @override
  String get channelsHelp =>
      'Folosește un canal pe ambele părți când celălalt e mut, bâzâie sau pârâie, sau le amestecă pe amândouă într-unul.';

  @override
  String get channelsAsRecorded => 'Așa cum a fost înregistrat';

  @override
  String get channelsLeft => 'Doar stânga';

  @override
  String get channelsRight => 'Doar dreapta';

  @override
  String get channelsMix => 'Amestecă ambele';

  @override
  String get rumbleLabel => 'Huruit';

  @override
  String get rumbleHelp =>
      'Elimină huruitul grav produs de vânt, de manevrarea camerei și de motoare.';

  @override
  String get rumbleDetail => 'Elimină huruitul';

  @override
  String get humLabel => 'Brum de rețea';

  @override
  String get humHelp =>
      'Elimină brumul rețelei electrice și armonicele sale. Automat caută în pauze brumul de 50 Hz sau 60 Hz.';

  @override
  String get hissLabel => 'Fâșâit';

  @override
  String get hissHelp =>
      'Reduce fâșâitul constant al casetei, așa cum se aude în porțiunea ei cea mai liniștită. Valorile mari pot face vocile să sune subțire.';

  @override
  String get whistleLabel => 'Fluierat de linii';

  @override
  String get whistleHelp =>
      'Elimină fluieratul înalt pe care liniile de imagine ale unei camere video sau ale unui televizor îl lasă să intre în sunet.';

  @override
  String get whistleDetail => 'Elimină fluieratul';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Elimină fluieratul de $frequency Hz';
  }

  @override
  String get pausesLabel => 'Pauze';

  @override
  String get pausesHelp => 'Reduce zgomotul rămas între cuvinte și sunete.';

  @override
  String get pausesDetail => 'Liniștește pauzele';

  @override
  String get loudnessLabel => 'Volum';

  @override
  String get loudnessHelp =>
      'Potrivire aduce videoclipul la un volum obișnuit cu o singură amplificare fixă și păstrează diferența dintre părțile încete și cele puternice. Uniformizare ridică în plus părțile încete și le coboară pe cele puternice.';

  @override
  String get soundMeasuring => 'Se măsoară zgomotul și brumul din sunet.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Zgomot de fond $floor dB, nu s-a găsit brum.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Zgomot de fond $floor dB, s-a găsit brum de $frequency Hz.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Sunetul nu a putut fi măsurat, așa că reducerea fâșâitului presupune un zgomot de fond de $floor dB.';
  }

  @override
  String get presets => 'Presetări';

  @override
  String get enhancement => 'Îmbunătățire';

  @override
  String get choosePreset => 'Alegeți o presetare';

  @override
  String get presetSuggested => 'Sugerată';

  @override
  String presetSuggestedFor(String reason) {
    return 'Sugerată pentru acest videoclip. $reason';
  }

  @override
  String get adjustedByHand => 'Ajustat manual';

  @override
  String get withFilter => 'Cu filtru';

  @override
  String get backToPreset => 'Înapoi la presetare';

  @override
  String get savePreset => 'Salvează presetarea';

  @override
  String get deletePreset => 'Șterge presetarea';

  @override
  String deletePresetQuestion(String name) {
    return 'Ștergeți presetarea „$name”?';
  }

  @override
  String get cancel => 'Anulează';

  @override
  String get delete => 'Șterge';

  @override
  String get save => 'Salvează';

  @override
  String get overwrite => 'Suprascrie';

  @override
  String get presetName => 'Nume';

  @override
  String get presetBuiltInError =>
      'Presetările integrate nu pot fi suprascrise.';

  @override
  String presetOverwrites(String name) {
    return 'Suprascrie presetarea dumneavoastră „$name”.';
  }

  @override
  String get mediumFilm => 'Film de 8 mm';

  @override
  String get mediumFilm16 => 'Film de 16 mm';

  @override
  String get mediumVideo8 => 'Video8 și Hi8';

  @override
  String get mediumDigitalCamera => 'Cameră digitală timpurie';

  @override
  String get mediumRecent => 'Telefon sau cameră recentă';

  @override
  String get strengthGentle => 'Blândă';

  @override
  String get strengthBalanced => 'Echilibrată';

  @override
  String get strengthStrong => 'Puternică';

  @override
  String get denoiseFast => 'Rapidă';

  @override
  String get denoiseBalanced => 'Echilibrată';

  @override
  String get denoiseBest => 'Cea mai bună';

  @override
  String get denoiseMotion => 'Compensare mișcare';

  @override
  String get deinterlaceAutomatic => 'Automat';

  @override
  String get deinterlaceAlways => 'Întotdeauna';

  @override
  String get deinterlaceNever => 'Niciodată';

  @override
  String get edgesZoom => 'Mărire';

  @override
  String get edgesFill => 'Umplere';

  @override
  String get edgesBlack => 'Lasă negru';

  @override
  String get humOff => 'Oprit';

  @override
  String get humAutomatic => 'Automat';

  @override
  String get loudnessOff => 'Oprit';

  @override
  String get loudnessMatch => 'Potrivire';

  @override
  String get loudnessEvenOut => 'Uniformizare';

  @override
  String get heightOriginal => 'Originală';

  @override
  String codecHardware(String codec) {
    return '$codec (hardware)';
  }

  @override
  String get speedFast => 'Rapidă';

  @override
  String get speedBalanced => 'Echilibrată';

  @override
  String get speedSmallest => 'Cel mai mic fișier';

  @override
  String get lookGroupWarm => 'Calde';

  @override
  String get lookGroupCool => 'Reci';

  @override
  String get lookGroupVintage => 'Retro';

  @override
  String get lookGroupFilm => 'Film';

  @override
  String get lookGroupBlackAndWhite => 'Alb-negru';

  @override
  String get lookGroupCinematic => 'Cinematografice';

  @override
  String get lookGroupVivid => 'Intense';

  @override
  String get lookGroupCustom => 'Personalizate';

  @override
  String get lookNone => 'Niciunul';

  @override
  String get lookGoldenHour => 'Ora de aur';

  @override
  String get lookSepia => 'Sepia';

  @override
  String get lookSunset => 'Apus';

  @override
  String get lookNordic => 'Nordic';

  @override
  String get lookMoonlight => 'Lumina lunii';

  @override
  String get lookArctic => 'Arctic';

  @override
  String get lookFaded => 'Decolorat';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Anii \'70';

  @override
  String get lookInstant => 'Fotografie instant';

  @override
  String get lookSlideFilm => 'Film diapozitiv';

  @override
  String get lookNegativeFilm => 'Film negativ';

  @override
  String get lookCrossProcessed => 'Cross-processing';

  @override
  String get lookNeutral => 'Neutru';

  @override
  String get lookHighContrast => 'Contrast ridicat';

  @override
  String get lookSilvery => 'Argintiu';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Vibrant';

  @override
  String get lookCustom => 'Fișierul LUT propriu';

  @override
  String get progressAnalyzing => 'Se analizează mișcarea camerei';

  @override
  String get progressMeasuringColors => 'Se măsoară culorile';

  @override
  String get progressPreparing => 'Se pregătesc cadrele';

  @override
  String get progressEnhancing => 'Se îmbunătățește';

  @override
  String get progressPreview => 'Se randează previzualizarea';

  @override
  String get progressUpscaling => 'Upscaling';

  @override
  String get measuringMovie => 'Se măsoară videoclipul';

  @override
  String get renderingFirstPreview => 'Se randează prima previzualizare';

  @override
  String get loadingClip => 'Se încarcă clipul';

  @override
  String get renderingPreviewClip => 'Se randează clipul de previzualizare';

  @override
  String get play => 'Redă';

  @override
  String get pause => 'Pauză';

  @override
  String get resume => 'Continuă';

  @override
  String get close => 'Închide';

  @override
  String get original => 'Original';

  @override
  String get enhanced => 'Îmbunătățit';

  @override
  String playPreview(int seconds) {
    return 'Redă previzualizarea de $seconds s';
  }

  @override
  String get backToStillFrame => 'Înapoi la cadrul static';

  @override
  String get exportingWholeMovie => 'Se exportă tot videoclipul';

  @override
  String exportingRange(String start, String end) {
    return 'Se exportă de la $start la $end';
  }

  @override
  String get startHere => 'Începe aici';

  @override
  String get endHere => 'Termină aici';

  @override
  String get exportWholeMovie => 'Exportă tot videoclipul';

  @override
  String get exportQueue => 'Coadă de export';

  @override
  String get exportQueueHelp =>
      'Exporturile rulează pe rând, de sus în jos. Trageți-le pentru a schimba ordinea.';

  @override
  String get clearFinished => 'Șterge finalizatele';

  @override
  String queueFromInto(String source, String folder) {
    return 'Din $source în $folder';
  }

  @override
  String get cancelAndRemove => 'Anulează și elimină';

  @override
  String get remove => 'Elimină';

  @override
  String timeLeft(String time) {
    return 'Timp rămas: $time';
  }

  @override
  String get queueStarting => 'Se pornește';

  @override
  String queueWaiting(int place, String duration) {
    return 'În așteptare, locul $place în coadă, durată $duration';
  }

  @override
  String get statusPaused => 'Întrerupt';

  @override
  String get statusDone => 'Gata';

  @override
  String get statusFailed => 'Eșuat';

  @override
  String exportingFile(String file) {
    return 'Se exportă $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Se exportă $file în fundal';
  }

  @override
  String pausedFile(String file) {
    return 'Întrerupt: $file';
  }

  @override
  String pausedFileBackground(String file) {
    return 'Întrerupt în fundal: $file';
  }

  @override
  String get openAnotherMeanwhile => 'Între timp puteți deschide alt videoclip';

  @override
  String framesPerSecond(String rate) {
    return '$rate cadre/s';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Încă $count în coadă',
      one: 'Încă 1 în coadă',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Salvat: $path';
  }

  @override
  String get revealInFinder => 'Afișează în Finder';

  @override
  String get revealInExplorer => 'Afișează în Explorer de fișiere';

  @override
  String get revealInFolder => 'Afișează în folder';

  @override
  String updateAvailable(String version) {
    return 'Este disponibilă versiunea $version a Open Video Enhancer.';
  }

  @override
  String get download => 'Descarcă';

  @override
  String get fileTypeMovies => 'Videoclipuri';

  @override
  String get fileTypeLuts => 'Fișiere 3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'Exportul fișierului $file a eșuat.';
  }

  @override
  String errorOpen(String file) {
    return 'Nu s-a putut deschide $file.';
  }

  @override
  String errorLut(String file) {
    return 'Nu s-a putut folosi $file ca filtru.';
  }

  @override
  String get errorMeasure => 'Nu s-a putut măsura partea selectată.';

  @override
  String get errorPreviewClip => 'Nu s-a putut randa clipul de previzualizare.';

  @override
  String get errorPreview => 'Nu s-a putut randa previzualizarea.';

  @override
  String get errorOverwriteOriginal =>
      'Alegeți alt nume. Videoclipul original nu este suprascris niciodată.';

  @override
  String errorQueueCollision(String file) {
    return 'Un alt export din coadă scrie deja în $file. Alegeți alt nume.';
  }

  @override
  String get reasonDv => 'Fișierul conține video DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Fără sunet, la $rate cadre/s, ca o scanare de film.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Rulează la $rate cadre/s, ca filmul sonor.';
  }

  @override
  String get reasonHeadSwitching =>
      'Rândurile de jos se rup ca la comutarea capetelor unei casete video.';

  @override
  String reasonSlowCamera(int rate) {
    return 'O imagine mică la $rate cadre/s, ca de la o cameră digitală timpurie.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'O imagine mică stocată ca $codec, ca de la o cameră digitală timpurie.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Culorile au la fel de mult zgomot ca ale unei casete video analogice.';

  @override
  String get reasonDvd => 'Fișierul conține video MPEG-2, ca un DVD.';

  @override
  String reasonSharp(int height) {
    return 'O imagine clară de ${height}p, fără urme de casetă.';
  }

  @override
  String get reasonStandardDefinition =>
      'O imagine la definiție standard, care provine cel mai des de pe VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'O imagine la definiție standard fără urme de casetă, ca la DV.';

  @override
  String get durationUnderMinute => 'sub un minut';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de ore',
      few: '$count ore',
      one: '1 oră',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de minute',
      few: '$count minute',
      one: '1 minut',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
