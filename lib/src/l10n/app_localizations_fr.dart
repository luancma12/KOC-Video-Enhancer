// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get openMovie => 'Ouvrir une vidéo';

  @override
  String get undoTooltip => 'Annuler';

  @override
  String get redoTooltip => 'Rétablir';

  @override
  String get openAnotherMovie => 'Ouvrir une autre vidéo';

  @override
  String get openAnotherMovieTooltip =>
      'L’exportation continue pendant que vous ouvrez et réglez une autre vidéo';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate images par seconde';
  }

  @override
  String get addToExportQueue => 'Ajouter à la file d’exportation';

  @override
  String get exportEnhancedMovie => 'Exporter la vidéo améliorée';

  @override
  String get aboutTooltip => 'À propos d’Open Video Enhancer';

  @override
  String get language => 'Langue';

  @override
  String get languageSystemDefault => 'Langue du système';

  @override
  String exportFileName(String name) {
    return '$name amélioré';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Libre et open source sous licence MIT. Les outils inclus conservent leurs propres licences, répertoriées sous « $viewLicenses ».';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Créé par $author';
  }

  @override
  String get aboutWebsite => 'Site web';

  @override
  String get aboutSourceCode => 'Code source';

  @override
  String get welcomeTitle => 'Déposez une vidéo ici';

  @override
  String get welcomeDescription =>
      'Toute vidéo, d’un transfert de film ou de VHS à un enregistrement de téléphone, est nettoyée sans perdre l’aspect de son support d’origine.';

  @override
  String get toolsTitle => 'ffmpeg est nécessaire';

  @override
  String get toolsBundledFailed =>
      'Le ffmpeg fourni avec Open Video Enhancer n’a pas pu démarrer sur cet ordinateur. Vous pouvez installer votre propre copie à la place.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer fait son travail avec ffmpeg, un outil vidéo libre et open source. Installez une version qui inclut libvidstab, par exemple depuis ffmpeg.org, et choisissez le dossier où elle se trouve.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer fait son travail avec ffmpeg, un outil vidéo libre et open source. Installez la version complète avec Homebrew en exécutant ceci dans Terminal :';

  @override
  String get toolsPlainFormula =>
      'La formule ffmpeg de base fonctionne aussi, avec une stabilisation plus simple.';

  @override
  String get toolsCheckAgain => 'Vérifier à nouveau';

  @override
  String get toolsChooseFolder => 'Choisir le dossier de ffmpeg';

  @override
  String get navEnhance => 'Améliorer';

  @override
  String get navQueue => 'File d’attente';

  @override
  String get sectionCleanup => 'Nettoyage';

  @override
  String get sectionStabilize => 'Stabilisation';

  @override
  String get sectionCharacter => 'Caractère';

  @override
  String get sectionDetail => 'Détail';

  @override
  String get sectionColor => 'Couleur';

  @override
  String get sectionFrame => 'Cadre';

  @override
  String get sectionSound => 'Son';

  @override
  String get sectionExportFormat => 'Format d’exportation';

  @override
  String get sectionFilter => 'Filtre';

  @override
  String get noiseLabel => 'Bruit';

  @override
  String get noiseHelp => 'Supprime le bruit qui change d’une image à l’autre.';

  @override
  String get noiseMethodLabel => 'Méthode anti-bruit';

  @override
  String get noiseMethodHelp =>
      'Rapide lisse chaque image vers la précédente. Équilibré ne fait la moyenne que des pixels immobiles. Optimal ajoute une passe plus lente qui cherche des zones semblables dans chaque image. Compensation de mouvement suit le mouvement d’une image à l’autre, ce qui supprime beaucoup plus de grain sans baver.';

  @override
  String get motionUnavailableNote =>
      'La réduction du bruit avec compensation de mouvement nécessite le VapourSynth fourni avec l’app, qui sur macOS demande macOS 15 ou une version ultérieure. Optimal est utilisé à la place.';

  @override
  String get colorNoiseLabel => 'Bruit de couleur';

  @override
  String get colorNoiseHelp =>
      'Lisse les taches et bavures colorées sans toucher aux détails de luminosité.';

  @override
  String get compressionBlocksLabel => 'Blocs de compression';

  @override
  String get compressionBlocksHelp =>
      'Adoucit les bords de blocs laissés par un transfert à faible débit.';

  @override
  String get dustLabel => 'Poussières et rayures';

  @override
  String get dustHelp =>
      'Répare les taches qui n’apparaissent que sur une seule image. Peut aussi supprimer de petits détails qui bougent vite.';

  @override
  String get flickerLabel => 'Scintillement';

  @override
  String get flickerHelp =>
      'Égalise la luminosité qui varie d’une image à l’autre.';

  @override
  String get flickerDetail => 'Égaliser la luminosité';

  @override
  String get steadinessLabel => 'Stabilité';

  @override
  String get steadinessHelp =>
      'Atténue les tremblements de la caméra, ce qui aide aussi la réduction du bruit.';

  @override
  String get movingEdgesLabel => 'Bords mobiles';

  @override
  String get movingEdgesHelp =>
      'Zoomer masque les bords dont l’image stabilisée s’éloigne. Remplir y répète l’image et Laisser en noir les montre.';

  @override
  String get deshakeNote =>
      'Une stabilisation plus simple est utilisée. Utilisez un ffmpeg avec libvidstab, comme ffmpeg-full de Homebrew, pour la méthode en deux passes, plus stable.';

  @override
  String get keepTextureLabel => 'Garder la texture';

  @override
  String get keepTextureHelp =>
      'Réintègre une partie du grain et du bruit d’origine pour que l’image ne prenne pas un aspect cireux.';

  @override
  String get addGrainLabel => 'Ajouter du grain';

  @override
  String get addGrainHelp =>
      'Applique un grain fin, comme celui d’un film, sur l’image finale.';

  @override
  String get cadenceLabel => 'Cadence d’origine';

  @override
  String get cadenceHelp =>
      'Retire les images répétées pour que le mouvement suive la cadence à laquelle la vidéo a été enregistrée.';

  @override
  String get cadenceNone => 'Aucune image répétée trouvée';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Une image sur $cycle est répétée',
      one: 'Une image sur $cycle est répétée',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Tourné à';

  @override
  String get recordedAtHelp =>
      'La cadence à laquelle le film a été tourné, souvent 16 ou 18 en 8 mm. Un film numérisé à une cadence plus élevée défile trop vite ; ce réglage ramène l\'image et le son à la vitesse de l\'enregistrement.';

  @override
  String recordedAtRate(int rate) {
    return '$rate images par seconde';
  }

  @override
  String get heightLabel => 'Hauteur';

  @override
  String get heightHelp =>
      'La hauteur de la vidéo exportée. La largeur découle des proportions de l’image.';

  @override
  String get learnedUpscalingLabel => 'Agrandissement IA';

  @override
  String get learnedUpscalingHelp =>
      'Un réseau neuronal redessine les détails fins, comme les yeux, les cheveux et les contours, pendant l’agrandissement de l’image, mélangé à l’agrandissement ordinaire selon cette valeur. C’est lent, environ quatre fois la durée de la vidéo ou plus. Idéal autour de 50.';

  @override
  String get upscalingNoGpuNote =>
      'L’agrandissement IA n’a pas pu s’exécuter sur le processeur graphique de cet ordinateur, l’agrandissement ordinaire est donc utilisé.';

  @override
  String get upscalingMissingNote =>
      'L’agrandissement IA nécessite le Real-ESRGAN fourni avec l’app, l’agrandissement ordinaire est donc utilisé.';

  @override
  String get upscalingNoEnlargementNote =>
      'La hauteur choisie n’agrandit pas l’image, l’agrandissement IA n’a donc aucun effet. Choisissez une hauteur plus grande.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Prend environ $duration pour toute la vidéo, $frames images à environ $rate images par seconde.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Prend environ $duration pour la partie sélectionnée, $frames images à environ $rate images par seconde.';
  }

  @override
  String get clarityLabel => 'Clarté';

  @override
  String get clarityHelp => 'Augmente le contraste entre les zones voisines.';

  @override
  String get sharpenLabel => 'Netteté';

  @override
  String get sharpenHelp =>
      'Accentue les contours fins après la mise à l’échelle.';

  @override
  String get restoreColorsLabel => 'Restaurer les couleurs';

  @override
  String get restoreColorsHelp =>
      'Mesure chaque plan, supprime sa dominante de couleur et restaure sa gamme de tons, pour les films délavés ou teintés.';

  @override
  String get whiteBalanceLabel => 'Balance des blancs';

  @override
  String get whiteBalanceHelp =>
      'Ramène une dominante de couleur vers le neutre, scène par scène.';

  @override
  String get levelsLabel => 'Niveaux';

  @override
  String get levelsHelp => 'Étire à nouveau les noirs et les blancs délavés.';

  @override
  String get warmthLabel => 'Chaleur';

  @override
  String get brightnessLabel => 'Luminosité';

  @override
  String get contrastLabel => 'Contraste';

  @override
  String get saturationLabel => 'Saturation';

  @override
  String get midtonesLabel => 'Tons moyens';

  @override
  String get midtonesHelp =>
      'Éclaircit ou assombrit le milieu de la plage de luminosité.';

  @override
  String get blackBordersLabel => 'Bandes noires';

  @override
  String get blackBordersHelp => 'Recadre sur la zone qui contient l’image.';

  @override
  String get blackBordersNone => 'Aucune bande trouvée';

  @override
  String blackBordersFound(int width, int height) {
    return 'L’image fait $width x $height';
  }

  @override
  String get rotateLabel => 'Rotation';

  @override
  String get rotateHelp =>
      'Tourne une image filmée ou numérisée dans le mauvais sens. Les bandes noires et les rognages suivent l\'image tournée.';

  @override
  String get rotateNone => 'Aucune';

  @override
  String get rotateClockwise => '90° dans le sens horaire';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° dans le sens antihoraire';

  @override
  String get mirrorLabel => 'Miroir';

  @override
  String get mirrorHelp =>
      'Retourne l\'image de gauche à droite, pour un film numérisé du mauvais côté.';

  @override
  String get mirrorDetail => 'Inverser gauche et droite';

  @override
  String get aspectLabel => 'Forme';

  @override
  String get aspectHelp =>
      'La forme dans laquelle l\'image entière est affichée. Changez-la quand les gens paraissent trop minces ou trop larges, comme sur un DV ou un DVD en 16:9 marqué 4:3.';

  @override
  String get asStored => 'Tel qu’enregistré';

  @override
  String get trimTopLabel => 'Rogner en haut';

  @override
  String get trimBottomLabel => 'Rogner en bas';

  @override
  String get trimBottomHelp =>
      'Masque la ligne qui scintille en bas d’une cassette ou le bord de l’image suivante d’un film.';

  @override
  String get trimLeftLabel => 'Rogner à gauche';

  @override
  String get trimRightLabel => 'Rogner à droite';

  @override
  String get deinterlaceLabel => 'Désentrelacer';

  @override
  String get deinterlaceHelp =>
      'Transforme les deux trames d’une vidéo entrelacée en images complètes, ce qui préserve la fluidité de la vidéo.';

  @override
  String get deinterlaceAutomaticOn => 'Automatique (activé)';

  @override
  String get deinterlaceAutomaticOff => 'Automatique (désactivé)';

  @override
  String get formatLabel => 'Format';

  @override
  String get qualityLabel => 'Qualité';

  @override
  String get qualityHelp =>
      'Une qualité plus élevée garde plus de grain et produit des fichiers plus lourds.';

  @override
  String get encodingLabel => 'Encodage';

  @override
  String get filterLabel => 'Filtre';

  @override
  String get filterHelp =>
      'Donne un style à l’image finale. Il est appliqué après tous les autres réglages et apparaît dans l’aperçu.';

  @override
  String get filterStrengthLabel => 'Intensité';

  @override
  String get filterStrengthHelp =>
      'L’intensité avec laquelle le filtre est appliqué.';

  @override
  String get lutNoFile => 'Aucun fichier choisi.';

  @override
  String get lutChooseFile => 'Choisir un fichier';

  @override
  String get lutChangeFile => 'Changer de fichier';

  @override
  String get soundNone =>
      'Cette vidéo n’a pas de son, il n’y a donc rien à nettoyer.';

  @override
  String get channelsLabel => 'Canaux';

  @override
  String get channelsHelp =>
      'Utilise un seul canal des deux côtés quand l\'autre est muet, ronfle ou crépite, ou mélange les deux en un.';

  @override
  String get channelsAsRecorded => 'Tel qu’enregistré';

  @override
  String get channelsLeft => 'Gauche seulement';

  @override
  String get channelsRight => 'Droite seulement';

  @override
  String get channelsMix => 'Mélanger les deux';

  @override
  String get rumbleLabel => 'Grondement';

  @override
  String get rumbleHelp =>
      'Supprime le grondement grave du vent, des manipulations et des moteurs.';

  @override
  String get rumbleDetail => 'Supprimer le grondement';

  @override
  String get humLabel => 'Ronflement secteur';

  @override
  String get humHelp =>
      'Supprime le ronflement du réseau électrique et ses harmoniques. Automatique détecte un ronflement de 50 Hz ou 60 Hz dans les pauses.';

  @override
  String get hissLabel => 'Souffle';

  @override
  String get hissHelp =>
      'Réduit le souffle constant de la bande, tel qu’on l’entend dans son passage le plus calme. Des valeurs élevées peuvent rendre les voix grêles.';

  @override
  String get whistleLabel => 'Sifflement';

  @override
  String get whistleHelp =>
      'Supprime le sifflement aigu que les lignes d’image d’un caméscope ou d’un téléviseur laissent passer dans le son.';

  @override
  String get whistleDetail => 'Supprimer le sifflement';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Supprimer le sifflement à $frequency Hz';
  }

  @override
  String get pausesLabel => 'Pauses';

  @override
  String get pausesHelp =>
      'Atténue le bruit qui reste entre les mots et les sons.';

  @override
  String get pausesDetail => 'Atténuer les pauses';

  @override
  String get loudnessLabel => 'Volume';

  @override
  String get loudnessHelp =>
      'Harmoniser amène la vidéo à un volume standard avec un gain fixe et garde l’écart entre les passages calmes et forts. Égaliser remonte aussi les passages calmes et baisse les passages forts.';

  @override
  String get soundMeasuring => 'Mesure du bruit et du ronflement du son.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Bruit de fond de $floor dB, aucun ronflement trouvé.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Bruit de fond de $floor dB, ronflement à $frequency Hz trouvé.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Le son n’a pas pu être mesuré, la réduction du souffle suppose donc un bruit de fond de $floor dB.';
  }

  @override
  String get presets => 'Préréglages';

  @override
  String get enhancement => 'Amélioration';

  @override
  String get choosePreset => 'Choisir un préréglage';

  @override
  String get presetSuggested => 'Suggéré';

  @override
  String presetSuggestedFor(String reason) {
    return 'Suggéré pour cette vidéo. $reason';
  }

  @override
  String get adjustedByHand => 'Réglé à la main';

  @override
  String get withFilter => 'Avec un filtre';

  @override
  String get backToPreset => 'Revenir au préréglage';

  @override
  String get savePreset => 'Enregistrer le préréglage';

  @override
  String get deletePreset => 'Supprimer le préréglage';

  @override
  String deletePresetQuestion(String name) {
    return 'Supprimer le préréglage « $name » ?';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get save => 'Enregistrer';

  @override
  String get overwrite => 'Remplacer';

  @override
  String get presetName => 'Nom';

  @override
  String get presetBuiltInError =>
      'Les préréglages intégrés ne peuvent pas être remplacés.';

  @override
  String presetOverwrites(String name) {
    return 'Remplace votre préréglage « $name ».';
  }

  @override
  String get mediumFilm => 'Film 8 mm';

  @override
  String get mediumFilm16 => 'Film 16 mm';

  @override
  String get mediumVideo8 => 'Video8 et Hi8';

  @override
  String get mediumDigitalCamera => 'Ancien appareil numérique';

  @override
  String get mediumRecent => 'Téléphone ou caméra récente';

  @override
  String get strengthGentle => 'Douce';

  @override
  String get strengthBalanced => 'Équilibrée';

  @override
  String get strengthStrong => 'Forte';

  @override
  String get denoiseFast => 'Rapide';

  @override
  String get denoiseBalanced => 'Équilibré';

  @override
  String get denoiseBest => 'Optimal';

  @override
  String get denoiseMotion => 'Compensation de mouvement';

  @override
  String get deinterlaceAutomatic => 'Automatique';

  @override
  String get deinterlaceAlways => 'Toujours';

  @override
  String get deinterlaceNever => 'Jamais';

  @override
  String get edgesZoom => 'Zoomer';

  @override
  String get edgesFill => 'Remplir';

  @override
  String get edgesBlack => 'Laisser en noir';

  @override
  String get humOff => 'Désactivé';

  @override
  String get humAutomatic => 'Automatique';

  @override
  String get loudnessOff => 'Désactivé';

  @override
  String get loudnessMatch => 'Harmoniser';

  @override
  String get loudnessEvenOut => 'Égaliser';

  @override
  String get heightOriginal => 'Originale';

  @override
  String codecHardware(String codec) {
    return '$codec (matériel)';
  }

  @override
  String get speedFast => 'Rapide';

  @override
  String get speedBalanced => 'Équilibré';

  @override
  String get speedSmallest => 'Fichier le plus léger';

  @override
  String get lookGroupWarm => 'Chauds';

  @override
  String get lookGroupCool => 'Froids';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Pellicule';

  @override
  String get lookGroupBlackAndWhite => 'Noir et blanc';

  @override
  String get lookGroupCinematic => 'Cinéma';

  @override
  String get lookGroupVivid => 'Éclatants';

  @override
  String get lookGroupCustom => 'Personnalisé';

  @override
  String get lookNone => 'Aucun';

  @override
  String get lookGoldenHour => 'Heure dorée';

  @override
  String get lookSepia => 'Sépia';

  @override
  String get lookSunset => 'Coucher de soleil';

  @override
  String get lookNordic => 'Nordique';

  @override
  String get lookMoonlight => 'Clair de lune';

  @override
  String get lookArctic => 'Arctique';

  @override
  String get lookFaded => 'Délavé';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Années 70';

  @override
  String get lookInstant => 'Photo instantanée';

  @override
  String get lookSlideFilm => 'Diapositive';

  @override
  String get lookNegativeFilm => 'Négatif';

  @override
  String get lookCrossProcessed => 'Traitement croisé';

  @override
  String get lookNeutral => 'Neutre';

  @override
  String get lookHighContrast => 'Contraste élevé';

  @override
  String get lookSilvery => 'Argenté';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Percutant';

  @override
  String get lookCustom => 'Votre propre fichier LUT';

  @override
  String get progressAnalyzing => 'Analyse du mouvement de la caméra';

  @override
  String get progressMeasuringColors => 'Mesure des couleurs';

  @override
  String get progressPreparing => 'Préparation des images';

  @override
  String get progressEnhancing => 'Amélioration';

  @override
  String get progressPreview => 'Rendu de l’aperçu';

  @override
  String get progressUpscaling => 'Agrandissement';

  @override
  String get measuringMovie => 'Analyse de la vidéo';

  @override
  String get renderingFirstPreview => 'Rendu du premier aperçu';

  @override
  String get loadingClip => 'Chargement du clip';

  @override
  String get renderingPreviewClip => 'Rendu du clip d’aperçu';

  @override
  String get play => 'Lire';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Reprendre';

  @override
  String get close => 'Fermer';

  @override
  String get original => 'Original';

  @override
  String get enhanced => 'Amélioré';

  @override
  String playPreview(int seconds) {
    return 'Lire un aperçu de $seconds secondes';
  }

  @override
  String get backToStillFrame => 'Revenir à l’image fixe';

  @override
  String get exportingWholeMovie => 'Exportation de la vidéo entière';

  @override
  String exportingRange(String start, String end) {
    return 'Exportation de $start à $end';
  }

  @override
  String get startHere => 'Début ici';

  @override
  String get endHere => 'Fin ici';

  @override
  String get exportWholeMovie => 'Exporter la vidéo entière';

  @override
  String get exportQueue => 'File d’exportation';

  @override
  String get exportQueueHelp =>
      'Les exportations s’exécutent une par une en partant du haut. Faites-les glisser pour changer l’ordre.';

  @override
  String get clearFinished => 'Effacer les terminées';

  @override
  String queueFromInto(String source, String folder) {
    return 'De $source vers $folder';
  }

  @override
  String get cancelAndRemove => 'Annuler et retirer';

  @override
  String get remove => 'Retirer';

  @override
  String timeLeft(String time) {
    return 'Reste $time';
  }

  @override
  String get queueStarting => 'Démarrage';

  @override
  String queueWaiting(int place, String duration) {
    return 'En attente, position $place dans la file, $duration de vidéo';
  }

  @override
  String get statusPaused => 'En pause';

  @override
  String get statusDone => 'Terminé';

  @override
  String get statusFailed => 'Échec';

  @override
  String exportingFile(String file) {
    return 'Exportation de $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Exportation de $file en arrière-plan';
  }

  @override
  String pausedFile(String file) {
    return '$file en pause';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file en pause en arrière-plan';
  }

  @override
  String get openAnotherMeanwhile =>
      'Vous pouvez ouvrir une autre vidéo en attendant';

  @override
  String framesPerSecond(String rate) {
    return '$rate images par seconde';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count dans la file',
      one: 'Encore 1 dans la file',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Enregistré : $path';
  }

  @override
  String get revealInFinder => 'Afficher dans le Finder';

  @override
  String get revealInExplorer => 'Afficher dans l’Explorateur de fichiers';

  @override
  String get revealInFolder => 'Afficher dans le dossier';

  @override
  String updateAvailable(String version) {
    return 'La version $version d’Open Video Enhancer est disponible.';
  }

  @override
  String get download => 'Télécharger';

  @override
  String get fileTypeMovies => 'Vidéos';

  @override
  String get fileTypeLuts => 'LUT 3D';

  @override
  String errorExportFailed(String file) {
    return 'L’exportation de $file a échoué.';
  }

  @override
  String errorOpen(String file) {
    return 'Impossible d’ouvrir $file.';
  }

  @override
  String errorLut(String file) {
    return 'Impossible d’utiliser $file comme filtre.';
  }

  @override
  String get errorMeasure => 'Impossible de mesurer la partie sélectionnée.';

  @override
  String get errorPreviewClip =>
      'Impossible de faire le rendu du clip d’aperçu.';

  @override
  String get errorPreview => 'Impossible de faire le rendu de l’aperçu.';

  @override
  String get errorOverwriteOriginal =>
      'Choisissez un autre nom. La vidéo d’origine n’est jamais remplacée.';

  @override
  String errorQueueCollision(String file) {
    return 'Une autre exportation de la file écrit déjà dans $file. Choisissez un autre nom.';
  }

  @override
  String get reasonDv => 'Le fichier contient de la vidéo DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Muet à $rate images par seconde, comme un film numérisé.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Tourne à $rate images par seconde, comme un film sonore.';
  }

  @override
  String get reasonHeadSwitching =>
      'Les lignes du bas se déchirent comme lors de la commutation des têtes d’une cassette vidéo.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Une petite image à $rate images par seconde, comme celle d’un ancien appareil numérique.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Une petite image enregistrée en $codec, comme celle d’un ancien appareil numérique.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Les couleurs sont aussi bruitées que celles d’une cassette vidéo analogique.';

  @override
  String get reasonDvd =>
      'Le fichier contient de la vidéo MPEG-2, comme un DVD.';

  @override
  String reasonSharp(int height) {
    return 'Une image nette de $height lignes sans trace de bande.';
  }

  @override
  String get reasonStandardDefinition =>
      'Une image en définition standard, qui provient le plus souvent d’une VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Une image en définition standard sans trace de bande, comme le DV.';

  @override
  String get durationUnderMinute => 'moins d’une minute';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count heures',
      one: '1 heure',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
