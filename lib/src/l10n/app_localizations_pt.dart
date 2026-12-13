// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get openMovie => 'Abrir vídeo';

  @override
  String get undoTooltip => 'Desfazer';

  @override
  String get redoTooltip => 'Refazer';

  @override
  String get openAnotherMovie => 'Abrir outro vídeo';

  @override
  String get openAnotherMovieTooltip =>
      'A exportação continua enquanto você abre e configura outro vídeo';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate quadros por segundo';
  }

  @override
  String get addToExportQueue => 'Adicionar à fila de exportação';

  @override
  String get exportEnhancedMovie => 'Exportar vídeo melhorado';

  @override
  String get aboutTooltip => 'Sobre o Open Video Enhancer';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystemDefault => 'Padrão do sistema';

  @override
  String exportFileName(String name) {
    return '$name melhorado';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Livre e de código aberto sob a licença MIT. As ferramentas incluídas mantêm suas próprias licenças, listadas em \"$viewLicenses\".';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Criado por $author';
  }

  @override
  String get aboutWebsite => 'Site';

  @override
  String get aboutSourceCode => 'Código-fonte';

  @override
  String get welcomeTitle => 'Solte um vídeo aqui';

  @override
  String get welcomeDescription =>
      'Qualquer vídeo, de uma digitalização de filme ou VHS a uma gravação de celular, é limpo sem perder a aparência da mídia original.';

  @override
  String get toolsTitle => 'O ffmpeg é necessário';

  @override
  String get toolsBundledFailed =>
      'O ffmpeg que vem com o Open Video Enhancer não pôde ser iniciado neste computador. Você pode instalar sua própria cópia no lugar.';

  @override
  String get toolsInstall =>
      'O Open Video Enhancer faz seu trabalho com o ffmpeg, uma ferramenta de vídeo livre e de código aberto. Instale uma versão que inclua a libvidstab, por exemplo do ffmpeg.org, e escolha a pasta onde ela está.';

  @override
  String get toolsInstallMacos =>
      'O Open Video Enhancer faz seu trabalho com o ffmpeg, uma ferramenta de vídeo livre e de código aberto. Instale a versão completa com o Homebrew executando isto no Terminal:';

  @override
  String get toolsPlainFormula =>
      'A fórmula ffmpeg simples também funciona, com uma estabilização mais simples.';

  @override
  String get toolsCheckAgain => 'Verificar novamente';

  @override
  String get toolsChooseFolder => 'Escolher a pasta do ffmpeg';

  @override
  String get navEnhance => 'Melhorar';

  @override
  String get navQueue => 'Fila';

  @override
  String get sectionCleanup => 'Limpeza';

  @override
  String get sectionStabilize => 'Estabilização';

  @override
  String get sectionCharacter => 'Caráter';

  @override
  String get sectionDetail => 'Detalhe';

  @override
  String get sectionColor => 'Cor';

  @override
  String get sectionFrame => 'Enquadramento';

  @override
  String get sectionSound => 'Som';

  @override
  String get sectionExportFormat => 'Formato de exportação';

  @override
  String get sectionFilter => 'Filtro';

  @override
  String get noiseLabel => 'Ruído';

  @override
  String get noiseHelp => 'Remove o ruído que muda de um quadro para outro.';

  @override
  String get noiseMethodLabel => 'Método antirruído';

  @override
  String get noiseMethodHelp =>
      'Rápido suaviza cada quadro em direção ao anterior. Equilibrado só faz a média dos pixels que ficam parados. Melhor adiciona uma passagem mais lenta que procura áreas parecidas dentro de cada quadro. Compensação de movimento acompanha o movimento de um quadro para outro, removendo muito mais granulação sem borrar.';

  @override
  String get motionUnavailableNote =>
      'A redução de ruído com compensação de movimento precisa do VapourSynth que vem com o app, que no macOS exige o macOS 15 ou posterior. Melhor é usado no lugar.';

  @override
  String get colorNoiseLabel => 'Ruído de cor';

  @override
  String get colorNoiseHelp =>
      'Suaviza pontinhos e manchas coloridas sem mexer nos detalhes de luminosidade.';

  @override
  String get compressionBlocksLabel => 'Blocos de compressão';

  @override
  String get compressionBlocksHelp =>
      'Suaviza as bordas dos blocos deixadas por uma digitalização com taxa de bits baixa.';

  @override
  String get dustLabel => 'Poeira e riscos';

  @override
  String get dustHelp =>
      'Corrige pontinhos que aparecem em um único quadro. Também pode remover pequenos detalhes que se movem rápido.';

  @override
  String get flickerLabel => 'Cintilação';

  @override
  String get flickerHelp =>
      'Uniformiza o brilho que oscila de um quadro para outro.';

  @override
  String get flickerDetail => 'Uniformizar o brilho';

  @override
  String get steadinessLabel => 'Estabilidade';

  @override
  String get steadinessHelp =>
      'Suaviza a câmera tremida, o que também ajuda na remoção de ruído.';

  @override
  String get movingEdgesLabel => 'Bordas móveis';

  @override
  String get movingEdgesHelp =>
      'Ampliar esconde as bordas das quais a imagem estabilizada se afasta. Preencher repete a imagem ali e Deixar preto as mostra.';

  @override
  String get deshakeNote =>
      'Uma estabilização mais simples está em uso. Use um ffmpeg com libvidstab, como o ffmpeg-full do Homebrew, para o método de duas passagens, mais estável.';

  @override
  String get keepTextureLabel => 'Manter textura';

  @override
  String get keepTextureHelp =>
      'Mistura de volta parte da granulação e do ruído originais para que a imagem não fique com aspecto de cera.';

  @override
  String get addGrainLabel => 'Adicionar granulação';

  @override
  String get addGrainHelp =>
      'Aplica uma granulação fina, como a de filme, sobre a imagem final.';

  @override
  String get cadenceLabel => 'Cadência original';

  @override
  String get cadenceHelp =>
      'Remove quadros repetidos para que o movimento siga a taxa de quadros com que o vídeo foi gravado.';

  @override
  String get cadenceNone => 'Nenhum quadro repetido encontrado';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Um quadro a cada $cycle é repetido',
      one: 'Um quadro a cada $cycle é repetido',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Filmado a';

  @override
  String get recordedAtHelp =>
      'A taxa de quadros com que o filme foi rodado, geralmente 16 ou 18 em 8 mm. Um filme digitalizado a uma taxa maior passa rápido demais; isto devolve a imagem e o som à velocidade em que foram gravados.';

  @override
  String recordedAtRate(int rate) {
    return '$rate quadros por segundo';
  }

  @override
  String get heightLabel => 'Altura';

  @override
  String get heightHelp =>
      'A altura do vídeo exportado. A largura acompanha o formato da imagem.';

  @override
  String get learnedUpscalingLabel => 'Ampliação com IA';

  @override
  String get learnedUpscalingHelp =>
      'Uma rede neural redesenha detalhes finos, como olhos, cabelos e contornos, enquanto a imagem é ampliada, misturada com a ampliação comum nesta proporção. É lento, cerca de quatro vezes a duração do vídeo ou mais. Ideal em torno de 50.';

  @override
  String get upscalingNoGpuNote =>
      'A ampliação com IA não pôde ser executada no processador gráfico deste computador, então a ampliação comum é usada.';

  @override
  String get upscalingMissingNote =>
      'A ampliação com IA precisa do Real-ESRGAN que vem com o app, então a ampliação comum é usada.';

  @override
  String get upscalingNoEnlargementNote =>
      'A altura escolhida não amplia a imagem, então a ampliação com IA não faz nada. Escolha uma altura maior.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Leva cerca de $duration para o vídeo inteiro, $frames quadros a cerca de $rate quadros por segundo.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Leva cerca de $duration para a parte selecionada, $frames quadros a cerca de $rate quadros por segundo.';
  }

  @override
  String get clarityLabel => 'Claridade';

  @override
  String get clarityHelp => 'Aumenta o contraste entre áreas vizinhas.';

  @override
  String get sharpenLabel => 'Nitidez';

  @override
  String get sharpenHelp =>
      'Realça os contornos finos depois do redimensionamento.';

  @override
  String get restoreColorsLabel => 'Restaurar cores';

  @override
  String get restoreColorsHelp =>
      'Mede cada cena, remove sua dominante de cor e restaura sua gama de tons, para filmes desbotados ou tingidos.';

  @override
  String get whiteBalanceLabel => 'Balanço de branco';

  @override
  String get whiteBalanceHelp =>
      'Puxa uma dominante de cor para o neutro, cena por cena.';

  @override
  String get levelsLabel => 'Níveis';

  @override
  String get levelsHelp => 'Estica de volta pretos e brancos desbotados.';

  @override
  String get warmthLabel => 'Calor';

  @override
  String get brightnessLabel => 'Brilho';

  @override
  String get contrastLabel => 'Contraste';

  @override
  String get saturationLabel => 'Saturação';

  @override
  String get midtonesLabel => 'Meios-tons';

  @override
  String get midtonesHelp => 'Clareia ou escurece o meio da faixa de brilho.';

  @override
  String get blackBordersLabel => 'Bordas pretas';

  @override
  String get blackBordersHelp => 'Corta para a área que contém a imagem.';

  @override
  String get blackBordersNone => 'Nenhuma borda encontrada';

  @override
  String blackBordersFound(int width, int height) {
    return 'A imagem tem $width x $height';
  }

  @override
  String get rotateLabel => 'Girar';

  @override
  String get rotateHelp =>
      'Gira uma imagem filmada ou digitalizada ao contrário. As bordas pretas e os cortes acompanham a imagem girada.';

  @override
  String get rotateNone => 'Nenhum';

  @override
  String get rotateClockwise => '90° no sentido horário';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° no sentido anti-horário';

  @override
  String get mirrorLabel => 'Espelhar';

  @override
  String get mirrorHelp =>
      'Inverte a imagem da esquerda para a direita, para um filme digitalizado pelo lado errado.';

  @override
  String get mirrorDetail => 'Inverter esquerda e direita';

  @override
  String get aspectLabel => 'Formato';

  @override
  String get aspectHelp =>
      'O formato em que o quadro inteiro é exibido. Mude-o quando as pessoas parecem magras ou largas demais, como em DV e DVD widescreen marcados como 4:3.';

  @override
  String get asStored => 'Como foi salvo';

  @override
  String get trimTopLabel => 'Cortar em cima';

  @override
  String get trimBottomLabel => 'Cortar embaixo';

  @override
  String get trimBottomHelp =>
      'Esconde a linha que cintila na parte de baixo de uma fita ou a borda do próximo quadro do filme.';

  @override
  String get trimLeftLabel => 'Cortar à esquerda';

  @override
  String get trimRightLabel => 'Cortar à direita';

  @override
  String get deinterlaceLabel => 'Desentrelaçar';

  @override
  String get deinterlaceHelp =>
      'Transforma os dois campos do vídeo entrelaçado em quadros inteiros, o que mantém a fluidez do vídeo.';

  @override
  String get deinterlaceAutomaticOn => 'Automático (ativado)';

  @override
  String get deinterlaceAutomaticOff => 'Automático (desativado)';

  @override
  String get formatLabel => 'Formato';

  @override
  String get qualityLabel => 'Qualidade';

  @override
  String get qualityHelp =>
      'Uma qualidade maior mantém mais granulação e gera arquivos maiores.';

  @override
  String get encodingLabel => 'Codificação';

  @override
  String get filterLabel => 'Filtro';

  @override
  String get filterHelp =>
      'Dá um visual à imagem final. É aplicado depois de todos os outros ajustes e aparece na prévia.';

  @override
  String get filterStrengthLabel => 'Intensidade';

  @override
  String get filterStrengthHelp => 'A intensidade com que o filtro é aplicado.';

  @override
  String get lutNoFile => 'Nenhum arquivo escolhido.';

  @override
  String get lutChooseFile => 'Escolher arquivo';

  @override
  String get lutChangeFile => 'Trocar arquivo';

  @override
  String get soundNone =>
      'Este vídeo não tem som, então não há nada para limpar.';

  @override
  String get channelsLabel => 'Canais';

  @override
  String get channelsHelp =>
      'Usa um canal nos dois lados quando o outro está mudo, zumbe ou estala, ou mistura os dois em um.';

  @override
  String get channelsAsRecorded => 'Como foi gravado';

  @override
  String get channelsLeft => 'Só esquerdo';

  @override
  String get channelsRight => 'Só direito';

  @override
  String get channelsMix => 'Misturar os dois';

  @override
  String get rumbleLabel => 'Ronco';

  @override
  String get rumbleHelp =>
      'Remove o ronco grave do vento, do manuseio e de motores.';

  @override
  String get rumbleDetail => 'Remover ronco';

  @override
  String get humLabel => 'Zumbido elétrico';

  @override
  String get humHelp =>
      'Remove o zumbido da rede elétrica e seus harmônicos. Automático detecta zumbido de 50 Hz ou 60 Hz nas pausas.';

  @override
  String get hissLabel => 'Chiado';

  @override
  String get hissHelp =>
      'Reduz o chiado constante da fita, como se ouve no trecho mais silencioso. Valores altos podem deixar as vozes finas.';

  @override
  String get whistleLabel => 'Apito de linhas';

  @override
  String get whistleHelp =>
      'Remove o apito agudo que as linhas de imagem de uma filmadora ou televisor vazam para o som.';

  @override
  String get whistleDetail => 'Remover o apito';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Remover o apito de $frequency Hz';
  }

  @override
  String get pausesLabel => 'Pausas';

  @override
  String get pausesHelp => 'Reduz o ruído que sobra entre palavras e sons.';

  @override
  String get pausesDetail => 'Silenciar as pausas';

  @override
  String get loudnessLabel => 'Volume';

  @override
  String get loudnessHelp =>
      'Igualar leva o vídeo a um volume padrão com um ganho fixo e mantém a diferença entre as partes baixas e altas. Nivelar também aumenta as partes baixas e diminui as altas.';

  @override
  String get soundMeasuring => 'Medindo o ruído e o zumbido do som.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Ruído de fundo de $floor dB, nenhum zumbido encontrado.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Ruído de fundo de $floor dB, zumbido de $frequency Hz encontrado.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Não foi possível medir o som, então a redução de chiado considera um ruído de fundo de $floor dB.';
  }

  @override
  String get presets => 'Predefinições';

  @override
  String get enhancement => 'Melhoria';

  @override
  String get choosePreset => 'Escolha uma predefinição';

  @override
  String get presetSuggested => 'Sugerida';

  @override
  String presetSuggestedFor(String reason) {
    return 'Sugerida para este vídeo. $reason';
  }

  @override
  String get adjustedByHand => 'Ajustada manualmente';

  @override
  String get withFilter => 'Com um filtro';

  @override
  String get backToPreset => 'Voltar à predefinição';

  @override
  String get savePreset => 'Salvar predefinição';

  @override
  String get deletePreset => 'Excluir predefinição';

  @override
  String deletePresetQuestion(String name) {
    return 'Excluir a predefinição \"$name\"?';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Excluir';

  @override
  String get save => 'Salvar';

  @override
  String get overwrite => 'Substituir';

  @override
  String get presetName => 'Nome';

  @override
  String get presetBuiltInError =>
      'As predefinições integradas não podem ser substituídas.';

  @override
  String presetOverwrites(String name) {
    return 'Substitui sua predefinição \"$name\".';
  }

  @override
  String get mediumFilm => 'Filme 8 mm';

  @override
  String get mediumFilm16 => 'Filme 16 mm';

  @override
  String get mediumVideo8 => 'Video8 e Hi8';

  @override
  String get mediumDigitalCamera => 'Câmera digital antiga';

  @override
  String get mediumRecent => 'Celular ou câmera recente';

  @override
  String get strengthGentle => 'Suave';

  @override
  String get strengthBalanced => 'Equilibrada';

  @override
  String get strengthStrong => 'Forte';

  @override
  String get denoiseFast => 'Rápido';

  @override
  String get denoiseBalanced => 'Equilibrado';

  @override
  String get denoiseBest => 'Melhor';

  @override
  String get denoiseMotion => 'Compensação de movimento';

  @override
  String get deinterlaceAutomatic => 'Automático';

  @override
  String get deinterlaceAlways => 'Sempre';

  @override
  String get deinterlaceNever => 'Nunca';

  @override
  String get edgesZoom => 'Ampliar';

  @override
  String get edgesFill => 'Preencher';

  @override
  String get edgesBlack => 'Deixar preto';

  @override
  String get humOff => 'Desativado';

  @override
  String get humAutomatic => 'Automático';

  @override
  String get loudnessOff => 'Desativado';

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
  String get speedSmallest => 'Menor arquivo';

  @override
  String get lookGroupWarm => 'Quentes';

  @override
  String get lookGroupCool => 'Frios';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Filme';

  @override
  String get lookGroupBlackAndWhite => 'Preto e branco';

  @override
  String get lookGroupCinematic => 'Cinematográficos';

  @override
  String get lookGroupVivid => 'Vívidos';

  @override
  String get lookGroupCustom => 'Personalizado';

  @override
  String get lookNone => 'Nenhum';

  @override
  String get lookGoldenHour => 'Hora dourada';

  @override
  String get lookSepia => 'Sépia';

  @override
  String get lookSunset => 'Pôr do sol';

  @override
  String get lookNordic => 'Nórdico';

  @override
  String get lookMoonlight => 'Luar';

  @override
  String get lookArctic => 'Ártico';

  @override
  String get lookFaded => 'Desbotado';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Anos 70';

  @override
  String get lookInstant => 'Foto instantânea';

  @override
  String get lookSlideFilm => 'Slide';

  @override
  String get lookNegativeFilm => 'Negativo';

  @override
  String get lookCrossProcessed => 'Processo cruzado';

  @override
  String get lookNeutral => 'Neutro';

  @override
  String get lookHighContrast => 'Alto contraste';

  @override
  String get lookSilvery => 'Prateado';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Marcante';

  @override
  String get lookCustom => 'Seu próprio arquivo LUT';

  @override
  String get progressAnalyzing => 'Analisando o movimento da câmera';

  @override
  String get progressMeasuringColors => 'Medindo as cores';

  @override
  String get progressPreparing => 'Preparando os quadros';

  @override
  String get progressEnhancing => 'Melhorando';

  @override
  String get progressPreview => 'Renderizando a prévia';

  @override
  String get progressUpscaling => 'Ampliando';

  @override
  String get measuringMovie => 'Medindo o vídeo';

  @override
  String get renderingFirstPreview => 'Renderizando a primeira prévia';

  @override
  String get loadingClip => 'Carregando o clipe';

  @override
  String get renderingPreviewClip => 'Renderizando o clipe de prévia';

  @override
  String get play => 'Reproduzir';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Retomar';

  @override
  String get close => 'Fechar';

  @override
  String get original => 'Original';

  @override
  String get enhanced => 'Melhorado';

  @override
  String playPreview(int seconds) {
    return 'Reproduzir prévia de $seconds segundos';
  }

  @override
  String get backToStillFrame => 'Voltar ao quadro parado';

  @override
  String get exportingWholeMovie => 'Exportando o vídeo inteiro';

  @override
  String exportingRange(String start, String end) {
    return 'Exportando de $start a $end';
  }

  @override
  String get startHere => 'Começar aqui';

  @override
  String get endHere => 'Terminar aqui';

  @override
  String get exportWholeMovie => 'Exportar o vídeo inteiro';

  @override
  String get exportQueue => 'Fila de exportação';

  @override
  String get exportQueueHelp =>
      'As exportações são feitas uma de cada vez, a partir do topo. Arraste-as para mudar a ordem.';

  @override
  String get clearFinished => 'Limpar concluídas';

  @override
  String queueFromInto(String source, String folder) {
    return 'De $source para $folder';
  }

  @override
  String get cancelAndRemove => 'Cancelar e remover';

  @override
  String get remove => 'Remover';

  @override
  String timeLeft(String time) {
    return 'Faltam $time';
  }

  @override
  String get queueStarting => 'Iniciando';

  @override
  String queueWaiting(int place, String duration) {
    return 'Aguardando, número $place na fila, $duration de vídeo';
  }

  @override
  String get statusPaused => 'Pausado';

  @override
  String get statusDone => 'Concluído';

  @override
  String get statusFailed => 'Falhou';

  @override
  String exportingFile(String file) {
    return 'Exportando $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Exportando $file em segundo plano';
  }

  @override
  String pausedFile(String file) {
    return '$file pausado';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file pausado em segundo plano';
  }

  @override
  String get openAnotherMeanwhile =>
      'Enquanto isso, você pode abrir outro vídeo';

  @override
  String framesPerSecond(String rate) {
    return '$rate quadros por segundo';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count na fila',
      one: 'Mais 1 na fila',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Salvo: $path';
  }

  @override
  String get revealInFinder => 'Mostrar no Finder';

  @override
  String get revealInExplorer => 'Mostrar no Explorador de Arquivos';

  @override
  String get revealInFolder => 'Mostrar na pasta';

  @override
  String updateAvailable(String version) {
    return 'A versão $version do Open Video Enhancer está disponível.';
  }

  @override
  String get download => 'Baixar';

  @override
  String get fileTypeMovies => 'Vídeos';

  @override
  String get fileTypeLuts => 'LUTs 3D';

  @override
  String errorExportFailed(String file) {
    return 'A exportação de $file falhou.';
  }

  @override
  String errorOpen(String file) {
    return 'Não foi possível abrir $file.';
  }

  @override
  String errorLut(String file) {
    return 'Não foi possível usar $file como filtro.';
  }

  @override
  String get errorMeasure => 'Não foi possível medir a parte selecionada.';

  @override
  String get errorPreviewClip =>
      'Não foi possível renderizar o clipe de prévia.';

  @override
  String get errorPreview => 'Não foi possível renderizar a prévia.';

  @override
  String get errorOverwriteOriginal =>
      'Escolha outro nome. O vídeo original nunca é substituído.';

  @override
  String errorQueueCollision(String file) {
    return 'Outra exportação na fila já grava em $file. Escolha outro nome.';
  }

  @override
  String get reasonDv => 'O arquivo contém vídeo DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Sem som a $rate quadros por segundo, como uma digitalização de filme.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Roda a $rate quadros por segundo, como um filme sonoro.';
  }

  @override
  String get reasonHeadSwitching =>
      'As linhas de baixo se rasgam como na troca de cabeças de uma fita de vídeo.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Uma imagem pequena a $rate quadros por segundo, como a de uma câmera digital antiga.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Uma imagem pequena gravada em $codec, como a de uma câmera digital antiga.';
  }

  @override
  String get reasonTapeColorNoise =>
      'As cores têm tanto ruído quanto as de uma fita de vídeo analógica.';

  @override
  String get reasonDvd => 'O arquivo contém vídeo MPEG-2, como um DVD.';

  @override
  String reasonSharp(int height) {
    return 'Uma imagem nítida de $height linhas sem sinais de fita.';
  }

  @override
  String get reasonStandardDefinition =>
      'Uma imagem em definição padrão, que na maioria das vezes vem de VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Uma imagem em definição padrão sem sinais de fita, como DV.';

  @override
  String get durationUnderMinute => 'menos de um minuto';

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
    return '$hours e $minutes';
  }
}
