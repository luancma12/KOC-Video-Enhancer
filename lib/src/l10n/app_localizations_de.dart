// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get openMovie => 'Video öffnen';

  @override
  String get undoTooltip => 'Rückgängig';

  @override
  String get redoTooltip => 'Wiederholen';

  @override
  String get openAnotherMovie => 'Weiteres Video öffnen';

  @override
  String get openAnotherMovieTooltip =>
      'Der Export läuft weiter, während Sie ein weiteres Video öffnen und einrichten';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate Bilder pro Sekunde';
  }

  @override
  String get addToExportQueue => 'Zur Warteschlange hinzufügen';

  @override
  String get exportEnhancedMovie => 'Verbessertes Video exportieren';

  @override
  String get aboutTooltip => 'Über Open Video Enhancer';

  @override
  String get language => 'Sprache';

  @override
  String get languageSystemDefault => 'Systemstandard';

  @override
  String exportFileName(String name) {
    return '$name verbessert';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Frei und quelloffen unter der MIT-Lizenz. Die mitgelieferten Werkzeuge behalten ihre eigenen Lizenzen, aufgeführt unter „$viewLicenses“.';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Erstellt von $author';
  }

  @override
  String get aboutWebsite => 'Website';

  @override
  String get aboutSourceCode => 'Quellcode';

  @override
  String get welcomeTitle => 'Video hierher ziehen';

  @override
  String get welcomeDescription =>
      'Jedes Video, von der Film- oder VHS-Digitalisierung bis zur Handyaufnahme, wird bereinigt, ohne den Charakter des Mediums zu verlieren.';

  @override
  String get toolsTitle => 'ffmpeg wird benötigt';

  @override
  String get toolsBundledFailed =>
      'Das mit Open Video Enhancer mitgelieferte ffmpeg konnte auf diesem Computer nicht gestartet werden. Sie können stattdessen eine eigene Version installieren.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer arbeitet mit ffmpeg, einem freien und quelloffenen Videowerkzeug. Installieren Sie einen Build mit libvidstab, zum Beispiel von ffmpeg.org, und wählen Sie den Ordner, in dem er liegt.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer arbeitet mit ffmpeg, einem freien und quelloffenen Videowerkzeug. Installieren Sie die Vollversion mit Homebrew, indem Sie Folgendes im Terminal ausführen:';

  @override
  String get toolsPlainFormula =>
      'Die einfache ffmpeg-Formel funktioniert auch, mit einer einfacheren Stabilisierung.';

  @override
  String get toolsCheckAgain => 'Erneut prüfen';

  @override
  String get toolsChooseFolder => 'Ordner mit ffmpeg wählen';

  @override
  String get navEnhance => 'Verbessern';

  @override
  String get navQueue => 'Warteschlange';

  @override
  String get sectionCleanup => 'Bereinigung';

  @override
  String get sectionStabilize => 'Stabilisierung';

  @override
  String get sectionCharacter => 'Charakter';

  @override
  String get sectionDetail => 'Details';

  @override
  String get sectionColor => 'Farbe';

  @override
  String get sectionFrame => 'Bildrand';

  @override
  String get sectionSound => 'Ton';

  @override
  String get sectionExportFormat => 'Exportformat';

  @override
  String get sectionFilter => 'Filter';

  @override
  String get noiseLabel => 'Rauschen';

  @override
  String get noiseHelp =>
      'Entfernt Rauschen, das sich von Bild zu Bild ändert.';

  @override
  String get noiseMethodLabel => 'Entrauschung';

  @override
  String get noiseMethodHelp =>
      'Schnell glättet jedes Bild in Richtung des vorherigen. Ausgewogen mittelt nur Pixel, die sich nicht bewegen. Beste fügt einen langsameren Durchgang hinzu, der ähnliche Stellen innerhalb jedes Bildes findet. Bewegungskompensiert folgt der Bewegung von Bild zu Bild und entfernt so viel mehr Korn, ohne zu verschmieren.';

  @override
  String get motionUnavailableNote =>
      'Bewegungskompensierte Entrauschung benötigt das mitgelieferte VapourSynth, das unter macOS macOS 15 oder neuer voraussetzt. Stattdessen wird Beste verwendet.';

  @override
  String get colorNoiseLabel => 'Farbrauschen';

  @override
  String get colorNoiseHelp =>
      'Glättet farbige Sprenkel und Schlieren, ohne Helligkeitsdetails anzutasten.';

  @override
  String get compressionBlocksLabel => 'Blockartefakte';

  @override
  String get compressionBlocksHelp =>
      'Mildert die Blockkanten, die eine Überspielung mit niedriger Bitrate hinterlässt.';

  @override
  String get dustLabel => 'Staub und Kratzer';

  @override
  String get dustHelp =>
      'Repariert Flecken, die nur in einem einzigen Bild erscheinen. Kann auch kleine, schnell bewegte Details entfernen.';

  @override
  String get flickerLabel => 'Flackern';

  @override
  String get flickerHelp =>
      'Gleicht Helligkeit aus, die von Bild zu Bild pumpt.';

  @override
  String get flickerDetail => 'Helligkeit ausgleichen';

  @override
  String get steadinessLabel => 'Bildruhe';

  @override
  String get steadinessHelp =>
      'Gleicht eine wackelige Kamera aus, was auch der Entrauschung hilft.';

  @override
  String get movingEdgesLabel => 'Bewegte Ränder';

  @override
  String get movingEdgesHelp =>
      'Vergrößern verbirgt die Ränder, von denen sich das stabilisierte Bild wegbewegt. Auffüllen wiederholt dort das Bild und Schwarz lassen zeigt sie.';

  @override
  String get deshakeNote =>
      'Eine einfachere Stabilisierung wird verwendet. Nutzen Sie ein ffmpeg mit libvidstab, etwa ffmpeg-full von Homebrew, für die ruhigere Methode mit zwei Durchgängen.';

  @override
  String get keepTextureLabel => 'Textur behalten';

  @override
  String get keepTextureHelp =>
      'Mischt einen Teil des ursprünglichen Korns und Rauschens zurück, damit das Bild nicht wächsern wirkt.';

  @override
  String get addGrainLabel => 'Korn hinzufügen';

  @override
  String get addGrainHelp =>
      'Legt feines, filmähnliches Korn über das fertige Bild.';

  @override
  String get cadenceLabel => 'Original-Bildrate';

  @override
  String get cadenceHelp =>
      'Entfernt doppelte Bilder, sodass die Bewegung mit der Bildrate läuft, mit der das Video aufgenommen wurde.';

  @override
  String get cadenceNone => 'Keine doppelten Bilder gefunden';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Jedes $cycle. Bild ist eine Wiederholung',
      one: 'Jedes $cycle. Bild ist eine Wiederholung',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Aufgenommen mit';

  @override
  String get recordedAtHelp =>
      'Die Bildrate, mit der der Film gedreht wurde, bei 8 mm oft 16 oder 18. Ein mit höherer Bildrate gescannter Film läuft zu schnell; dies bringt Bild und Ton auf die Geschwindigkeit zurück, mit der sie aufgenommen wurden.';

  @override
  String recordedAtRate(int rate) {
    return '$rate Bilder pro Sekunde';
  }

  @override
  String get heightLabel => 'Höhe';

  @override
  String get heightHelp =>
      'Die Höhe des exportierten Videos. Die Breite ergibt sich aus dem Seitenverhältnis des Bildes.';

  @override
  String get learnedUpscalingLabel => 'KI-Upscaling';

  @override
  String get learnedUpscalingHelp =>
      'Ein neuronales Netz zeichnet beim Vergrößern feine Details wie Augen, Haare und Kanten neu und wird in diesem Umfang mit der normalen Vergrößerung gemischt. Es ist langsam und dauert etwa viermal so lange wie das Video oder länger. Am besten um 50.';

  @override
  String get upscalingNoGpuNote =>
      'KI-Upscaling konnte nicht auf dem Grafikprozessor dieses Computers laufen, daher wird die normale Vergrößerung verwendet.';

  @override
  String get upscalingMissingNote =>
      'KI-Upscaling benötigt das mitgelieferte Real-ESRGAN, daher wird die normale Vergrößerung verwendet.';

  @override
  String get upscalingNoEnlargementNote =>
      'Die gewählte Höhe vergrößert das Bild nicht, daher bewirkt KI-Upscaling nichts. Wählen Sie eine größere Höhe.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Dauert etwa $duration für das ganze Video, $frames Bilder mit etwa $rate Bildern pro Sekunde.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Dauert etwa $duration für den ausgewählten Teil, $frames Bilder mit etwa $rate Bildern pro Sekunde.';
  }

  @override
  String get clarityLabel => 'Klarheit';

  @override
  String get clarityHelp =>
      'Erhöht den Kontrast zwischen benachbarten Bereichen.';

  @override
  String get sharpenLabel => 'Schärfen';

  @override
  String get sharpenHelp => 'Schärft feine Kanten nach dem Skalieren.';

  @override
  String get restoreColorsLabel => 'Farbrestaurierung';

  @override
  String get restoreColorsHelp =>
      'Misst jede Einstellung, entfernt ihren Farbstich und stellt ihren Tonwertumfang wieder her, für verblassten oder verfärbten Film.';

  @override
  String get whiteBalanceLabel => 'Weißabgleich';

  @override
  String get whiteBalanceHelp =>
      'Zieht einen Farbstich Szene für Szene in Richtung neutral.';

  @override
  String get levelsLabel => 'Tonwerte';

  @override
  String get levelsHelp =>
      'Streckt verblasste Schwarz- und Weißtöne wieder auseinander.';

  @override
  String get warmthLabel => 'Wärme';

  @override
  String get brightnessLabel => 'Helligkeit';

  @override
  String get contrastLabel => 'Kontrast';

  @override
  String get saturationLabel => 'Sättigung';

  @override
  String get midtonesLabel => 'Mitteltöne';

  @override
  String get midtonesHelp =>
      'Hebt oder senkt die Mitte des Helligkeitsbereichs.';

  @override
  String get blackBordersLabel => 'Schwarze Ränder';

  @override
  String get blackBordersHelp =>
      'Schneidet auf den Bereich zu, der das Bild enthält.';

  @override
  String get blackBordersNone => 'Keine Ränder gefunden';

  @override
  String blackBordersFound(int width, int height) {
    return 'Bild ist $width x $height';
  }

  @override
  String get rotateLabel => 'Drehen';

  @override
  String get rotateHelp =>
      'Dreht ein Bild, das falsch herum gefilmt oder gescannt wurde. Schwarze Ränder und Beschnitt richten sich nach dem gedrehten Bild.';

  @override
  String get rotateNone => 'Keine';

  @override
  String get rotateClockwise => '90° im Uhrzeigersinn';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° gegen den Uhrzeigersinn';

  @override
  String get mirrorLabel => 'Spiegeln';

  @override
  String get mirrorHelp =>
      'Spiegelt das Bild von links nach rechts, für einen Film, der von der falschen Seite gescannt wurde.';

  @override
  String get mirrorDetail => 'Links und rechts tauschen';

  @override
  String get aspectLabel => 'Form';

  @override
  String get aspectHelp =>
      'Die Form, in der das ganze Bild gezeigt wird. Ändern Sie sie, wenn Personen zu schmal oder zu breit aussehen, wie bei Breitbild-DV und -DVD, die als 4:3 gekennzeichnet sind.';

  @override
  String get asStored => 'Wie gespeichert';

  @override
  String get trimTopLabel => 'Oben abschneiden';

  @override
  String get trimBottomLabel => 'Unten abschneiden';

  @override
  String get trimBottomHelp =>
      'Verbirgt die flackernde Zeile am unteren Rand eines Bandes oder den Rand des nächsten Filmbilds.';

  @override
  String get trimLeftLabel => 'Links abschneiden';

  @override
  String get trimRightLabel => 'Rechts abschneiden';

  @override
  String get deinterlaceLabel => 'Deinterlacing';

  @override
  String get deinterlaceHelp =>
      'Wandelt die zwei Halbbilder von Interlaced-Video in Vollbilder um und erhält so die flüssige Bewegung von Video.';

  @override
  String get deinterlaceAutomaticOn => 'Automatisch (an)';

  @override
  String get deinterlaceAutomaticOff => 'Automatisch (aus)';

  @override
  String get formatLabel => 'Format';

  @override
  String get qualityLabel => 'Qualität';

  @override
  String get qualityHelp =>
      'Höhere Qualität erhält mehr Korn und erzeugt größere Dateien.';

  @override
  String get encodingLabel => 'Kodierung';

  @override
  String get filterLabel => 'Filter';

  @override
  String get filterHelp =>
      'Verleiht dem fertigen Bild einen Look. Der Filter wird nach allen anderen Einstellungen angewendet und ist in der Vorschau sichtbar.';

  @override
  String get filterStrengthLabel => 'Stärke';

  @override
  String get filterStrengthHelp => 'Wie stark der Filter angewendet wird.';

  @override
  String get lutNoFile => 'Keine Datei ausgewählt.';

  @override
  String get lutChooseFile => 'Datei wählen';

  @override
  String get lutChangeFile => 'Datei ändern';

  @override
  String get soundNone =>
      'Dieses Video hat keinen Ton, daher gibt es nichts zu bereinigen.';

  @override
  String get channelsLabel => 'Kanäle';

  @override
  String get channelsHelp =>
      'Verwendet einen Kanal auf beiden Seiten, wenn der andere stumm ist, brummt oder knistert, oder mischt beide zu einem.';

  @override
  String get channelsAsRecorded => 'Wie aufgenommen';

  @override
  String get channelsLeft => 'Nur links';

  @override
  String get channelsRight => 'Nur rechts';

  @override
  String get channelsMix => 'Beide mischen';

  @override
  String get rumbleLabel => 'Rumpeln';

  @override
  String get rumbleHelp =>
      'Entfernt tiefes Rumpeln durch Wind, Griffgeräusche und Motoren.';

  @override
  String get rumbleDetail => 'Rumpeln entfernen';

  @override
  String get humLabel => 'Netzbrummen';

  @override
  String get humHelp =>
      'Entfernt das Brummen des Stromnetzes und seine Obertöne. Automatisch horcht in den Pausen nach Brummen bei 50 Hz oder 60 Hz.';

  @override
  String get hissLabel => 'Bandrauschen';

  @override
  String get hissHelp =>
      'Verringert das gleichmäßige Rauschen des Bandes, wie es an seiner leisesten Stelle zu hören ist. Hohe Werte können Stimmen dünn klingen lassen.';

  @override
  String get whistleLabel => 'Zeilenpfeifen';

  @override
  String get whistleHelp =>
      'Entfernt das hohe Pfeifen, das die Bildzeilen einer Videokamera oder eines Fernsehers in den Ton übertragen.';

  @override
  String get whistleDetail => 'Pfeifen entfernen';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Pfeifen bei $frequency Hz entfernen';
  }

  @override
  String get pausesLabel => 'Pausen';

  @override
  String get pausesHelp =>
      'Senkt das Rauschen, das zwischen Wörtern und Geräuschen bleibt.';

  @override
  String get pausesDetail => 'Pausen leiser machen';

  @override
  String get loudnessLabel => 'Lautheit';

  @override
  String get loudnessHelp =>
      'Normalisieren bringt das Video mit einer festen Verstärkung auf eine übliche Lautstärke und erhält den Unterschied zwischen leisen und lauten Stellen. Ausgleichen hebt außerdem leise Stellen an und senkt laute ab.';

  @override
  String get soundMeasuring => 'Rauschen und Brummen des Tons werden gemessen.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Grundrauschen $floor dB, kein Brummen gefunden.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Grundrauschen $floor dB, Brummen bei $frequency Hz gefunden.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Der Ton konnte nicht gemessen werden, daher geht die Bandrauschunterdrückung von einem Grundrauschen von $floor dB aus.';
  }

  @override
  String get presets => 'Presets';

  @override
  String get enhancement => 'Verbesserung';

  @override
  String get choosePreset => 'Preset wählen';

  @override
  String get presetSuggested => 'Empfohlen';

  @override
  String presetSuggestedFor(String reason) {
    return 'Empfohlen für dieses Video. $reason';
  }

  @override
  String get adjustedByHand => 'Manuell angepasst';

  @override
  String get withFilter => 'Mit Filter';

  @override
  String get backToPreset => 'Zurück zum Preset';

  @override
  String get savePreset => 'Preset speichern';

  @override
  String get deletePreset => 'Preset löschen';

  @override
  String deletePresetQuestion(String name) {
    return 'Preset „$name“ löschen?';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get delete => 'Löschen';

  @override
  String get save => 'Speichern';

  @override
  String get overwrite => 'Überschreiben';

  @override
  String get presetName => 'Name';

  @override
  String get presetBuiltInError =>
      'Integrierte Presets können nicht überschrieben werden.';

  @override
  String presetOverwrites(String name) {
    return 'Überschreibt Ihr Preset „$name“.';
  }

  @override
  String get mediumFilm => '8-mm-Film';

  @override
  String get mediumFilm16 => '16-mm-Film';

  @override
  String get mediumVideo8 => 'Video8 und Hi8';

  @override
  String get mediumDigitalCamera => 'Frühe Digitalkamera';

  @override
  String get mediumRecent => 'Handy oder neuere Kamera';

  @override
  String get strengthGentle => 'Sanft';

  @override
  String get strengthBalanced => 'Ausgewogen';

  @override
  String get strengthStrong => 'Stark';

  @override
  String get denoiseFast => 'Schnell';

  @override
  String get denoiseBalanced => 'Ausgewogen';

  @override
  String get denoiseBest => 'Beste';

  @override
  String get denoiseMotion => 'Bewegungskompensiert';

  @override
  String get deinterlaceAutomatic => 'Automatisch';

  @override
  String get deinterlaceAlways => 'Immer';

  @override
  String get deinterlaceNever => 'Nie';

  @override
  String get edgesZoom => 'Vergrößern';

  @override
  String get edgesFill => 'Auffüllen';

  @override
  String get edgesBlack => 'Schwarz lassen';

  @override
  String get humOff => 'Aus';

  @override
  String get humAutomatic => 'Automatisch';

  @override
  String get loudnessOff => 'Aus';

  @override
  String get loudnessMatch => 'Normalisieren';

  @override
  String get loudnessEvenOut => 'Ausgleichen';

  @override
  String get heightOriginal => 'Original';

  @override
  String codecHardware(String codec) {
    return '$codec (Hardware)';
  }

  @override
  String get speedFast => 'Schnell';

  @override
  String get speedBalanced => 'Ausgewogen';

  @override
  String get speedSmallest => 'Kleinste Datei';

  @override
  String get lookGroupWarm => 'Warm';

  @override
  String get lookGroupCool => 'Kühl';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Film';

  @override
  String get lookGroupBlackAndWhite => 'Schwarzweiß';

  @override
  String get lookGroupCinematic => 'Kino';

  @override
  String get lookGroupVivid => 'Lebendig';

  @override
  String get lookGroupCustom => 'Eigene';

  @override
  String get lookNone => 'Keiner';

  @override
  String get lookGoldenHour => 'Golden Hour';

  @override
  String get lookSepia => 'Sepia';

  @override
  String get lookSunset => 'Sonnenuntergang';

  @override
  String get lookNordic => 'Nordisch';

  @override
  String get lookMoonlight => 'Mondlicht';

  @override
  String get lookArctic => 'Arktis';

  @override
  String get lookFaded => 'Verblasst';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Siebziger';

  @override
  String get lookInstant => 'Sofortbild';

  @override
  String get lookSlideFilm => 'Diafilm';

  @override
  String get lookNegativeFilm => 'Negativfilm';

  @override
  String get lookCrossProcessed => 'Cross-Processing';

  @override
  String get lookNeutral => 'Neutral';

  @override
  String get lookHighContrast => 'Hoher Kontrast';

  @override
  String get lookSilvery => 'Silbrig';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and Orange';

  @override
  String get lookBleachBypass => 'Bleach Bypass';

  @override
  String get lookPunchy => 'Knackig';

  @override
  String get lookCustom => 'Eigene LUT-Datei';

  @override
  String get progressAnalyzing => 'Kamerabewegung wird analysiert';

  @override
  String get progressMeasuringColors => 'Farben werden gemessen';

  @override
  String get progressPreparing => 'Bilder werden vorbereitet';

  @override
  String get progressEnhancing => 'Wird verbessert';

  @override
  String get progressPreview => 'Vorschau wird berechnet';

  @override
  String get progressUpscaling => 'Upscaling läuft';

  @override
  String get measuringMovie => 'Video wird analysiert';

  @override
  String get renderingFirstPreview => 'Erste Vorschau wird berechnet';

  @override
  String get loadingClip => 'Clip wird geladen';

  @override
  String get renderingPreviewClip => 'Vorschauclip wird berechnet';

  @override
  String get play => 'Abspielen';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get close => 'Schließen';

  @override
  String get original => 'Original';

  @override
  String get enhanced => 'Verbessert';

  @override
  String playPreview(int seconds) {
    return '$seconds-Sekunden-Vorschau abspielen';
  }

  @override
  String get backToStillFrame => 'Zurück zum Standbild';

  @override
  String get exportingWholeMovie => 'Das ganze Video wird exportiert';

  @override
  String exportingRange(String start, String end) {
    return '$start bis $end wird exportiert';
  }

  @override
  String get startHere => 'Hier beginnen';

  @override
  String get endHere => 'Hier enden';

  @override
  String get exportWholeMovie => 'Ganzes Video exportieren';

  @override
  String get exportQueue => 'Export-Warteschlange';

  @override
  String get exportQueueHelp =>
      'Exporte laufen nacheinander von oben nach unten. Ziehen Sie sie, um die Reihenfolge zu ändern.';

  @override
  String get clearFinished => 'Fertige entfernen';

  @override
  String queueFromInto(String source, String folder) {
    return 'Von $source nach $folder';
  }

  @override
  String get cancelAndRemove => 'Abbrechen und entfernen';

  @override
  String get remove => 'Entfernen';

  @override
  String timeLeft(String time) {
    return 'Noch $time';
  }

  @override
  String get queueStarting => 'Wird gestartet';

  @override
  String queueWaiting(int place, String duration) {
    return 'Wartet, Platz $place in der Reihe, $duration Video';
  }

  @override
  String get statusPaused => 'Pausiert';

  @override
  String get statusDone => 'Fertig';

  @override
  String get statusFailed => 'Fehlgeschlagen';

  @override
  String exportingFile(String file) {
    return '$file wird exportiert';
  }

  @override
  String exportingFileBackground(String file) {
    return '$file wird im Hintergrund exportiert';
  }

  @override
  String pausedFile(String file) {
    return '$file pausiert';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file im Hintergrund pausiert';
  }

  @override
  String get openAnotherMeanwhile =>
      'Sie können währenddessen ein weiteres Video öffnen';

  @override
  String framesPerSecond(String rate) {
    return '$rate Bilder pro Sekunde';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere in der Warteschlange',
      one: '1 weiteres in der Warteschlange',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path gespeichert';
  }

  @override
  String get revealInFinder => 'Im Finder anzeigen';

  @override
  String get revealInExplorer => 'Im Explorer anzeigen';

  @override
  String get revealInFolder => 'Im Ordner anzeigen';

  @override
  String updateAvailable(String version) {
    return 'Version $version von Open Video Enhancer ist verfügbar.';
  }

  @override
  String get download => 'Herunterladen';

  @override
  String get fileTypeMovies => 'Videos';

  @override
  String get fileTypeLuts => '3D LUTs';

  @override
  String errorExportFailed(String file) {
    return 'Der Export von $file ist fehlgeschlagen.';
  }

  @override
  String errorOpen(String file) {
    return '$file konnte nicht geöffnet werden.';
  }

  @override
  String errorLut(String file) {
    return '$file konnte nicht als Filter verwendet werden.';
  }

  @override
  String get errorMeasure =>
      'Der ausgewählte Teil konnte nicht gemessen werden.';

  @override
  String get errorPreviewClip =>
      'Der Vorschauclip konnte nicht berechnet werden.';

  @override
  String get errorPreview => 'Die Vorschau konnte nicht berechnet werden.';

  @override
  String get errorOverwriteOriginal =>
      'Wählen Sie einen anderen Namen. Das Originalvideo wird nie überschrieben.';

  @override
  String errorQueueCollision(String file) {
    return 'Ein anderer Export in der Warteschlange schreibt bereits nach $file. Wählen Sie einen anderen Namen.';
  }

  @override
  String get reasonDv => 'Die Datei enthält DV-Video.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Stumm mit $rate Bildern pro Sekunde, wie ein Filmscan.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Läuft mit $rate Bildern pro Sekunde, wie Tonfilm.';
  }

  @override
  String get reasonHeadSwitching =>
      'Die unteren Zeilen reißen aus wie beim Kopfumschalten eines Videobands.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Ein kleines Bild mit $rate Bildern pro Sekunde, wie von einer frühen Digitalkamera.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Ein kleines Bild, gespeichert als $codec, wie von einer frühen Digitalkamera.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Die Farben rauschen so stark wie bei einem analogen Videoband.';

  @override
  String get reasonDvd => 'Die Datei enthält MPEG-2-Video, wie eine DVD.';

  @override
  String reasonSharp(int height) {
    return 'Ein scharfes Bild mit $height Zeilen ohne Anzeichen eines Bandes.';
  }

  @override
  String get reasonStandardDefinition =>
      'Ein Bild in Standardauflösung, das meist von VHS stammt.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Ein Bild in Standardauflösung ohne Anzeichen eines Bandes, wie DV.';

  @override
  String get durationUnderMinute => 'unter einer Minute';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stunden',
      one: '1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
