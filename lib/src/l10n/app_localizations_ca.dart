// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get openMovie => 'Obre un vídeo';

  @override
  String get undoTooltip => 'Desfés';

  @override
  String get redoTooltip => 'Refés';

  @override
  String get openAnotherMovie => 'Obre un altre vídeo';

  @override
  String get openAnotherMovieTooltip =>
      'L\'exportació continua mentre obriu i configureu un altre vídeo';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate fotogrames per segon';
  }

  @override
  String get addToExportQueue => 'Afegeix a la cua d\'exportació';

  @override
  String get exportEnhancedMovie => 'Exporta el vídeo millorat';

  @override
  String get aboutTooltip => 'Quant a Open Video Enhancer';

  @override
  String get language => 'Llengua';

  @override
  String get languageSystemDefault => 'Predeterminada del sistema';

  @override
  String exportFileName(String name) {
    return '$name millorat';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Lliure i de codi obert amb la llicència MIT. Les eines incloses mantenen les seves pròpies llicències, que trobareu a «$viewLicenses».';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Creat per $author';
  }

  @override
  String get aboutWebsite => 'Lloc web';

  @override
  String get aboutSourceCode => 'Codi font';

  @override
  String get welcomeTitle => 'Deixeu anar un vídeo aquí';

  @override
  String get welcomeDescription =>
      'Qualsevol vídeo, des d\'una digitalització de pel·lícula o VHS fins a un enregistrament amb el telèfon, es neteja sense perdre l\'aspecte del suport original.';

  @override
  String get toolsTitle => 'Cal ffmpeg';

  @override
  String get toolsBundledFailed =>
      'L\'ffmpeg inclòs amb Open Video Enhancer no s\'ha pogut iniciar en aquest ordinador. En lloc seu, podeu instal·lar-ne la vostra pròpia còpia.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer fa la feina amb ffmpeg, una eina de vídeo lliure i de codi obert. Instal·leu una versió que inclogui libvidstab, per exemple des d\'ffmpeg.org, i trieu la carpeta on es troba.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer fa la feina amb ffmpeg, una eina de vídeo lliure i de codi obert. Instal·leu-ne la versió completa amb Homebrew executant això al Terminal:';

  @override
  String get toolsPlainFormula =>
      'La fórmula ffmpeg normal també funciona, amb una estabilització més senzilla.';

  @override
  String get toolsCheckAgain => 'Torna a comprovar';

  @override
  String get toolsChooseFolder => 'Tria la carpeta d\'ffmpeg';

  @override
  String get navEnhance => 'Millora';

  @override
  String get navQueue => 'Cua';

  @override
  String get sectionCleanup => 'Neteja';

  @override
  String get sectionStabilize => 'Estabilització';

  @override
  String get sectionCharacter => 'Caràcter';

  @override
  String get sectionDetail => 'Detall';

  @override
  String get sectionColor => 'Color';

  @override
  String get sectionFrame => 'Enquadrament';

  @override
  String get sectionSound => 'So';

  @override
  String get sectionExportFormat => 'Format d\'exportació';

  @override
  String get sectionFilter => 'Filtre';

  @override
  String get noiseLabel => 'Soroll';

  @override
  String get noiseHelp =>
      'Elimina el soroll que canvia d\'un fotograma a l\'altre.';

  @override
  String get noiseMethodLabel => 'Mètode antisoroll';

  @override
  String get noiseMethodHelp =>
      'Ràpid suavitza cada fotograma cap a l\'anterior. Equilibrat només fa la mitjana dels píxels que no es mouen. Òptim afegeix una passada més lenta que cerca zones semblants dins de cada fotograma. Compensació de moviment segueix el moviment d\'un fotograma a l\'altre, de manera que elimina molt més gra sense emborronar.';

  @override
  String get motionUnavailableNote =>
      'La reducció de soroll amb compensació de moviment necessita el VapourSynth inclòs amb l\'aplicació, que al macOS requereix el macOS 15 o posterior. En lloc seu s\'utilitza Òptim.';

  @override
  String get colorNoiseLabel => 'Soroll de color';

  @override
  String get colorNoiseHelp =>
      'Suavitza les taques i els esborralls de color sense tocar el detall de la lluminositat.';

  @override
  String get compressionBlocksLabel => 'Blocs de compressió';

  @override
  String get compressionBlocksHelp =>
      'Suavitza les vores dels blocs que deixa una digitalització amb una taxa de bits baixa.';

  @override
  String get dustLabel => 'Pols i ratlles';

  @override
  String get dustHelp =>
      'Repara les taques que apareixen en un sol fotograma. També pot eliminar detalls petits que es mouen ràpidament.';

  @override
  String get flickerLabel => 'Parpelleig';

  @override
  String get flickerHelp =>
      'Iguala la brillantor que puja i baixa d\'un fotograma a l\'altre.';

  @override
  String get flickerDetail => 'Iguala la brillantor';

  @override
  String get steadinessLabel => 'Estabilitat';

  @override
  String get steadinessHelp =>
      'Suavitza els moviments d\'una càmera tremolosa, cosa que també ajuda a reduir el soroll.';

  @override
  String get movingEdgesLabel => 'Vores mòbils';

  @override
  String get movingEdgesHelp =>
      'Amplia amaga les vores de què s\'allunya la imatge estabilitzada. Emplena hi repeteix la imatge i Deixa en negre les mostra.';

  @override
  String get deshakeNote =>
      'S\'utilitza una estabilització més senzilla. Per al mètode de dues passades, més estable, utilitzeu un ffmpeg amb libvidstab, com ara l\'ffmpeg-full de Homebrew.';

  @override
  String get keepTextureLabel => 'Conserva la textura';

  @override
  String get keepTextureHelp =>
      'Torna a barrejar part del gra i del soroll originals perquè la imatge no sembli de cera.';

  @override
  String get addGrainLabel => 'Afegeix gra';

  @override
  String get addGrainHelp =>
      'Aplica un gra fi, com el de la pel·lícula, sobre la imatge final.';

  @override
  String get cadenceLabel => 'Cadència original';

  @override
  String get cadenceHelp =>
      'Treu els fotogrames repetits perquè el moviment vagi a la freqüència de fotogrames amb què es va enregistrar el vídeo.';

  @override
  String get cadenceNone => 'No s\'han trobat fotogrames repetits';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Es repeteix un fotograma de cada $cycle',
      one: 'Es repeteix un fotograma de cada $cycle',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Filmat a';

  @override
  String get recordedAtHelp =>
      'La velocitat de fotogrames amb què es va filmar la pel·lícula, sovint 16 o 18 en 8 mm. Una pel·lícula escanejada a més fotogrames per segon va massa ràpida; això torna la imatge i el so a la velocitat amb què es van enregistrar.';

  @override
  String recordedAtRate(int rate) {
    return '$rate fotogrames per segon';
  }

  @override
  String get heightLabel => 'Alçada';

  @override
  String get heightHelp =>
      'L\'alçada del vídeo exportat. L\'amplada es dedueix de la forma de la imatge.';

  @override
  String get learnedUpscalingLabel => 'Escalat amb IA';

  @override
  String get learnedUpscalingHelp =>
      'Una xarxa neuronal redibuixa els detalls fins, com ara els ulls, els cabells i les vores, mentre s\'amplia la imatge, i es barreja amb l\'ampliació normal en aquesta proporció. És lent: triga unes quatre vegades la durada del vídeo o més. El millor és al voltant de 50.';

  @override
  String get upscalingNoGpuNote =>
      'L\'escalat amb IA no s\'ha pogut executar al processador gràfic d\'aquest ordinador, així que s\'utilitza l\'ampliació normal.';

  @override
  String get upscalingMissingNote =>
      'L\'escalat amb IA necessita el Real-ESRGAN inclòs amb l\'aplicació, així que s\'utilitza l\'ampliació normal.';

  @override
  String get upscalingNoEnlargementNote =>
      'L\'alçada triada no amplia la imatge, així que l\'escalat amb IA no fa res. Trieu una alçada més gran.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Triga aproximadament $duration per a tot el vídeo: $frames fotogrames a uns $rate fotogrames per segon.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Triga aproximadament $duration per a la part seleccionada: $frames fotogrames a uns $rate fotogrames per segon.';
  }

  @override
  String get clarityLabel => 'Claredat';

  @override
  String get clarityHelp => 'Augmenta el contrast entre zones veïnes.';

  @override
  String get sharpenLabel => 'Nitidesa';

  @override
  String get sharpenHelp => 'Aguditza les vores fines després de l\'escalat.';

  @override
  String get restoreColorsLabel => 'Restaura els colors';

  @override
  String get restoreColorsHelp =>
      'Mesura cada pla, n\'elimina la dominant de color i en restaura la gamma de tons, per a pel·lícules descolorides o tenyides.';

  @override
  String get whiteBalanceLabel => 'Balanç de blancs';

  @override
  String get whiteBalanceHelp =>
      'Porta una dominant de color cap al neutre, escena per escena.';

  @override
  String get levelsLabel => 'Nivells';

  @override
  String get levelsHelp => 'Torna a estirar els negres i els blancs esvaïts.';

  @override
  String get warmthLabel => 'Calidesa';

  @override
  String get brightnessLabel => 'Brillantor';

  @override
  String get contrastLabel => 'Contrast';

  @override
  String get saturationLabel => 'Saturació';

  @override
  String get midtonesLabel => 'Tons mitjans';

  @override
  String get midtonesHelp =>
      'Puja o baixa la part central de l\'interval de brillantor.';

  @override
  String get blackBordersLabel => 'Vores negres';

  @override
  String get blackBordersHelp => 'Retalla a l\'àrea que conté la imatge.';

  @override
  String get blackBordersNone => 'No s\'han trobat vores';

  @override
  String blackBordersFound(int width, int height) {
    return 'La imatge fa $width x $height';
  }

  @override
  String get rotateLabel => 'Gira';

  @override
  String get rotateHelp =>
      'Gira una imatge filmada o escanejada del revés. Les vores negres i els retalls segueixen la imatge girada.';

  @override
  String get rotateNone => 'Cap';

  @override
  String get rotateClockwise => '90° en sentit horari';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° en sentit antihorari';

  @override
  String get mirrorLabel => 'Mirall';

  @override
  String get mirrorHelp =>
      'Inverteix la imatge d\'esquerra a dreta, per a una pel·lícula escanejada pel costat equivocat.';

  @override
  String get mirrorDetail => 'Inverteix esquerra i dreta';

  @override
  String get aspectLabel => 'Forma';

  @override
  String get aspectHelp =>
      'La forma amb què es mostra tot el fotograma. Canvia-la quan la gent sembla massa prima o massa ampla, com en DV i DVD panoràmics marcats com a 4:3.';

  @override
  String get asStored => 'Tal com està desat';

  @override
  String get trimTopLabel => 'Retalla a dalt';

  @override
  String get trimBottomLabel => 'Retalla a baix';

  @override
  String get trimBottomHelp =>
      'Amaga la línia que parpelleja a la part inferior d\'una cinta o la vora del fotograma següent de la pel·lícula.';

  @override
  String get trimLeftLabel => 'Retalla a l\'esquerra';

  @override
  String get trimRightLabel => 'Retalla a la dreta';

  @override
  String get deinterlaceLabel => 'Desentrellaçat';

  @override
  String get deinterlaceHelp =>
      'Converteix els dos camps del vídeo entrellaçat en fotogrames complets, cosa que conserva el moviment fluid del vídeo.';

  @override
  String get deinterlaceAutomaticOn => 'Automàtic (activat)';

  @override
  String get deinterlaceAutomaticOff => 'Automàtic (desactivat)';

  @override
  String get formatLabel => 'Format';

  @override
  String get qualityLabel => 'Qualitat';

  @override
  String get qualityHelp =>
      'Una qualitat més alta conserva més gra i genera fitxers més grans.';

  @override
  String get encodingLabel => 'Codificació';

  @override
  String get filterLabel => 'Filtre';

  @override
  String get filterHelp =>
      'Dona un aspecte a la imatge final. S\'aplica després de tots els altres ajustos i es veu a la previsualització.';

  @override
  String get filterStrengthLabel => 'Intensitat';

  @override
  String get filterStrengthHelp => 'Amb quina intensitat s\'aplica el filtre.';

  @override
  String get lutNoFile => 'No s\'ha triat cap fitxer.';

  @override
  String get lutChooseFile => 'Tria un fitxer';

  @override
  String get lutChangeFile => 'Canvia el fitxer';

  @override
  String get soundNone =>
      'Aquest vídeo no té so, així que no hi ha res a netejar.';

  @override
  String get channelsLabel => 'Canals';

  @override
  String get channelsHelp =>
      'Fa servir un canal als dos costats quan l\'altre és mut, brunzeix o espetega, o barreja els dos en un.';

  @override
  String get channelsAsRecorded => 'Tal com es va enregistrar';

  @override
  String get channelsLeft => 'Només esquerre';

  @override
  String get channelsRight => 'Només dret';

  @override
  String get channelsMix => 'Barreja tots dos';

  @override
  String get rumbleLabel => 'Retruny';

  @override
  String get rumbleHelp =>
      'Elimina el retruny greu del vent, de la manipulació i dels motors.';

  @override
  String get rumbleDetail => 'Elimina el retruny';

  @override
  String get humLabel => 'Brunzit elèctric';

  @override
  String get humHelp =>
      'Elimina el brunzit de la xarxa elèctrica i els seus harmònics. Automàtic detecta un brunzit de 50 Hz o 60 Hz a les pauses.';

  @override
  String get hissLabel => 'Soroll de cinta';

  @override
  String get hissHelp =>
      'Redueix el soroll constant de la cinta, tal com sona en el seu tram més silenciós. Els valors alts poden fer que les veus sonin primes.';

  @override
  String get whistleLabel => 'Xiulet de línies';

  @override
  String get whistleHelp =>
      'Elimina el xiulet agut que les línies d\'imatge d\'una càmera de vídeo o d\'un televisor filtren al so.';

  @override
  String get whistleDetail => 'Elimina el xiulet';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Elimina el xiulet de $frequency Hz';
  }

  @override
  String get pausesLabel => 'Pauses';

  @override
  String get pausesHelp => 'Redueix el soroll que queda entre paraules i sons.';

  @override
  String get pausesDetail => 'Silencia les pauses';

  @override
  String get loudnessLabel => 'Volum';

  @override
  String get loudnessHelp =>
      'Iguala porta el vídeo a un volum comú amb un sol guany fix i conserva la diferència entre les parts fluixes i les fortes. Anivella, a més, puja les parts fluixes i baixa les fortes.';

  @override
  String get soundMeasuring =>
      'S\'estan mesurant el soroll i el brunzit del so.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Soroll de fons de $floor dB, sense brunzit.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Soroll de fons de $floor dB, brunzit de $frequency Hz.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'No s\'ha pogut mesurar el so, així que la reducció del soroll de cinta suposa un soroll de fons de $floor dB.';
  }

  @override
  String get presets => 'Predefinits';

  @override
  String get enhancement => 'Millora';

  @override
  String get choosePreset => 'Trieu un predefinit';

  @override
  String get presetSuggested => 'Suggerit';

  @override
  String presetSuggestedFor(String reason) {
    return 'Suggerit per a aquest vídeo. $reason';
  }

  @override
  String get adjustedByHand => 'Ajustat a mà';

  @override
  String get withFilter => 'Amb un filtre';

  @override
  String get backToPreset => 'Torna al predefinit';

  @override
  String get savePreset => 'Desa el predefinit';

  @override
  String get deletePreset => 'Suprimeix el predefinit';

  @override
  String deletePresetQuestion(String name) {
    return 'Voleu suprimir el predefinit «$name»?';
  }

  @override
  String get cancel => 'Cancel·la';

  @override
  String get delete => 'Suprimeix';

  @override
  String get save => 'Desa';

  @override
  String get overwrite => 'Sobreescriu';

  @override
  String get presetName => 'Nom';

  @override
  String get presetBuiltInError =>
      'Els predefinits integrats no es poden sobreescriure.';

  @override
  String presetOverwrites(String name) {
    return 'Sobreescriu el vostre predefinit «$name».';
  }

  @override
  String get mediumFilm => 'Pel·lícula de 8 mm';

  @override
  String get mediumFilm16 => 'Pel·lícula de 16 mm';

  @override
  String get mediumVideo8 => 'Video8 i Hi8';

  @override
  String get mediumDigitalCamera => 'Càmera digital antiga';

  @override
  String get mediumRecent => 'Telèfon o càmera recent';

  @override
  String get strengthGentle => 'Suau';

  @override
  String get strengthBalanced => 'Equilibrada';

  @override
  String get strengthStrong => 'Forta';

  @override
  String get denoiseFast => 'Ràpid';

  @override
  String get denoiseBalanced => 'Equilibrat';

  @override
  String get denoiseBest => 'Òptim';

  @override
  String get denoiseMotion => 'Compensació de moviment';

  @override
  String get deinterlaceAutomatic => 'Automàtic';

  @override
  String get deinterlaceAlways => 'Sempre';

  @override
  String get deinterlaceNever => 'Mai';

  @override
  String get edgesZoom => 'Amplia';

  @override
  String get edgesFill => 'Emplena';

  @override
  String get edgesBlack => 'Deixa en negre';

  @override
  String get humOff => 'Desactivat';

  @override
  String get humAutomatic => 'Automàtic';

  @override
  String get loudnessOff => 'Desactivat';

  @override
  String get loudnessMatch => 'Iguala';

  @override
  String get loudnessEvenOut => 'Anivella';

  @override
  String get heightOriginal => 'Original';

  @override
  String codecHardware(String codec) {
    return '$codec (maquinari)';
  }

  @override
  String get speedFast => 'Ràpida';

  @override
  String get speedBalanced => 'Equilibrada';

  @override
  String get speedSmallest => 'Fitxer més petit';

  @override
  String get lookGroupWarm => 'Càlids';

  @override
  String get lookGroupCool => 'Freds';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Pel·lícula';

  @override
  String get lookGroupBlackAndWhite => 'Blanc i negre';

  @override
  String get lookGroupCinematic => 'Cinematogràfics';

  @override
  String get lookGroupVivid => 'Vius';

  @override
  String get lookGroupCustom => 'Personalitzat';

  @override
  String get lookNone => 'Cap';

  @override
  String get lookGoldenHour => 'Hora daurada';

  @override
  String get lookSepia => 'Sèpia';

  @override
  String get lookSunset => 'Posta de sol';

  @override
  String get lookNordic => 'Nòrdic';

  @override
  String get lookMoonlight => 'Llum de lluna';

  @override
  String get lookArctic => 'Àrtic';

  @override
  String get lookFaded => 'Esvaït';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Anys setanta';

  @override
  String get lookInstant => 'Foto instantània';

  @override
  String get lookSlideFilm => 'Diapositiva';

  @override
  String get lookNegativeFilm => 'Negatiu';

  @override
  String get lookCrossProcessed => 'Procés creuat';

  @override
  String get lookNeutral => 'Neutre';

  @override
  String get lookHighContrast => 'Alt contrast';

  @override
  String get lookSilvery => 'Platejat';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Intens';

  @override
  String get lookCustom => 'El vostre fitxer LUT';

  @override
  String get progressAnalyzing => 'S\'està analitzant el moviment de la càmera';

  @override
  String get progressMeasuringColors => 'S\'estan mesurant els colors';

  @override
  String get progressPreparing => 'S\'estan preparant els fotogrames';

  @override
  String get progressEnhancing => 'S\'està millorant';

  @override
  String get progressPreview => 'S\'està generant la previsualització';

  @override
  String get progressUpscaling => 'S\'està escalant';

  @override
  String get measuringMovie => 'S\'està mesurant el vídeo';

  @override
  String get renderingFirstPreview =>
      'S\'està generant la primera previsualització';

  @override
  String get loadingClip => 'S\'està carregant el clip';

  @override
  String get renderingPreviewClip =>
      'S\'està generant el clip de previsualització';

  @override
  String get play => 'Reprodueix';

  @override
  String get pause => 'Pausa';

  @override
  String get resume => 'Reprèn';

  @override
  String get close => 'Tanca';

  @override
  String get original => 'Original';

  @override
  String get enhanced => 'Millorat';

  @override
  String playPreview(int seconds) {
    return 'Reprodueix la previsualització de $seconds segons';
  }

  @override
  String get backToStillFrame => 'Torna al fotograma fix';

  @override
  String get exportingWholeMovie => 'S\'exporta tot el vídeo';

  @override
  String exportingRange(String start, String end) {
    return 'S\'exporta de $start a $end';
  }

  @override
  String get startHere => 'Comença aquí';

  @override
  String get endHere => 'Acaba aquí';

  @override
  String get exportWholeMovie => 'Exporta tot el vídeo';

  @override
  String get exportQueue => 'Cua d\'exportació';

  @override
  String get exportQueueHelp =>
      'Les exportacions es fan d\'una en una, començant per dalt. Arrossegueu-les per canviar-ne l\'ordre.';

  @override
  String get clearFinished => 'Treu les acabades';

  @override
  String queueFromInto(String source, String folder) {
    return 'De $source a $folder';
  }

  @override
  String get cancelAndRemove => 'Cancel·la i treu';

  @override
  String get remove => 'Treu';

  @override
  String timeLeft(String time) {
    return 'Queden $time';
  }

  @override
  String get queueStarting => 'S\'està iniciant';

  @override
  String queueWaiting(int place, String duration) {
    return 'En espera, número $place a la cua, $duration de vídeo';
  }

  @override
  String get statusPaused => 'En pausa';

  @override
  String get statusDone => 'Acabat';

  @override
  String get statusFailed => 'Error';

  @override
  String exportingFile(String file) {
    return 'S\'està exportant $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'S\'està exportant $file en segon pla';
  }

  @override
  String pausedFile(String file) {
    return '$file en pausa';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file en pausa en segon pla';
  }

  @override
  String get openAnotherMeanwhile => 'Mentrestant, podeu obrir un altre vídeo';

  @override
  String framesPerSecond(String rate) {
    return '$rate fotogrames per segon';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count més a la cua',
      one: '1 més a la cua',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'S\'ha desat $path';
  }

  @override
  String get revealInFinder => 'Mostra al Finder';

  @override
  String get revealInExplorer => 'Mostra a l\'Explorador de fitxers';

  @override
  String get revealInFolder => 'Mostra a la carpeta';

  @override
  String updateAvailable(String version) {
    return 'Ja està disponible la versió $version d\'Open Video Enhancer.';
  }

  @override
  String get download => 'Baixa';

  @override
  String get fileTypeMovies => 'Vídeos';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'No s\'ha pogut exportar $file.';
  }

  @override
  String errorOpen(String file) {
    return 'No s\'ha pogut obrir $file.';
  }

  @override
  String errorLut(String file) {
    return 'No s\'ha pogut utilitzar $file com a filtre.';
  }

  @override
  String get errorMeasure => 'No s\'ha pogut mesurar la part seleccionada.';

  @override
  String get errorPreviewClip =>
      'No s\'ha pogut generar el clip de previsualització.';

  @override
  String get errorPreview => 'No s\'ha pogut generar la previsualització.';

  @override
  String get errorOverwriteOriginal =>
      'Trieu un altre nom. El vídeo original no se sobreescriu mai.';

  @override
  String errorQueueCollision(String file) {
    return 'Una altra exportació de la cua ja escriu a $file. Trieu un altre nom.';
  }

  @override
  String get reasonDv => 'El fitxer conté vídeo DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Sense so a $rate fotogrames per segon, com una digitalització de pel·lícula.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Va a $rate fotogrames per segon, com una pel·lícula sonora.';
  }

  @override
  String get reasonHeadSwitching =>
      'Les files inferiors s\'esquincen com amb el canvi de capçals d\'una cinta de vídeo.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Una imatge petita a $rate fotogrames per segon, com la d\'una càmera digital antiga.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Una imatge petita desada en $codec, com la d\'una càmera digital antiga.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Els colors tenen tant de soroll com els d\'una cinta de vídeo analògica.';

  @override
  String get reasonDvd => 'El fitxer conté vídeo MPEG-2, com un DVD.';

  @override
  String reasonSharp(int height) {
    return 'Una imatge nítida de $height línies sense rastres de cinta.';
  }

  @override
  String get reasonStandardDefinition =>
      'Una imatge de definició estàndard, que gairebé sempre prové d\'un VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Una imatge de definició estàndard sense rastres de cinta, com el DV.';

  @override
  String get durationUnderMinute => 'menys d\'un minut';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hores',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuts',
      one: '1 minut',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours i $minutes';
  }
}
