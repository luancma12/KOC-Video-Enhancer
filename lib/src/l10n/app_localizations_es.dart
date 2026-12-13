// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get openMovie => 'Abrir video';

  @override
  String get undoTooltip => 'Deshacer';

  @override
  String get redoTooltip => 'Rehacer';

  @override
  String get openAnotherMovie => 'Abrir otro video';

  @override
  String get openAnotherMovieTooltip =>
      'La exportación sigue en curso mientras abres y configuras otro video';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate fotogramas por segundo';
  }

  @override
  String get addToExportQueue => 'Añadir a la cola de exportación';

  @override
  String get exportEnhancedMovie => 'Exportar video mejorado';

  @override
  String get aboutTooltip => 'Acerca de Open Video Enhancer';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystemDefault => 'Predeterminado del sistema';

  @override
  String exportFileName(String name) {
    return '$name mejorado';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Libre y de código abierto con la licencia MIT. Las herramientas incluidas conservan sus propias licencias, que se encuentran en \"$viewLicenses\".';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Creado por $author';
  }

  @override
  String get aboutWebsite => 'Sitio web';

  @override
  String get aboutSourceCode => 'Código fuente';

  @override
  String get welcomeTitle => 'Suelta un video aquí';

  @override
  String get welcomeDescription =>
      'Cualquier video, desde una digitalización de película o VHS hasta una grabación con el teléfono, se limpia sin perder el aspecto de su soporte original.';

  @override
  String get toolsTitle => 'Se necesita ffmpeg';

  @override
  String get toolsBundledFailed =>
      'El ffmpeg incluido con Open Video Enhancer no se pudo iniciar en este equipo. Puedes instalar tu propia copia en su lugar.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer hace su trabajo con ffmpeg, una herramienta de video libre y de código abierto. Instala una versión que incluya libvidstab, por ejemplo desde ffmpeg.org, y elige la carpeta donde se encuentra.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer hace su trabajo con ffmpeg, una herramienta de video libre y de código abierto. Instala la versión completa con Homebrew ejecutando esto en Terminal:';

  @override
  String get toolsPlainFormula =>
      'La fórmula ffmpeg normal también funciona, con una estabilización más sencilla.';

  @override
  String get toolsCheckAgain => 'Comprobar de nuevo';

  @override
  String get toolsChooseFolder => 'Elegir la carpeta de ffmpeg';

  @override
  String get navEnhance => 'Mejorar';

  @override
  String get navQueue => 'Cola';

  @override
  String get sectionCleanup => 'Limpieza';

  @override
  String get sectionStabilize => 'Estabilizar';

  @override
  String get sectionCharacter => 'Carácter';

  @override
  String get sectionDetail => 'Detalle';

  @override
  String get sectionColor => 'Color';

  @override
  String get sectionFrame => 'Encuadre';

  @override
  String get sectionSound => 'Sonido';

  @override
  String get sectionExportFormat => 'Formato de exportación';

  @override
  String get sectionFilter => 'Filtro';

  @override
  String get noiseLabel => 'Ruido';

  @override
  String get noiseHelp => 'Elimina el ruido que cambia de un fotograma a otro.';

  @override
  String get noiseMethodLabel => 'Método antirruido';

  @override
  String get noiseMethodHelp =>
      'Rápido suaviza cada fotograma hacia el anterior. Equilibrado solo promedia los píxeles que no se mueven. Óptimo añade una pasada más lenta que busca zonas parecidas dentro de cada fotograma. Compensación de movimiento sigue el movimiento de un fotograma a otro, por lo que elimina mucho más grano sin emborronar.';

  @override
  String get motionUnavailableNote =>
      'La reducción de ruido con compensación de movimiento necesita el VapourSynth incluido con la aplicación, que en macOS requiere macOS 15 o posterior. En su lugar se usa Óptimo.';

  @override
  String get colorNoiseLabel => 'Ruido de color';

  @override
  String get colorNoiseHelp =>
      'Suaviza las motas y manchas de color sin tocar el detalle de luminosidad.';

  @override
  String get compressionBlocksLabel => 'Bloques de compresión';

  @override
  String get compressionBlocksHelp =>
      'Suaviza los bordes de los bloques que deja una digitalización con poca tasa de bits.';

  @override
  String get dustLabel => 'Polvo y rayas';

  @override
  String get dustHelp =>
      'Repara las motas que aparecen en un solo fotograma. También puede eliminar detalles pequeños que se mueven rápido.';

  @override
  String get flickerLabel => 'Parpadeo';

  @override
  String get flickerHelp =>
      'Iguala el brillo que sube y baja de un fotograma a otro.';

  @override
  String get flickerDetail => 'Igualar el brillo';

  @override
  String get steadinessLabel => 'Estabilidad';

  @override
  String get steadinessHelp =>
      'Suaviza los movimientos de una cámara temblorosa, lo que también ayuda a reducir el ruido.';

  @override
  String get movingEdgesLabel => 'Bordes móviles';

  @override
  String get movingEdgesHelp =>
      'Ampliar oculta los bordes de los que se aleja la imagen estabilizada. Rellenar repite ahí la imagen y Dejar en negro los muestra.';

  @override
  String get deshakeNote =>
      'Se está usando una estabilización más sencilla. Usa un ffmpeg con libvidstab, como ffmpeg-full de Homebrew, para el método de dos pasadas, más estable.';

  @override
  String get keepTextureLabel => 'Conservar textura';

  @override
  String get keepTextureHelp =>
      'Vuelve a mezclar parte del grano y del ruido originales para que la imagen no parezca de cera.';

  @override
  String get addGrainLabel => 'Añadir grano';

  @override
  String get addGrainHelp =>
      'Aplica un grano fino, como el de la película, sobre la imagen final.';

  @override
  String get cadenceLabel => 'Cadencia original';

  @override
  String get cadenceHelp =>
      'Quita los fotogramas repetidos para que el movimiento vaya a la velocidad con la que se grabó el video.';

  @override
  String get cadenceNone => 'No se encontraron fotogramas repetidos';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Se repite un fotograma de cada $cycle',
      one: 'Se repite un fotograma de cada $cycle',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Filmado a';

  @override
  String get recordedAtHelp =>
      'La velocidad de fotogramas con la que se filmó la película, a menudo 16 o 18 en 8 mm. Una película escaneada a más fotogramas por segundo va demasiado rápida; esto devuelve la imagen y el sonido a la velocidad con que se grabaron.';

  @override
  String recordedAtRate(int rate) {
    return '$rate fotogramas por segundo';
  }

  @override
  String get heightLabel => 'Altura';

  @override
  String get heightHelp =>
      'La altura del video exportado. El ancho se deduce de la forma de la imagen.';

  @override
  String get learnedUpscalingLabel => 'Escalado con IA';

  @override
  String get learnedUpscalingHelp =>
      'Una red neuronal redibuja los detalles finos, como ojos, pelo y bordes, mientras se amplía la imagen, y se mezcla con la ampliación normal en esta cantidad. Es lento: tarda unas cuatro veces la duración del video o más. Lo ideal es alrededor de 50.';

  @override
  String get upscalingNoGpuNote =>
      'El escalado con IA no se pudo ejecutar en el procesador gráfico de este equipo, así que se usa la ampliación normal.';

  @override
  String get upscalingMissingNote =>
      'El escalado con IA necesita el Real-ESRGAN incluido con la aplicación, así que se usa la ampliación normal.';

  @override
  String get upscalingNoEnlargementNote =>
      'La altura elegida no amplía la imagen, así que el escalado con IA no hace nada. Elige una altura mayor.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Tarda aproximadamente $duration para todo el video: $frames fotogramas a unos $rate fotogramas por segundo.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Tarda aproximadamente $duration para la parte seleccionada: $frames fotogramas a unos $rate fotogramas por segundo.';
  }

  @override
  String get clarityLabel => 'Claridad';

  @override
  String get clarityHelp => 'Aumenta el contraste entre zonas vecinas.';

  @override
  String get sharpenLabel => 'Enfoque';

  @override
  String get sharpenHelp => 'Enfoca los bordes finos después del escalado.';

  @override
  String get restoreColorsLabel => 'Restaurar colores';

  @override
  String get restoreColorsHelp =>
      'Mide cada plano, elimina su dominante de color y restaura su gama de tonos, para películas descoloridas o teñidas.';

  @override
  String get whiteBalanceLabel => 'Balance de blancos';

  @override
  String get whiteBalanceHelp =>
      'Lleva una dominante de color hacia el neutro, escena por escena.';

  @override
  String get levelsLabel => 'Niveles';

  @override
  String get levelsHelp => 'Vuelve a estirar los negros y blancos desvaídos.';

  @override
  String get warmthLabel => 'Calidez';

  @override
  String get brightnessLabel => 'Brillo';

  @override
  String get contrastLabel => 'Contraste';

  @override
  String get saturationLabel => 'Saturación';

  @override
  String get midtonesLabel => 'Medios tonos';

  @override
  String get midtonesHelp =>
      'Sube o baja la parte central del rango de brillo.';

  @override
  String get blackBordersLabel => 'Bordes negros';

  @override
  String get blackBordersHelp => 'Recorta al área que contiene la imagen.';

  @override
  String get blackBordersNone => 'No se encontraron bordes';

  @override
  String blackBordersFound(int width, int height) {
    return 'La imagen mide $width x $height';
  }

  @override
  String get rotateLabel => 'Girar';

  @override
  String get rotateHelp =>
      'Gira una imagen filmada o escaneada del revés. Los bordes negros y los recortes siguen a la imagen girada.';

  @override
  String get rotateNone => 'Ninguno';

  @override
  String get rotateClockwise => '90° en sentido horario';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° en sentido antihorario';

  @override
  String get mirrorLabel => 'Reflejar';

  @override
  String get mirrorHelp =>
      'Invierte la imagen de izquierda a derecha, para una película escaneada por el lado equivocado.';

  @override
  String get mirrorDetail => 'Invertir izquierda y derecha';

  @override
  String get aspectLabel => 'Forma';

  @override
  String get aspectHelp =>
      'La forma en que se muestra el fotograma completo. Cámbiala cuando las personas se vean demasiado delgadas o anchas, como en DV y DVD panorámicos marcados como 4:3.';

  @override
  String get asStored => 'Tal como está guardado';

  @override
  String get trimTopLabel => 'Recortar arriba';

  @override
  String get trimBottomLabel => 'Recortar abajo';

  @override
  String get trimBottomHelp =>
      'Oculta la línea que parpadea en la parte inferior de una cinta o el borde del siguiente fotograma de la película.';

  @override
  String get trimLeftLabel => 'Recortar izquierda';

  @override
  String get trimRightLabel => 'Recortar derecha';

  @override
  String get deinterlaceLabel => 'Desentrelazar';

  @override
  String get deinterlaceHelp =>
      'Convierte los dos campos del video entrelazado en fotogramas completos, lo que conserva el movimiento fluido del video.';

  @override
  String get deinterlaceAutomaticOn => 'Automático (activado)';

  @override
  String get deinterlaceAutomaticOff => 'Automático (desactivado)';

  @override
  String get formatLabel => 'Formato';

  @override
  String get qualityLabel => 'Calidad';

  @override
  String get qualityHelp =>
      'Una calidad mayor conserva más grano y genera archivos más grandes.';

  @override
  String get encodingLabel => 'Codificación';

  @override
  String get filterLabel => 'Filtro';

  @override
  String get filterHelp =>
      'Da un aspecto a la imagen final. Se aplica después de todos los demás ajustes y se ve en la vista previa.';

  @override
  String get filterStrengthLabel => 'Intensidad';

  @override
  String get filterStrengthHelp => 'Con cuánta intensidad se aplica el filtro.';

  @override
  String get lutNoFile => 'No se ha elegido ningún archivo.';

  @override
  String get lutChooseFile => 'Elegir archivo';

  @override
  String get lutChangeFile => 'Cambiar archivo';

  @override
  String get soundNone =>
      'Este video no tiene sonido, así que no hay nada que limpiar.';

  @override
  String get channelsLabel => 'Canales';

  @override
  String get channelsHelp =>
      'Usa un canal en ambos lados cuando el otro está en silencio, zumba o cruje, o mezcla los dos en uno.';

  @override
  String get channelsAsRecorded => 'Tal como se grabó';

  @override
  String get channelsLeft => 'Solo izquierdo';

  @override
  String get channelsRight => 'Solo derecho';

  @override
  String get channelsMix => 'Mezclar ambos';

  @override
  String get rumbleLabel => 'Retumbo';

  @override
  String get rumbleHelp =>
      'Elimina el retumbo grave del viento, la manipulación y los motores.';

  @override
  String get rumbleDetail => 'Eliminar retumbo';

  @override
  String get humLabel => 'Zumbido eléctrico';

  @override
  String get humHelp =>
      'Elimina el zumbido de la red eléctrica y sus armónicos. Automático detecta un zumbido de 50 Hz o 60 Hz en las pausas.';

  @override
  String get hissLabel => 'Siseo';

  @override
  String get hissHelp =>
      'Reduce el siseo constante de la cinta, tal como suena en su tramo más silencioso. Valores altos pueden hacer que las voces suenen débiles.';

  @override
  String get whistleLabel => 'Pitido de líneas';

  @override
  String get whistleHelp =>
      'Elimina el pitido agudo que las líneas de imagen de una videocámara o televisor filtran al sonido.';

  @override
  String get whistleDetail => 'Eliminar el pitido';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Eliminar el pitido de $frequency Hz';
  }

  @override
  String get pausesLabel => 'Pausas';

  @override
  String get pausesHelp =>
      'Reduce el ruido que queda entre palabras y sonidos.';

  @override
  String get pausesDetail => 'Silenciar las pausas';

  @override
  String get loudnessLabel => 'Volumen';

  @override
  String get loudnessHelp =>
      'Igualar lleva el video a un volumen común con una ganancia fija y conserva la diferencia entre las partes suaves y fuertes. Nivelar además sube las partes suaves y baja las fuertes.';

  @override
  String get soundMeasuring => 'Midiendo el ruido y el zumbido del sonido.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Ruido de fondo de $floor dB, sin zumbido.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Ruido de fondo de $floor dB, zumbido de $frequency Hz.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'No se pudo medir el sonido, así que la reducción de siseo supone un ruido de fondo de $floor dB.';
  }

  @override
  String get presets => 'Preajustes';

  @override
  String get enhancement => 'Mejora';

  @override
  String get choosePreset => 'Elige un preajuste';

  @override
  String get presetSuggested => 'Sugerido';

  @override
  String presetSuggestedFor(String reason) {
    return 'Sugerido para este video. $reason';
  }

  @override
  String get adjustedByHand => 'Ajustado a mano';

  @override
  String get withFilter => 'Con un filtro';

  @override
  String get backToPreset => 'Volver al preajuste';

  @override
  String get savePreset => 'Guardar preajuste';

  @override
  String get deletePreset => 'Eliminar preajuste';

  @override
  String deletePresetQuestion(String name) {
    return '¿Eliminar el preajuste \"$name\"?';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get save => 'Guardar';

  @override
  String get overwrite => 'Sobrescribir';

  @override
  String get presetName => 'Nombre';

  @override
  String get presetBuiltInError =>
      'Los preajustes integrados no se pueden sobrescribir.';

  @override
  String presetOverwrites(String name) {
    return 'Sobrescribe tu preajuste \"$name\".';
  }

  @override
  String get mediumFilm => 'Película de 8 mm';

  @override
  String get mediumFilm16 => 'Película de 16 mm';

  @override
  String get mediumVideo8 => 'Video8 y Hi8';

  @override
  String get mediumDigitalCamera => 'Cámara digital antigua';

  @override
  String get mediumRecent => 'Teléfono o cámara reciente';

  @override
  String get strengthGentle => 'Suave';

  @override
  String get strengthBalanced => 'Equilibrada';

  @override
  String get strengthStrong => 'Fuerte';

  @override
  String get denoiseFast => 'Rápido';

  @override
  String get denoiseBalanced => 'Equilibrado';

  @override
  String get denoiseBest => 'Óptimo';

  @override
  String get denoiseMotion => 'Compensación de movimiento';

  @override
  String get deinterlaceAutomatic => 'Automático';

  @override
  String get deinterlaceAlways => 'Siempre';

  @override
  String get deinterlaceNever => 'Nunca';

  @override
  String get edgesZoom => 'Ampliar';

  @override
  String get edgesFill => 'Rellenar';

  @override
  String get edgesBlack => 'Dejar en negro';

  @override
  String get humOff => 'Desactivado';

  @override
  String get humAutomatic => 'Automático';

  @override
  String get loudnessOff => 'Desactivado';

  @override
  String get loudnessMatch => 'Igualar';

  @override
  String get loudnessEvenOut => 'Nivelar';

  @override
  String get heightOriginal => 'Original';

  @override
  String codecHardware(String codec) {
    return '$codec (hardware)';
  }

  @override
  String get speedFast => 'Rápida';

  @override
  String get speedBalanced => 'Equilibrada';

  @override
  String get speedSmallest => 'Archivo más pequeño';

  @override
  String get lookGroupWarm => 'Cálidos';

  @override
  String get lookGroupCool => 'Fríos';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Película';

  @override
  String get lookGroupBlackAndWhite => 'Blanco y negro';

  @override
  String get lookGroupCinematic => 'Cinematográficos';

  @override
  String get lookGroupVivid => 'Vivos';

  @override
  String get lookGroupCustom => 'Personalizado';

  @override
  String get lookNone => 'Ninguno';

  @override
  String get lookGoldenHour => 'Hora dorada';

  @override
  String get lookSepia => 'Sepia';

  @override
  String get lookSunset => 'Atardecer';

  @override
  String get lookNordic => 'Nórdico';

  @override
  String get lookMoonlight => 'Luz de luna';

  @override
  String get lookArctic => 'Ártico';

  @override
  String get lookFaded => 'Desvaído';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Años setenta';

  @override
  String get lookInstant => 'Foto instantánea';

  @override
  String get lookSlideFilm => 'Diapositiva';

  @override
  String get lookNegativeFilm => 'Negativo';

  @override
  String get lookCrossProcessed => 'Proceso cruzado';

  @override
  String get lookNeutral => 'Neutro';

  @override
  String get lookHighContrast => 'Alto contraste';

  @override
  String get lookSilvery => 'Plateado';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Intenso';

  @override
  String get lookCustom => 'Tu propio archivo LUT';

  @override
  String get progressAnalyzing => 'Analizando el movimiento de la cámara';

  @override
  String get progressMeasuringColors => 'Midiendo los colores';

  @override
  String get progressPreparing => 'Preparando los fotogramas';

  @override
  String get progressEnhancing => 'Mejorando';

  @override
  String get progressPreview => 'Generando la vista previa';

  @override
  String get progressUpscaling => 'Escalando';

  @override
  String get measuringMovie => 'Midiendo el video';

  @override
  String get renderingFirstPreview => 'Generando la primera vista previa';

  @override
  String get loadingClip => 'Cargando el clip';

  @override
  String get renderingPreviewClip => 'Generando el clip de vista previa';

  @override
  String get play => 'Reproducir';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Reanudar';

  @override
  String get close => 'Cerrar';

  @override
  String get original => 'Original';

  @override
  String get enhanced => 'Mejorado';

  @override
  String playPreview(int seconds) {
    return 'Reproducir vista previa de $seconds segundos';
  }

  @override
  String get backToStillFrame => 'Volver al fotograma fijo';

  @override
  String get exportingWholeMovie => 'Se exporta el video completo';

  @override
  String exportingRange(String start, String end) {
    return 'Se exporta de $start a $end';
  }

  @override
  String get startHere => 'Empezar aquí';

  @override
  String get endHere => 'Terminar aquí';

  @override
  String get exportWholeMovie => 'Exportar el video completo';

  @override
  String get exportQueue => 'Cola de exportación';

  @override
  String get exportQueueHelp =>
      'Las exportaciones se hacen de una en una, empezando por arriba. Arrástralas para cambiar el orden.';

  @override
  String get clearFinished => 'Quitar terminadas';

  @override
  String queueFromInto(String source, String folder) {
    return 'De $source a $folder';
  }

  @override
  String get cancelAndRemove => 'Cancelar y quitar';

  @override
  String get remove => 'Quitar';

  @override
  String timeLeft(String time) {
    return 'Quedan $time';
  }

  @override
  String get queueStarting => 'Iniciando';

  @override
  String queueWaiting(int place, String duration) {
    return 'En espera, número $place en la cola, $duration de video';
  }

  @override
  String get statusPaused => 'En pausa';

  @override
  String get statusDone => 'Terminado';

  @override
  String get statusFailed => 'Error';

  @override
  String exportingFile(String file) {
    return 'Exportando $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Exportando $file en segundo plano';
  }

  @override
  String pausedFile(String file) {
    return '$file en pausa';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file en pausa en segundo plano';
  }

  @override
  String get openAnotherMeanwhile => 'Mientras tanto, puedes abrir otro video';

  @override
  String framesPerSecond(String rate) {
    return '$rate fotogramas por segundo';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count más en la cola',
      one: '1 más en la cola',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Guardado: $path';
  }

  @override
  String get revealInFinder => 'Mostrar en Finder';

  @override
  String get revealInExplorer => 'Mostrar en el Explorador de archivos';

  @override
  String get revealInFolder => 'Mostrar en la carpeta';

  @override
  String updateAvailable(String version) {
    return 'Ya está disponible la versión $version de Open Video Enhancer.';
  }

  @override
  String get download => 'Descargar';

  @override
  String get fileTypeMovies => 'Videos';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'No se pudo exportar $file.';
  }

  @override
  String errorOpen(String file) {
    return 'No se pudo abrir $file.';
  }

  @override
  String errorLut(String file) {
    return 'No se pudo usar $file como filtro.';
  }

  @override
  String get errorMeasure => 'No se pudo medir la parte seleccionada.';

  @override
  String get errorPreviewClip => 'No se pudo generar el clip de vista previa.';

  @override
  String get errorPreview => 'No se pudo generar la vista previa.';

  @override
  String get errorOverwriteOriginal =>
      'Elige otro nombre. El video original nunca se sobrescribe.';

  @override
  String errorQueueCollision(String file) {
    return 'Otra exportación de la cola ya escribe en $file. Elige otro nombre.';
  }

  @override
  String get reasonDv => 'El archivo contiene video DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Sin sonido a $rate fotogramas por segundo, como una digitalización de película.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Va a $rate fotogramas por segundo, como una película sonora.';
  }

  @override
  String get reasonHeadSwitching =>
      'Las filas inferiores se rompen como con el cambio de cabezales de una cinta de video.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Una imagen pequeña a $rate fotogramas por segundo, como la de una cámara digital antigua.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Una imagen pequeña guardada en $codec, como la de una cámara digital antigua.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Los colores tienen tanto ruido como los de una cinta de video analógica.';

  @override
  String get reasonDvd => 'El archivo contiene video MPEG-2, como un DVD.';

  @override
  String reasonSharp(int height) {
    return 'Una imagen nítida de $height líneas sin rastros de cinta.';
  }

  @override
  String get reasonStandardDefinition =>
      'Una imagen de definición estándar, que casi siempre procede de VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Una imagen de definición estándar sin rastros de cinta, como DV.';

  @override
  String get durationUnderMinute => 'menos de un minuto';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count horas',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours y $minutes';
  }
}
