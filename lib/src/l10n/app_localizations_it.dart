// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get openMovie => 'Apri video';

  @override
  String get undoTooltip => 'Annulla';

  @override
  String get redoTooltip => 'Ripeti';

  @override
  String get openAnotherMovie => 'Apri un altro video';

  @override
  String get openAnotherMovieTooltip =>
      'L\'esportazione continua mentre apri e configuri un altro video';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate fotogrammi al secondo';
  }

  @override
  String get addToExportQueue => 'Aggiungi alla coda di esportazione';

  @override
  String get exportEnhancedMovie => 'Esporta video migliorato';

  @override
  String get aboutTooltip => 'Informazioni su Open Video Enhancer';

  @override
  String get language => 'Lingua';

  @override
  String get languageSystemDefault => 'Predefinita di sistema';

  @override
  String exportFileName(String name) {
    return '$name migliorato';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Libero e open source con licenza MIT. Gli strumenti inclusi mantengono le proprie licenze, elencate in \"$viewLicenses\".';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Creato da $author';
  }

  @override
  String get aboutWebsite => 'Sito web';

  @override
  String get aboutSourceCode => 'Codice sorgente';

  @override
  String get welcomeTitle => 'Trascina qui un video';

  @override
  String get welcomeDescription =>
      'Qualsiasi video, da un riversamento di pellicola o VHS a una registrazione col telefono, viene ripulito senza perdere l\'aspetto del supporto originale.';

  @override
  String get toolsTitle => 'Serve ffmpeg';

  @override
  String get toolsBundledFailed =>
      'Il ffmpeg incluso in Open Video Enhancer non si è avviato su questo computer. Puoi installare una tua copia al suo posto.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer lavora con ffmpeg, uno strumento video libero e open source. Installa una versione che includa libvidstab, per esempio da ffmpeg.org, e scegli la cartella in cui si trova.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer lavora con ffmpeg, uno strumento video libero e open source. Installa la versione completa con Homebrew eseguendo questo comando in Terminale:';

  @override
  String get toolsPlainFormula =>
      'Funziona anche la formula ffmpeg base, con una stabilizzazione più semplice.';

  @override
  String get toolsCheckAgain => 'Controlla di nuovo';

  @override
  String get toolsChooseFolder => 'Scegli la cartella di ffmpeg';

  @override
  String get navEnhance => 'Migliora';

  @override
  String get navQueue => 'Coda';

  @override
  String get sectionCleanup => 'Pulizia';

  @override
  String get sectionStabilize => 'Stabilizzazione';

  @override
  String get sectionCharacter => 'Carattere';

  @override
  String get sectionDetail => 'Dettaglio';

  @override
  String get sectionColor => 'Colore';

  @override
  String get sectionFrame => 'Inquadratura';

  @override
  String get sectionSound => 'Audio';

  @override
  String get sectionExportFormat => 'Formato di esportazione';

  @override
  String get sectionFilter => 'Filtro';

  @override
  String get noiseLabel => 'Rumore';

  @override
  String get noiseHelp =>
      'Rimuove il rumore che cambia da un fotogramma all\'altro.';

  @override
  String get noiseMethodLabel => 'Metodo antirumore';

  @override
  String get noiseMethodHelp =>
      'Veloce leviga ogni fotogramma verso quello precedente. Bilanciato fa la media solo dei pixel che restano fermi. Ottimale aggiunge un passaggio più lento che cerca zone simili all\'interno di ogni fotogramma. Compensazione del movimento segue il movimento da un fotogramma all\'altro, così rimuove molta più grana senza sbavature.';

  @override
  String get motionUnavailableNote =>
      'La riduzione del rumore con compensazione del movimento richiede il VapourSynth incluso nell\'app, che su macOS richiede macOS 15 o versioni successive. Al suo posto viene usato Ottimale.';

  @override
  String get colorNoiseLabel => 'Rumore cromatico';

  @override
  String get colorNoiseHelp =>
      'Leviga puntini e sbavature colorate senza toccare il dettaglio della luminosità.';

  @override
  String get compressionBlocksLabel => 'Blocchi di compressione';

  @override
  String get compressionBlocksHelp =>
      'Ammorbidisce i bordi dei blocchi lasciati da un riversamento a basso bitrate.';

  @override
  String get dustLabel => 'Polvere e graffi';

  @override
  String get dustHelp =>
      'Ripara i puntini che compaiono in un solo fotogramma. Può rimuovere anche piccoli dettagli che si muovono velocemente.';

  @override
  String get flickerLabel => 'Sfarfallio';

  @override
  String get flickerHelp =>
      'Uniforma la luminosità che pulsa da un fotogramma all\'altro.';

  @override
  String get flickerDetail => 'Uniforma la luminosità';

  @override
  String get steadinessLabel => 'Stabilità';

  @override
  String get steadinessHelp =>
      'Attenua il tremolio della videocamera, il che aiuta anche la riduzione del rumore.';

  @override
  String get movingEdgesLabel => 'Bordi mobili';

  @override
  String get movingEdgesHelp =>
      'Ingrandisci nasconde i bordi da cui l\'immagine stabilizzata si allontana. Riempi ripete lì l\'immagine e Lascia nero li mostra.';

  @override
  String get deshakeNote =>
      'È in uso una stabilizzazione più semplice. Usa un ffmpeg con libvidstab, come ffmpeg-full di Homebrew, per il metodo a due passaggi, più stabile.';

  @override
  String get keepTextureLabel => 'Mantieni texture';

  @override
  String get keepTextureHelp =>
      'Rimescola parte della grana e del rumore originali, così l\'immagine non diventa cerosa.';

  @override
  String get addGrainLabel => 'Aggiungi grana';

  @override
  String get addGrainHelp =>
      'Applica una grana fine, simile a quella della pellicola, sull\'immagine finale.';

  @override
  String get cadenceLabel => 'Cadenza originale';

  @override
  String get cadenceHelp =>
      'Elimina i fotogrammi ripetuti, così il movimento scorre alla frequenza con cui è stato registrato il video.';

  @override
  String get cadenceNone => 'Nessun fotogramma ripetuto';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Un fotogramma ogni $cycle è ripetuto',
      one: 'Un fotogramma ogni $cycle è ripetuto',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Girato a';

  @override
  String get recordedAtHelp =>
      'La cadenza con cui è stata girata la pellicola, spesso 16 o 18 per l\'8 mm. Una pellicola digitalizzata a una cadenza più alta scorre troppo veloce; questo riporta immagine e audio alla velocità con cui sono stati registrati.';

  @override
  String recordedAtRate(int rate) {
    return '$rate fotogrammi al secondo';
  }

  @override
  String get heightLabel => 'Altezza';

  @override
  String get heightHelp =>
      'L\'altezza del video esportato. La larghezza segue dalle proporzioni dell\'immagine.';

  @override
  String get learnedUpscalingLabel => 'Upscaling con IA';

  @override
  String get learnedUpscalingHelp =>
      'Una rete neurale ridisegna i dettagli fini, come occhi, capelli e contorni, mentre l\'immagine viene ingrandita, e si mescola all\'ingrandimento normale in questa misura. È lento: circa quattro volte la durata del video o più. Ideale intorno a 50.';

  @override
  String get upscalingNoGpuNote =>
      'L\'upscaling con IA non è riuscito a funzionare sul processore grafico di questo computer, quindi viene usato l\'ingrandimento normale.';

  @override
  String get upscalingMissingNote =>
      'L\'upscaling con IA richiede il Real-ESRGAN incluso nell\'app, quindi viene usato l\'ingrandimento normale.';

  @override
  String get upscalingNoEnlargementNote =>
      'L\'altezza scelta non ingrandisce l\'immagine, quindi l\'upscaling con IA non ha effetto. Scegli un\'altezza maggiore.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Richiede circa $duration per tutto il video, $frames fotogrammi a circa $rate fotogrammi al secondo.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Richiede circa $duration per la parte selezionata, $frames fotogrammi a circa $rate fotogrammi al secondo.';
  }

  @override
  String get clarityLabel => 'Chiarezza';

  @override
  String get clarityHelp => 'Aumenta il contrasto tra zone vicine.';

  @override
  String get sharpenLabel => 'Nitidezza';

  @override
  String get sharpenHelp =>
      'Rende più nitidi i contorni fini dopo il ridimensionamento.';

  @override
  String get restoreColorsLabel => 'Ripristina colori';

  @override
  String get restoreColorsHelp =>
      'Misura ogni inquadratura, ne rimuove la dominante di colore e ne ripristina la gamma tonale, per pellicole sbiadite o virate.';

  @override
  String get whiteBalanceLabel => 'Bilanciamento del bianco';

  @override
  String get whiteBalanceHelp =>
      'Riporta una dominante di colore verso il neutro, scena per scena.';

  @override
  String get levelsLabel => 'Livelli';

  @override
  String get levelsHelp => 'Riespande neri e bianchi sbiaditi.';

  @override
  String get warmthLabel => 'Calore';

  @override
  String get brightnessLabel => 'Luminosità';

  @override
  String get contrastLabel => 'Contrasto';

  @override
  String get saturationLabel => 'Saturazione';

  @override
  String get midtonesLabel => 'Mezzitoni';

  @override
  String get midtonesHelp =>
      'Alza o abbassa la parte centrale della gamma di luminosità.';

  @override
  String get blackBordersLabel => 'Bordi neri';

  @override
  String get blackBordersHelp => 'Ritaglia l\'area che contiene l\'immagine.';

  @override
  String get blackBordersNone => 'Nessun bordo trovato';

  @override
  String blackBordersFound(int width, int height) {
    return 'L\'immagine è $width x $height';
  }

  @override
  String get rotateLabel => 'Ruota';

  @override
  String get rotateHelp =>
      'Ruota un\'immagine filmata o digitalizzata nel verso sbagliato. I bordi neri e le rifilature seguono l\'immagine ruotata.';

  @override
  String get rotateNone => 'Nessuna';

  @override
  String get rotateClockwise => '90° in senso orario';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° in senso antiorario';

  @override
  String get mirrorLabel => 'Specchia';

  @override
  String get mirrorHelp =>
      'Capovolge l\'immagine da sinistra a destra, per una pellicola digitalizzata dal lato sbagliato.';

  @override
  String get mirrorDetail => 'Scambia sinistra e destra';

  @override
  String get aspectLabel => 'Forma';

  @override
  String get aspectHelp =>
      'La forma in cui viene mostrato l\'intero fotogramma. Cambiala quando le persone sembrano troppo magre o troppo larghe, come nei DV e DVD widescreen contrassegnati come 4:3.';

  @override
  String get asStored => 'Come salvato';

  @override
  String get trimTopLabel => 'Rifila sopra';

  @override
  String get trimBottomLabel => 'Rifila sotto';

  @override
  String get trimBottomHelp =>
      'Nasconde la riga che sfarfalla in fondo a un nastro o il bordo del fotogramma successivo della pellicola.';

  @override
  String get trimLeftLabel => 'Rifila a sinistra';

  @override
  String get trimRightLabel => 'Rifila a destra';

  @override
  String get deinterlaceLabel => 'Deinterlacciamento';

  @override
  String get deinterlaceHelp =>
      'Trasforma i due semiquadri del video interlacciato in fotogrammi interi, mantenendo la fluidità del video.';

  @override
  String get deinterlaceAutomaticOn => 'Automatico (attivo)';

  @override
  String get deinterlaceAutomaticOff => 'Automatico (disattivo)';

  @override
  String get formatLabel => 'Formato';

  @override
  String get qualityLabel => 'Qualità';

  @override
  String get qualityHelp =>
      'Una qualità più alta mantiene più grana e crea file più grandi.';

  @override
  String get encodingLabel => 'Codifica';

  @override
  String get filterLabel => 'Filtro';

  @override
  String get filterHelp =>
      'Dà uno stile all\'immagine finale. Viene applicato dopo tutte le altre impostazioni e si vede nell\'anteprima.';

  @override
  String get filterStrengthLabel => 'Intensità';

  @override
  String get filterStrengthHelp =>
      'Quanto intensamente viene applicato il filtro.';

  @override
  String get lutNoFile => 'Nessun file scelto.';

  @override
  String get lutChooseFile => 'Scegli file';

  @override
  String get lutChangeFile => 'Cambia file';

  @override
  String get soundNone =>
      'Questo video non ha audio, quindi non c\'è nulla da pulire.';

  @override
  String get channelsLabel => 'Canali';

  @override
  String get channelsHelp =>
      'Usa un canale su entrambi i lati quando l\'altro è muto, ronza o crepita, oppure li mescola in uno.';

  @override
  String get channelsAsRecorded => 'Come registrato';

  @override
  String get channelsLeft => 'Solo sinistro';

  @override
  String get channelsRight => 'Solo destro';

  @override
  String get channelsMix => 'Mescola entrambi';

  @override
  String get rumbleLabel => 'Rombo';

  @override
  String get rumbleHelp =>
      'Rimuove il rombo profondo di vento, maneggiamento e motori.';

  @override
  String get rumbleDetail => 'Rimuovi il rombo';

  @override
  String get humLabel => 'Ronzio di rete';

  @override
  String get humHelp =>
      'Rimuove il ronzio della rete elettrica e le sue armoniche. Automatico rileva un ronzio a 50 Hz o 60 Hz nelle pause.';

  @override
  String get hissLabel => 'Fruscio';

  @override
  String get hissHelp =>
      'Riduce il fruscio costante del nastro, come si sente nel tratto più silenzioso. Valori alti possono rendere le voci sottili.';

  @override
  String get whistleLabel => 'Fischio di riga';

  @override
  String get whistleHelp =>
      'Rimuove il fischio acuto che le righe dell\'immagine di una videocamera o di un televisore trasmettono all\'audio.';

  @override
  String get whistleDetail => 'Rimuovi il fischio';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Rimuovi il fischio a $frequency Hz';
  }

  @override
  String get pausesLabel => 'Pause';

  @override
  String get pausesHelp => 'Abbassa il rumore che resta tra parole e suoni.';

  @override
  String get pausesDetail => 'Silenzia le pause';

  @override
  String get loudnessLabel => 'Volume';

  @override
  String get loudnessHelp =>
      'Adegua porta il video a un volume comune con un guadagno fisso e mantiene la differenza tra le parti piano e forti. Uniforma alza anche le parti piano e abbassa quelle forti.';

  @override
  String get soundMeasuring => 'Misurazione di rumore e ronzio dell\'audio.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Rumore di fondo $floor dB, nessun ronzio trovato.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Rumore di fondo $floor dB, ronzio a $frequency Hz trovato.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Non è stato possibile misurare l\'audio, quindi la riduzione del fruscio presuppone un rumore di fondo di $floor dB.';
  }

  @override
  String get presets => 'Preset';

  @override
  String get enhancement => 'Miglioramento';

  @override
  String get choosePreset => 'Scegli un preset';

  @override
  String get presetSuggested => 'Consigliato';

  @override
  String presetSuggestedFor(String reason) {
    return 'Consigliato per questo video. $reason';
  }

  @override
  String get adjustedByHand => 'Regolato a mano';

  @override
  String get withFilter => 'Con un filtro';

  @override
  String get backToPreset => 'Torna al preset';

  @override
  String get savePreset => 'Salva preset';

  @override
  String get deletePreset => 'Elimina preset';

  @override
  String deletePresetQuestion(String name) {
    return 'Eliminare il preset \"$name\"?';
  }

  @override
  String get cancel => 'Annulla';

  @override
  String get delete => 'Elimina';

  @override
  String get save => 'Salva';

  @override
  String get overwrite => 'Sovrascrivi';

  @override
  String get presetName => 'Nome';

  @override
  String get presetBuiltInError =>
      'I preset integrati non possono essere sovrascritti.';

  @override
  String presetOverwrites(String name) {
    return 'Sovrascrive il tuo preset \"$name\".';
  }

  @override
  String get mediumFilm => 'Pellicola 8 mm';

  @override
  String get mediumFilm16 => 'Pellicola 16 mm';

  @override
  String get mediumVideo8 => 'Video8 e Hi8';

  @override
  String get mediumDigitalCamera => 'Vecchia fotocamera digitale';

  @override
  String get mediumRecent => 'Telefono o fotocamera recente';

  @override
  String get strengthGentle => 'Delicato';

  @override
  String get strengthBalanced => 'Bilanciato';

  @override
  String get strengthStrong => 'Forte';

  @override
  String get denoiseFast => 'Veloce';

  @override
  String get denoiseBalanced => 'Bilanciato';

  @override
  String get denoiseBest => 'Ottimale';

  @override
  String get denoiseMotion => 'Compensazione del movimento';

  @override
  String get deinterlaceAutomatic => 'Automatico';

  @override
  String get deinterlaceAlways => 'Sempre';

  @override
  String get deinterlaceNever => 'Mai';

  @override
  String get edgesZoom => 'Ingrandisci';

  @override
  String get edgesFill => 'Riempi';

  @override
  String get edgesBlack => 'Lascia nero';

  @override
  String get humOff => 'Disattivato';

  @override
  String get humAutomatic => 'Automatico';

  @override
  String get loudnessOff => 'Disattivato';

  @override
  String get loudnessMatch => 'Adegua';

  @override
  String get loudnessEvenOut => 'Uniforma';

  @override
  String get heightOriginal => 'Originale';

  @override
  String codecHardware(String codec) {
    return '$codec (hardware)';
  }

  @override
  String get speedFast => 'Veloce';

  @override
  String get speedBalanced => 'Bilanciata';

  @override
  String get speedSmallest => 'File più piccolo';

  @override
  String get lookGroupWarm => 'Caldi';

  @override
  String get lookGroupCool => 'Freddi';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Pellicola';

  @override
  String get lookGroupBlackAndWhite => 'Bianco e nero';

  @override
  String get lookGroupCinematic => 'Cinematografici';

  @override
  String get lookGroupVivid => 'Vividi';

  @override
  String get lookGroupCustom => 'Personalizzato';

  @override
  String get lookNone => 'Nessuno';

  @override
  String get lookGoldenHour => 'Ora d\'oro';

  @override
  String get lookSepia => 'Seppia';

  @override
  String get lookSunset => 'Tramonto';

  @override
  String get lookNordic => 'Nordico';

  @override
  String get lookMoonlight => 'Chiaro di luna';

  @override
  String get lookArctic => 'Artico';

  @override
  String get lookFaded => 'Sbiadito';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Anni \'70';

  @override
  String get lookInstant => 'Foto istantanea';

  @override
  String get lookSlideFilm => 'Diapositiva';

  @override
  String get lookNegativeFilm => 'Negativo';

  @override
  String get lookCrossProcessed => 'Cross processing';

  @override
  String get lookNeutral => 'Neutro';

  @override
  String get lookHighContrast => 'Alto contrasto';

  @override
  String get lookSilvery => 'Argentato';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Incisivo';

  @override
  String get lookCustom => 'Il tuo file LUT';

  @override
  String get progressAnalyzing => 'Analisi del movimento della videocamera';

  @override
  String get progressMeasuringColors => 'Misurazione dei colori';

  @override
  String get progressPreparing => 'Preparazione dei fotogrammi';

  @override
  String get progressEnhancing => 'Miglioramento';

  @override
  String get progressPreview => 'Rendering dell\'anteprima';

  @override
  String get progressUpscaling => 'Upscaling';

  @override
  String get measuringMovie => 'Analisi del video';

  @override
  String get renderingFirstPreview => 'Rendering della prima anteprima';

  @override
  String get loadingClip => 'Caricamento della clip';

  @override
  String get renderingPreviewClip => 'Rendering della clip di anteprima';

  @override
  String get play => 'Riproduci';

  @override
  String get pause => 'Pausa';

  @override
  String get resume => 'Riprendi';

  @override
  String get close => 'Chiudi';

  @override
  String get original => 'Originale';

  @override
  String get enhanced => 'Migliorato';

  @override
  String playPreview(int seconds) {
    return 'Riproduci anteprima di $seconds secondi';
  }

  @override
  String get backToStillFrame => 'Torna al fermo immagine';

  @override
  String get exportingWholeMovie => 'Esportazione dell\'intero video';

  @override
  String exportingRange(String start, String end) {
    return 'Esportazione da $start a $end';
  }

  @override
  String get startHere => 'Inizia qui';

  @override
  String get endHere => 'Termina qui';

  @override
  String get exportWholeMovie => 'Esporta l\'intero video';

  @override
  String get exportQueue => 'Coda di esportazione';

  @override
  String get exportQueueHelp =>
      'Le esportazioni vengono eseguite una alla volta partendo dall\'alto. Trascinale per cambiarne l\'ordine.';

  @override
  String get clearFinished => 'Rimuovi completate';

  @override
  String queueFromInto(String source, String folder) {
    return 'Da $source in $folder';
  }

  @override
  String get cancelAndRemove => 'Annulla e rimuovi';

  @override
  String get remove => 'Rimuovi';

  @override
  String timeLeft(String time) {
    return '$time rimanenti';
  }

  @override
  String get queueStarting => 'Avvio';

  @override
  String queueWaiting(int place, String duration) {
    return 'In attesa, numero $place in coda, $duration di video';
  }

  @override
  String get statusPaused => 'In pausa';

  @override
  String get statusDone => 'Completato';

  @override
  String get statusFailed => 'Non riuscito';

  @override
  String exportingFile(String file) {
    return 'Esportazione di $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Esportazione di $file in background';
  }

  @override
  String pausedFile(String file) {
    return '$file in pausa';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file in pausa in background';
  }

  @override
  String get openAnotherMeanwhile => 'Nel frattempo puoi aprire un altro video';

  @override
  String framesPerSecond(String rate) {
    return '$rate fotogrammi al secondo';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ancora $count in coda',
      one: 'Ancora 1 in coda',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Salvato: $path';
  }

  @override
  String get revealInFinder => 'Mostra nel Finder';

  @override
  String get revealInExplorer => 'Mostra in Esplora file';

  @override
  String get revealInFolder => 'Mostra nella cartella';

  @override
  String updateAvailable(String version) {
    return 'È disponibile la versione $version di Open Video Enhancer.';
  }

  @override
  String get download => 'Scarica';

  @override
  String get fileTypeMovies => 'Video';

  @override
  String get fileTypeLuts => 'LUT 3D';

  @override
  String errorExportFailed(String file) {
    return 'L\'esportazione di $file non è riuscita.';
  }

  @override
  String errorOpen(String file) {
    return 'Impossibile aprire $file.';
  }

  @override
  String errorLut(String file) {
    return 'Impossibile usare $file come filtro.';
  }

  @override
  String get errorMeasure => 'Impossibile misurare la parte selezionata.';

  @override
  String get errorPreviewClip =>
      'Impossibile eseguire il rendering della clip di anteprima.';

  @override
  String get errorPreview =>
      'Impossibile eseguire il rendering dell\'anteprima.';

  @override
  String get errorOverwriteOriginal =>
      'Scegli un altro nome. Il video originale non viene mai sovrascritto.';

  @override
  String errorQueueCollision(String file) {
    return 'Un\'altra esportazione in coda scrive già su $file. Scegli un altro nome.';
  }

  @override
  String get reasonDv => 'Il file contiene video DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Muto a $rate fotogrammi al secondo, come una scansione di pellicola.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Scorre a $rate fotogrammi al secondo, come una pellicola sonora.';
  }

  @override
  String get reasonHeadSwitching =>
      'Le righe in basso si strappano come per la commutazione delle testine di un nastro video.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Un\'immagine piccola a $rate fotogrammi al secondo, come quella di una vecchia fotocamera digitale.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Un\'immagine piccola salvata in $codec, come quella di una vecchia fotocamera digitale.';
  }

  @override
  String get reasonTapeColorNoise =>
      'I colori sono rumorosi come quelli di un nastro video analogico.';

  @override
  String get reasonDvd => 'Il file contiene video MPEG-2, come un DVD.';

  @override
  String reasonSharp(int height) {
    return 'Un\'immagine nitida di $height righe senza segni di nastro.';
  }

  @override
  String get reasonStandardDefinition =>
      'Un\'immagine a definizione standard, che di solito proviene da VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Un\'immagine a definizione standard senza segni di nastro, come il DV.';

  @override
  String get durationUnderMinute => 'meno di un minuto';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ore',
      one: '1 ora',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours e $minutes';
  }
}
