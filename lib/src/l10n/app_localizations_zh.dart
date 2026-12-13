// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get openMovie => '打开视频';

  @override
  String get undoTooltip => '撤销';

  @override
  String get redoTooltip => '重做';

  @override
  String get openAnotherMovie => '打开另一个视频';

  @override
  String get openAnotherMovieTooltip => '打开并设置另一个视频时，导出会在后台继续进行';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height，每秒 $frameRate 帧';
  }

  @override
  String get addToExportQueue => '加入导出队列';

  @override
  String get exportEnhancedMovie => '导出增强后的视频';

  @override
  String get aboutTooltip => '关于 Open Video Enhancer';

  @override
  String get language => '语言';

  @override
  String get languageSystemDefault => '跟随系统';

  @override
  String exportFileName(String name) {
    return '$name 增强版';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return '基于 MIT 许可证的免费开源软件。附带的工具保留各自的许可证，详见“$viewLicenses”。';
  }

  @override
  String aboutMadeBy(String author) {
    return '作者：$author';
  }

  @override
  String get aboutWebsite => '网站';

  @override
  String get aboutSourceCode => '源代码';

  @override
  String get welcomeTitle => '将视频拖放到这里';

  @override
  String get welcomeDescription =>
      '无论是胶片或 VHS 转录的视频，还是手机拍摄的视频，都能清理干净，同时保留原始介质的质感。';

  @override
  String get toolsTitle => '需要 ffmpeg';

  @override
  String get toolsBundledFailed =>
      'Open Video Enhancer 自带的 ffmpeg 无法在这台电脑上运行。你可以改为安装自己的 ffmpeg。';

  @override
  String get toolsInstall =>
      'Open Video Enhancer 使用 ffmpeg 处理视频，这是一款免费开源的视频工具。请安装包含 libvidstab 的版本（例如从 ffmpeg.org 下载），然后选择它所在的文件夹。';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer 使用 ffmpeg 处理视频，这是一款免费开源的视频工具。请在“终端”中运行以下命令，用 Homebrew 安装完整版：';

  @override
  String get toolsPlainFormula => '普通的 ffmpeg 软件包也可以使用，但防抖效果较简单。';

  @override
  String get toolsCheckAgain => '重新检查';

  @override
  String get toolsChooseFolder => '选择 ffmpeg 所在文件夹';

  @override
  String get navEnhance => '增强';

  @override
  String get navQueue => '队列';

  @override
  String get sectionCleanup => '清理';

  @override
  String get sectionStabilize => '防抖';

  @override
  String get sectionCharacter => '质感';

  @override
  String get sectionDetail => '细节';

  @override
  String get sectionColor => '颜色';

  @override
  String get sectionFrame => '画面边缘';

  @override
  String get sectionSound => '声音';

  @override
  String get sectionExportFormat => '导出格式';

  @override
  String get sectionFilter => '滤镜';

  @override
  String get noiseLabel => '噪点';

  @override
  String get noiseHelp => '去除每帧都在变化的噪点。';

  @override
  String get noiseMethodLabel => '降噪方式';

  @override
  String get noiseMethodHelp =>
      '“快速”将每一帧向前一帧平滑。“均衡”只对静止不动的像素取平均。“最佳”额外进行一次较慢的处理，在每帧内部寻找相似区域。“运动补偿”逐帧跟踪画面运动，因此能去除更多颗粒而不产生拖影。';

  @override
  String get motionUnavailableNote =>
      '运动补偿降噪需要应用自带的 VapourSynth，在 macOS 上需要 macOS 15 或更高版本。现改用“最佳”。';

  @override
  String get colorNoiseLabel => '彩色噪点';

  @override
  String get colorNoiseHelp => '平滑彩色斑点和色彩拖影，不影响亮度细节。';

  @override
  String get compressionBlocksLabel => '压缩方块';

  @override
  String get compressionBlocksHelp => '柔化低码率转录留下的方块边缘。';

  @override
  String get dustLabel => '灰尘和划痕';

  @override
  String get dustHelp => '修复只在单帧出现的斑点。也可能去除快速移动的小细节。';

  @override
  String get flickerLabel => '闪烁';

  @override
  String get flickerHelp => '平衡逐帧忽明忽暗的亮度。';

  @override
  String get flickerDetail => '平衡亮度';

  @override
  String get steadinessLabel => '稳定度';

  @override
  String get steadinessHelp => '平滑相机抖动，同时也有助于降噪。';

  @override
  String get movingEdgesLabel => '移动的边缘';

  @override
  String get movingEdgesHelp =>
      '“放大”会隐藏稳定后画面移开时露出的边缘。“填充”会在那里重复画面，“留黑”则直接显示边缘。';

  @override
  String get deshakeNote =>
      '当前使用的是简易防抖。如需效果更稳的两遍处理，请使用带 libvidstab 的 ffmpeg，例如 Homebrew 中的 ffmpeg-full。';

  @override
  String get keepTextureLabel => '保留质感';

  @override
  String get keepTextureHelp => '将部分原始颗粒和噪点混合回画面，避免画面显得像蜡一样。';

  @override
  String get addGrainLabel => '添加颗粒';

  @override
  String get addGrainHelp => '在最终画面上叠加细腻的胶片颗粒。';

  @override
  String get cadenceLabel => '原始节奏';

  @override
  String get cadenceHelp => '去掉重复帧，让动作以视频拍摄时的帧率播放。';

  @override
  String get cadenceNone => '未发现重复帧';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: '每 $cycle 帧中有 1 帧重复',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => '拍摄速度';

  @override
  String get recordedAtHelp =>
      '胶片拍摄时的帧率，8 毫米胶片通常为 16 或 18。以更高帧率扫描的胶片播放过快；此设置让画面和声音恢复到录制时的速度。';

  @override
  String recordedAtRate(int rate) {
    return '每秒 $rate 帧';
  }

  @override
  String get heightLabel => '高度';

  @override
  String get heightHelp => '导出视频的高度。宽度会根据画面比例自动计算。';

  @override
  String get learnedUpscalingLabel => 'AI 放大';

  @override
  String get learnedUpscalingHelp =>
      '放大画面时，由神经网络重新绘制眼睛、头发和边缘等细节，并按此数值与普通放大结果混合。处理很慢，大约需要视频时长的四倍或更久。建议设为 50 左右。';

  @override
  String get upscalingNoGpuNote => 'AI 放大无法在这台电脑的显卡上运行，因此改用普通放大。';

  @override
  String get upscalingMissingNote => 'AI 放大需要应用自带的 Real-ESRGAN，因此改用普通放大。';

  @override
  String get upscalingNoEnlargementNote => '所选高度不会放大画面，因此 AI 放大不起作用。请选择更大的高度。';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return '整个视频约需 $duration，共 $frames 帧，每秒约 $rate 帧。';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return '所选片段约需 $duration，共 $frames 帧，每秒约 $rate 帧。';
  }

  @override
  String get clarityLabel => '清晰度';

  @override
  String get clarityHelp => '提高相邻区域之间的对比度。';

  @override
  String get sharpenLabel => '锐化';

  @override
  String get sharpenHelp => '在缩放后锐化细小边缘。';

  @override
  String get restoreColorsLabel => '恢复色彩';

  @override
  String get restoreColorsHelp => '逐个镜头测量，去除偏色并恢复色调范围，适用于褪色或偏色的胶片。';

  @override
  String get whiteBalanceLabel => '白平衡';

  @override
  String get whiteBalanceHelp => '逐个场景将偏色校正为中性。';

  @override
  String get levelsLabel => '色阶';

  @override
  String get levelsHelp => '将褪色的黑色和白色重新拉开。';

  @override
  String get warmthLabel => '色温';

  @override
  String get brightnessLabel => '亮度';

  @override
  String get contrastLabel => '对比度';

  @override
  String get saturationLabel => '饱和度';

  @override
  String get midtonesLabel => '中间调';

  @override
  String get midtonesHelp => '提高或降低亮度范围的中间部分。';

  @override
  String get blackBordersLabel => '黑边';

  @override
  String get blackBordersHelp => '裁剪到有画面的区域。';

  @override
  String get blackBordersNone => '未发现黑边';

  @override
  String blackBordersFound(int width, int height) {
    return '画面为 $width x $height';
  }

  @override
  String get rotateLabel => '旋转';

  @override
  String get rotateHelp => '旋转拍摄或扫描方向错误的画面。黑边和裁剪按旋转后的画面计算。';

  @override
  String get rotateNone => '不旋转';

  @override
  String get rotateClockwise => '顺时针 90°';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '逆时针 90°';

  @override
  String get mirrorLabel => '镜像';

  @override
  String get mirrorHelp => '左右翻转画面，用于从反面扫描的胶片。';

  @override
  String get mirrorDetail => '左右互换';

  @override
  String get aspectLabel => '形状';

  @override
  String get aspectHelp => '整个画面显示的形状。当人物看起来过瘦或过宽时更改它，例如被标记为 4:3 的宽屏 DV 和 DVD。';

  @override
  String get asStored => '保持原样';

  @override
  String get trimTopLabel => '裁剪顶部';

  @override
  String get trimBottomLabel => '裁剪底部';

  @override
  String get trimBottomHelp => '隐藏录像带底部闪烁的线条，或下一格胶片的边缘。';

  @override
  String get trimLeftLabel => '裁剪左侧';

  @override
  String get trimRightLabel => '裁剪右侧';

  @override
  String get deinterlaceLabel => '去隔行';

  @override
  String get deinterlaceHelp => '将隔行视频的两个场合并为完整的帧，保留视频流畅的动态。';

  @override
  String get deinterlaceAutomaticOn => '自动（开）';

  @override
  String get deinterlaceAutomaticOff => '自动（关）';

  @override
  String get formatLabel => '格式';

  @override
  String get qualityLabel => '质量';

  @override
  String get qualityHelp => '质量越高，保留的颗粒越多，文件也越大。';

  @override
  String get encodingLabel => '编码';

  @override
  String get filterLabel => '滤镜';

  @override
  String get filterHelp => '为最终画面添加一种风格。滤镜在所有其他设置之后应用，并会显示在预览中。';

  @override
  String get filterStrengthLabel => '强度';

  @override
  String get filterStrengthHelp => '滤镜的应用强度。';

  @override
  String get lutNoFile => '未选择文件。';

  @override
  String get lutChooseFile => '选择文件';

  @override
  String get lutChangeFile => '更换文件';

  @override
  String get soundNone => '此视频没有声音，无需清理。';

  @override
  String get channelsLabel => '声道';

  @override
  String get channelsHelp => '当另一个声道无声、有嗡嗡声或噼啪声时，在两侧都使用同一个声道，或把两个声道混成一个。';

  @override
  String get channelsAsRecorded => '保持录制原样';

  @override
  String get channelsLeft => '仅左声道';

  @override
  String get channelsRight => '仅右声道';

  @override
  String get channelsMix => '混合两个声道';

  @override
  String get rumbleLabel => '低频隆隆声';

  @override
  String get rumbleHelp => '去除风声、手持操作和马达造成的低沉隆隆声。';

  @override
  String get rumbleDetail => '去除隆隆声';

  @override
  String get humLabel => '电源嗡嗡声';

  @override
  String get humHelp => '去除电网产生的嗡嗡声及其泛音。“自动”会在停顿处检测 50 Hz 或 60 Hz 的嗡嗡声。';

  @override
  String get hissLabel => '嘶嘶声';

  @override
  String get hissHelp => '根据最安静片段中听到的声音，减弱磁带持续的嘶嘶声。数值过高可能让人声变得单薄。';

  @override
  String get whistleLabel => '行频啸叫';

  @override
  String get whistleHelp => '去除摄像机或电视的扫描线泄漏到声音中的高频啸叫。';

  @override
  String get whistleDetail => '去除啸叫';

  @override
  String whistleDetailFrequency(String frequency) {
    return '去除 $frequency Hz 啸叫';
  }

  @override
  String get pausesLabel => '停顿';

  @override
  String get pausesHelp => '降低话语和声音之间残留的噪声。';

  @override
  String get pausesDetail => '让停顿更安静';

  @override
  String get loudnessLabel => '响度';

  @override
  String get loudnessHelp =>
      '“匹配”使用固定增益将视频调整到通用音量，并保留安静与响亮部分之间的差异。“平衡”还会提升安静部分、降低响亮部分。';

  @override
  String get soundMeasuring => '正在测量声音中的噪声和嗡嗡声。';

  @override
  String soundMeasuredNoHum(int floor) {
    return '本底噪声 $floor dB，未发现嗡嗡声。';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return '本底噪声 $floor dB，发现 $frequency Hz 嗡嗡声。';
  }

  @override
  String soundNotMeasured(int floor) {
    return '无法测量声音，因此嘶嘶声消除按 $floor dB 的本底噪声处理。';
  }

  @override
  String get presets => '预设';

  @override
  String get enhancement => '增强程度';

  @override
  String get choosePreset => '选择预设';

  @override
  String get presetSuggested => '推荐';

  @override
  String presetSuggestedFor(String reason) {
    return '推荐用于此视频。$reason';
  }

  @override
  String get adjustedByHand => '已手动调整';

  @override
  String get withFilter => '已加滤镜';

  @override
  String get backToPreset => '恢复预设';

  @override
  String get savePreset => '保存预设';

  @override
  String get deletePreset => '删除预设';

  @override
  String deletePresetQuestion(String name) {
    return '要删除预设“$name”吗？';
  }

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String get save => '保存';

  @override
  String get overwrite => '覆盖';

  @override
  String get presetName => '名称';

  @override
  String get presetBuiltInError => '内置预设无法覆盖。';

  @override
  String presetOverwrites(String name) {
    return '将覆盖你的预设“$name”。';
  }

  @override
  String get mediumFilm => '8 毫米胶片';

  @override
  String get mediumFilm16 => '16 毫米胶片';

  @override
  String get mediumVideo8 => 'Video8 和 Hi8';

  @override
  String get mediumDigitalCamera => '早期数码相机';

  @override
  String get mediumRecent => '手机或新款相机';

  @override
  String get strengthGentle => '轻度';

  @override
  String get strengthBalanced => '适中';

  @override
  String get strengthStrong => '强力';

  @override
  String get denoiseFast => '快速';

  @override
  String get denoiseBalanced => '均衡';

  @override
  String get denoiseBest => '最佳';

  @override
  String get denoiseMotion => '运动补偿';

  @override
  String get deinterlaceAutomatic => '自动';

  @override
  String get deinterlaceAlways => '始终';

  @override
  String get deinterlaceNever => '从不';

  @override
  String get edgesZoom => '放大';

  @override
  String get edgesFill => '填充';

  @override
  String get edgesBlack => '留黑';

  @override
  String get humOff => '关';

  @override
  String get humAutomatic => '自动';

  @override
  String get loudnessOff => '关';

  @override
  String get loudnessMatch => '匹配';

  @override
  String get loudnessEvenOut => '平衡';

  @override
  String get heightOriginal => '原始';

  @override
  String codecHardware(String codec) {
    return '$codec（硬件）';
  }

  @override
  String get speedFast => '快速';

  @override
  String get speedBalanced => '均衡';

  @override
  String get speedSmallest => '文件最小';

  @override
  String get lookGroupWarm => '暖色';

  @override
  String get lookGroupCool => '冷色';

  @override
  String get lookGroupVintage => '复古';

  @override
  String get lookGroupFilm => '胶片';

  @override
  String get lookGroupBlackAndWhite => '黑白';

  @override
  String get lookGroupCinematic => '电影感';

  @override
  String get lookGroupVivid => '鲜艳';

  @override
  String get lookGroupCustom => '自定义';

  @override
  String get lookNone => '无';

  @override
  String get lookGoldenHour => '黄金时刻';

  @override
  String get lookSepia => '棕褐色';

  @override
  String get lookSunset => '日落';

  @override
  String get lookNordic => '北欧';

  @override
  String get lookMoonlight => '月光';

  @override
  String get lookArctic => '极地';

  @override
  String get lookFaded => '褪色';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => '七十年代';

  @override
  String get lookInstant => '拍立得';

  @override
  String get lookSlideFilm => '反转片';

  @override
  String get lookNegativeFilm => '负片';

  @override
  String get lookCrossProcessed => '交叉冲印';

  @override
  String get lookNeutral => '中性';

  @override
  String get lookHighContrast => '高对比度';

  @override
  String get lookSilvery => '银色';

  @override
  String get lookNoir => '黑色电影';

  @override
  String get lookTealOrange => '青橙色调';

  @override
  String get lookBleachBypass => '留银';

  @override
  String get lookPunchy => '浓烈';

  @override
  String get lookCustom => '你自己的 LUT 文件';

  @override
  String get progressAnalyzing => '正在分析相机运动';

  @override
  String get progressMeasuringColors => '正在测量色彩';

  @override
  String get progressPreparing => '正在准备帧';

  @override
  String get progressEnhancing => '正在增强';

  @override
  String get progressPreview => '正在渲染预览';

  @override
  String get progressUpscaling => '正在放大';

  @override
  String get measuringMovie => '正在测量视频';

  @override
  String get renderingFirstPreview => '正在渲染首个预览';

  @override
  String get loadingClip => '正在加载片段';

  @override
  String get renderingPreviewClip => '正在渲染预览片段';

  @override
  String get play => '播放';

  @override
  String get pause => '暂停';

  @override
  String get resume => '继续';

  @override
  String get close => '关闭';

  @override
  String get original => '原始';

  @override
  String get enhanced => '增强后';

  @override
  String playPreview(int seconds) {
    return '播放 $seconds 秒预览';
  }

  @override
  String get backToStillFrame => '返回静态画面';

  @override
  String get exportingWholeMovie => '导出整个视频';

  @override
  String exportingRange(String start, String end) {
    return '导出 $start 至 $end';
  }

  @override
  String get startHere => '从这里开始';

  @override
  String get endHere => '到这里结束';

  @override
  String get exportWholeMovie => '导出整个视频';

  @override
  String get exportQueue => '导出队列';

  @override
  String get exportQueueHelp => '导出任务从上往下逐个进行。拖动可以调整顺序。';

  @override
  String get clearFinished => '清除已完成';

  @override
  String queueFromInto(String source, String folder) {
    return '从 $source 导出到 $folder';
  }

  @override
  String get cancelAndRemove => '取消并移除';

  @override
  String get remove => '移除';

  @override
  String timeLeft(String time) {
    return '剩余 $time';
  }

  @override
  String get queueStarting => '正在开始';

  @override
  String queueWaiting(int place, String duration) {
    return '等待中，排第 $place 位，视频时长 $duration';
  }

  @override
  String get statusPaused => '已暂停';

  @override
  String get statusDone => '已完成';

  @override
  String get statusFailed => '失败';

  @override
  String exportingFile(String file) {
    return '正在导出 $file';
  }

  @override
  String exportingFileBackground(String file) {
    return '正在后台导出 $file';
  }

  @override
  String pausedFile(String file) {
    return '已暂停 $file';
  }

  @override
  String pausedFileBackground(String file) {
    return '已暂停后台导出的 $file';
  }

  @override
  String get openAnotherMeanwhile => '你可以同时打开另一个视频';

  @override
  String framesPerSecond(String rate) {
    return '每秒 $rate 帧';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '队列中还有 $count 个',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '已保存 $path';
  }

  @override
  String get revealInFinder => '在访达中显示';

  @override
  String get revealInExplorer => '在文件资源管理器中显示';

  @override
  String get revealInFolder => '在文件夹中显示';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer $version 版已发布。';
  }

  @override
  String get download => '下载';

  @override
  String get fileTypeMovies => '视频';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return '$file 导出失败。';
  }

  @override
  String errorOpen(String file) {
    return '无法打开 $file。';
  }

  @override
  String errorLut(String file) {
    return '无法将 $file 用作滤镜。';
  }

  @override
  String get errorMeasure => '无法测量所选片段。';

  @override
  String get errorPreviewClip => '无法渲染预览片段。';

  @override
  String get errorPreview => '无法渲染预览。';

  @override
  String get errorOverwriteOriginal => '请换一个名称。原始视频永远不会被覆盖。';

  @override
  String errorQueueCollision(String file) {
    return '队列中已有另一个导出任务写入 $file。请换一个名称。';
  }

  @override
  String get reasonDv => '该文件包含 DV 视频。';

  @override
  String reasonSilentFilm(int rate) {
    return '无声，每秒 $rate 帧，类似胶片扫描。';
  }

  @override
  String reasonSoundFilm(int rate) {
    return '每秒 $rate 帧，类似有声胶片。';
  }

  @override
  String get reasonHeadSwitching => '底部几行有撕裂，类似录像带的磁头切换。';

  @override
  String reasonSlowCamera(int rate) {
    return '画面较小，每秒 $rate 帧，类似早期数码相机。';
  }

  @override
  String reasonCameraCodec(String codec) {
    return '画面较小，以 $codec 存储，类似早期数码相机。';
  }

  @override
  String get reasonTapeColorNoise => '色彩噪点与模拟录像带一样多。';

  @override
  String get reasonDvd => '该文件包含 MPEG-2 视频，类似 DVD。';

  @override
  String reasonSharp(int height) {
    return '清晰的 $height 线画面，没有录像带的痕迹。';
  }

  @override
  String get reasonStandardDefinition => '标清画面，通常来自 VHS。';

  @override
  String get reasonStandardDefinitionNoTape => '标清画面，没有录像带的痕迹，类似 DV。';

  @override
  String get durationUnderMinute => '不到一分钟';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 小时',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分钟',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get openMovie => '開啟影片';

  @override
  String get undoTooltip => '復原';

  @override
  String get redoTooltip => '重做';

  @override
  String get openAnotherMovie => '開啟其他影片';

  @override
  String get openAnotherMovieTooltip => '開啟並設定其他影片時，匯出會繼續在背景進行';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height，每秒 $frameRate 格';
  }

  @override
  String get addToExportQueue => '加入匯出佇列';

  @override
  String get exportEnhancedMovie => '匯出強化後的影片';

  @override
  String get aboutTooltip => '關於 Open Video Enhancer';

  @override
  String get language => '語言';

  @override
  String get languageSystemDefault => '系統預設';

  @override
  String exportFileName(String name) {
    return '$name 強化版';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return '採用 MIT 授權條款的免費開源軟體。隨附的工具各自保有其授權條款，列於「$viewLicenses」中。';
  }

  @override
  String aboutMadeBy(String author) {
    return '製作者：$author';
  }

  @override
  String get aboutWebsite => '網站';

  @override
  String get aboutSourceCode => '原始碼';

  @override
  String get welcomeTitle => '將影片拖放到這裡';

  @override
  String get welcomeDescription =>
      '無論是底片或 VHS 轉錄的影片，還是手機錄下的影片，都能清理乾淨，同時保留原始媒材的質感。';

  @override
  String get toolsTitle => '需要 ffmpeg';

  @override
  String get toolsBundledFailed =>
      'Open Video Enhancer 隨附的 ffmpeg 無法在這台電腦上啟動。你可以改為安裝自己的 ffmpeg。';

  @override
  String get toolsInstall =>
      'Open Video Enhancer 透過 ffmpeg 處理影片，這是一套免費開源的影片工具。請安裝包含 libvidstab 的版本（例如從 ffmpeg.org 下載），然後選擇它所在的資料夾。';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer 透過 ffmpeg 處理影片，這是一套免費開源的影片工具。請在「終端機」中執行以下指令，以 Homebrew 安裝完整版本：';

  @override
  String get toolsPlainFormula => '一般的 ffmpeg 套件也能使用，但防手震效果較簡單。';

  @override
  String get toolsCheckAgain => '重新檢查';

  @override
  String get toolsChooseFolder => '選擇 ffmpeg 所在的資料夾';

  @override
  String get navEnhance => '強化';

  @override
  String get navQueue => '佇列';

  @override
  String get sectionCleanup => '清理';

  @override
  String get sectionStabilize => '防手震';

  @override
  String get sectionCharacter => '質感';

  @override
  String get sectionDetail => '細節';

  @override
  String get sectionColor => '色彩';

  @override
  String get sectionFrame => '畫面邊緣';

  @override
  String get sectionSound => '聲音';

  @override
  String get sectionExportFormat => '匯出格式';

  @override
  String get sectionFilter => '濾鏡';

  @override
  String get noiseLabel => '雜訊';

  @override
  String get noiseHelp => '去除每一格都在變化的雜訊。';

  @override
  String get noiseMethodLabel => '降噪方式';

  @override
  String get noiseMethodHelp =>
      '「快速」會讓每一格向前一格平滑。「均衡」只對靜止不動的像素取平均。「最佳」會多做一次較慢的處理，在每一格內尋找相似的區域。「動態補償」會逐格追蹤畫面的移動，因此能去除更多顆粒而不產生殘影。';

  @override
  String get motionUnavailableNote =>
      '動態補償降噪需要 App 隨附的 VapourSynth，在 macOS 上需要 macOS 15 或以上版本。目前改用「最佳」。';

  @override
  String get colorNoiseLabel => '色彩雜訊';

  @override
  String get colorNoiseHelp => '平滑彩色斑點和色彩暈染，不影響亮度細節。';

  @override
  String get compressionBlocksLabel => '壓縮區塊';

  @override
  String get compressionBlocksHelp => '柔化低位元速率轉錄留下的區塊邊緣。';

  @override
  String get dustLabel => '灰塵和刮痕';

  @override
  String get dustHelp => '修復只出現在單一格的斑點。也可能去除快速移動的小細節。';

  @override
  String get flickerLabel => '閃爍';

  @override
  String get flickerHelp => '平衡逐格忽明忽暗的亮度。';

  @override
  String get flickerDetail => '平衡亮度';

  @override
  String get steadinessLabel => '穩定度';

  @override
  String get steadinessHelp => '平滑攝影機的晃動，也有助於降噪。';

  @override
  String get movingEdgesLabel => '移動的邊緣';

  @override
  String get movingEdgesHelp =>
      '「放大」會隱藏穩定後畫面移開時露出的邊緣。「填補」會在該處重複畫面，「保留黑邊」則直接顯示邊緣。';

  @override
  String get deshakeNote =>
      '目前使用的是簡易防手震。若要使用更穩定的兩階段處理，請使用含 libvidstab 的 ffmpeg，例如 Homebrew 的 ffmpeg-full。';

  @override
  String get keepTextureLabel => '保留質感';

  @override
  String get keepTextureHelp => '將部分原始顆粒和雜訊混合回畫面，避免畫面看起來像蠟一樣。';

  @override
  String get addGrainLabel => '加入顆粒';

  @override
  String get addGrainHelp => '在完成的畫面上疊加細緻的底片顆粒。';

  @override
  String get cadenceLabel => '原始節奏';

  @override
  String get cadenceHelp => '移除重複的影格，讓動作以影片錄製時的影格速率播放。';

  @override
  String get cadenceNone => '未發現重複的影格';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: '每 $cycle 格中有 1 格重複',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => '拍攝速度';

  @override
  String get recordedAtHelp =>
      '底片拍攝時的格率，8 釐米底片通常為 16 或 18。以較高格率掃描的底片播放太快；此設定讓畫面和聲音回到錄製時的速度。';

  @override
  String recordedAtRate(int rate) {
    return '每秒 $rate 格';
  }

  @override
  String get heightLabel => '高度';

  @override
  String get heightHelp => '匯出影片的高度。寬度會依畫面比例自動計算。';

  @override
  String get learnedUpscalingLabel => 'AI 放大';

  @override
  String get learnedUpscalingHelp =>
      '放大畫面時，由神經網路重新繪製眼睛、頭髮和邊緣等細節，並依此數值與一般放大的結果混合。處理速度很慢，大約需要影片長度的四倍或更久。建議設為 50 左右。';

  @override
  String get upscalingNoGpuNote => 'AI 放大無法在這台電腦的顯示卡上執行，因此改用一般放大。';

  @override
  String get upscalingMissingNote => 'AI 放大需要 App 隨附的 Real-ESRGAN，因此改用一般放大。';

  @override
  String get upscalingNoEnlargementNote => '所選的高度不會放大畫面，因此 AI 放大沒有作用。請選擇更大的高度。';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return '整部影片約需 $duration，共 $frames 格，每秒約 $rate 格。';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return '所選片段約需 $duration，共 $frames 格，每秒約 $rate 格。';
  }

  @override
  String get clarityLabel => '清晰度';

  @override
  String get clarityHelp => '提高相鄰區域之間的對比。';

  @override
  String get sharpenLabel => '銳利化';

  @override
  String get sharpenHelp => '在縮放後讓細小的邊緣更銳利。';

  @override
  String get restoreColorsLabel => '還原色彩';

  @override
  String get restoreColorsHelp => '逐一測量每個鏡頭，去除偏色並還原色調範圍，適用於褪色或偏色的底片。';

  @override
  String get whiteBalanceLabel => '白平衡';

  @override
  String get whiteBalanceHelp => '逐一場景將偏色校正為中性。';

  @override
  String get levelsLabel => '色階';

  @override
  String get levelsHelp => '將褪色的黑色和白色重新拉開。';

  @override
  String get warmthLabel => '色溫';

  @override
  String get brightnessLabel => '亮度';

  @override
  String get contrastLabel => '對比';

  @override
  String get saturationLabel => '飽和度';

  @override
  String get midtonesLabel => '中間調';

  @override
  String get midtonesHelp => '提高或降低亮度範圍的中間部分。';

  @override
  String get blackBordersLabel => '黑邊';

  @override
  String get blackBordersHelp => '裁切到有畫面的區域。';

  @override
  String get blackBordersNone => '未發現黑邊';

  @override
  String blackBordersFound(int width, int height) {
    return '畫面為 $width x $height';
  }

  @override
  String get rotateLabel => '旋轉';

  @override
  String get rotateHelp => '旋轉拍攝或掃描方向錯誤的畫面。黑邊和裁切依旋轉後的畫面計算。';

  @override
  String get rotateNone => '不旋轉';

  @override
  String get rotateClockwise => '順時針 90°';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '逆時針 90°';

  @override
  String get mirrorLabel => '鏡像';

  @override
  String get mirrorHelp => '左右翻轉畫面，用於從反面掃描的底片。';

  @override
  String get mirrorDetail => '左右互換';

  @override
  String get aspectLabel => '形狀';

  @override
  String get aspectHelp =>
      '整個畫面顯示的形狀。當人物看起來太瘦或太寬時更改它，例如被標示為 4:3 的寬螢幕 DV 和 DVD。';

  @override
  String get asStored => '維持原樣';

  @override
  String get trimTopLabel => '裁切上方';

  @override
  String get trimBottomLabel => '裁切下方';

  @override
  String get trimBottomHelp => '隱藏錄影帶底部閃爍的線條，或下一格底片的邊緣。';

  @override
  String get trimLeftLabel => '裁切左側';

  @override
  String get trimRightLabel => '裁切右側';

  @override
  String get deinterlaceLabel => '去交錯';

  @override
  String get deinterlaceHelp => '將交錯式影片的兩個圖場合併成完整的影格，保留影片流暢的動態。';

  @override
  String get deinterlaceAutomaticOn => '自動（開）';

  @override
  String get deinterlaceAutomaticOff => '自動（關）';

  @override
  String get formatLabel => '格式';

  @override
  String get qualityLabel => '畫質';

  @override
  String get qualityHelp => '畫質越高，保留的顆粒越多，檔案也越大。';

  @override
  String get encodingLabel => '編碼';

  @override
  String get filterLabel => '濾鏡';

  @override
  String get filterHelp => '為完成的畫面加上一種風格。濾鏡會在其他所有設定之後套用，並顯示在預覽中。';

  @override
  String get filterStrengthLabel => '強度';

  @override
  String get filterStrengthHelp => '濾鏡套用的強度。';

  @override
  String get lutNoFile => '未選擇檔案。';

  @override
  String get lutChooseFile => '選擇檔案';

  @override
  String get lutChangeFile => '更換檔案';

  @override
  String get soundNone => '這部影片沒有聲音，不需要清理。';

  @override
  String get channelsLabel => '聲道';

  @override
  String get channelsHelp => '當另一個聲道無聲、有嗡嗡聲或劈啪聲時，在兩側都使用同一個聲道，或把兩個聲道混成一個。';

  @override
  String get channelsAsRecorded => '維持錄製原樣';

  @override
  String get channelsLeft => '僅左聲道';

  @override
  String get channelsRight => '僅右聲道';

  @override
  String get channelsMix => '混合兩個聲道';

  @override
  String get rumbleLabel => '低頻隆隆聲';

  @override
  String get rumbleHelp => '去除風聲、手持操作和馬達造成的低沉隆隆聲。';

  @override
  String get rumbleDetail => '去除隆隆聲';

  @override
  String get humLabel => '電源嗡嗡聲';

  @override
  String get humHelp => '去除電網的嗡嗡聲及其泛音。「自動」會在停頓處偵測 50 Hz 或 60 Hz 的嗡嗡聲。';

  @override
  String get hissLabel => '嘶嘶聲';

  @override
  String get hissHelp => '依據最安靜片段中聽到的聲音，減弱錄音帶持續的嘶嘶聲。數值過高可能讓人聲變得單薄。';

  @override
  String get whistleLabel => '掃描線嘯聲';

  @override
  String get whistleHelp => '去除攝影機或電視的掃描線洩漏到聲音中的高頻嘯聲。';

  @override
  String get whistleDetail => '去除嘯聲';

  @override
  String whistleDetailFrequency(String frequency) {
    return '去除 $frequency Hz 嘯聲';
  }

  @override
  String get pausesLabel => '停頓';

  @override
  String get pausesHelp => '降低話語和聲音之間殘留的雜訊。';

  @override
  String get pausesDetail => '讓停頓更安靜';

  @override
  String get loudnessLabel => '響度';

  @override
  String get loudnessHelp =>
      '「匹配」會以固定增益將影片調整到一般音量，並保留安靜與大聲部分之間的差異。「平衡」還會提高安靜的部分、降低大聲的部分。';

  @override
  String get soundMeasuring => '正在測量聲音中的雜訊和嗡嗡聲。';

  @override
  String soundMeasuredNoHum(int floor) {
    return '底噪 $floor dB，未發現嗡嗡聲。';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return '底噪 $floor dB，發現 $frequency Hz 嗡嗡聲。';
  }

  @override
  String soundNotMeasured(int floor) {
    return '無法測量聲音，因此嘶嘶聲消除以 $floor dB 的底噪處理。';
  }

  @override
  String get presets => '預設集';

  @override
  String get enhancement => '強化程度';

  @override
  String get choosePreset => '選擇預設集';

  @override
  String get presetSuggested => '建議';

  @override
  String presetSuggestedFor(String reason) {
    return '建議用於這部影片。$reason';
  }

  @override
  String get adjustedByHand => '已手動調整';

  @override
  String get withFilter => '已套用濾鏡';

  @override
  String get backToPreset => '回到預設集';

  @override
  String get savePreset => '儲存預設集';

  @override
  String get deletePreset => '刪除預設集';

  @override
  String deletePresetQuestion(String name) {
    return '要刪除預設集「$name」嗎？';
  }

  @override
  String get cancel => '取消';

  @override
  String get delete => '刪除';

  @override
  String get save => '儲存';

  @override
  String get overwrite => '覆寫';

  @override
  String get presetName => '名稱';

  @override
  String get presetBuiltInError => '內建預設集無法覆寫。';

  @override
  String presetOverwrites(String name) {
    return '將覆寫你的預設集「$name」。';
  }

  @override
  String get mediumFilm => '8 釐米底片';

  @override
  String get mediumFilm16 => '16 釐米底片';

  @override
  String get mediumVideo8 => 'Video8 和 Hi8';

  @override
  String get mediumDigitalCamera => '早期數位相機';

  @override
  String get mediumRecent => '手機或新款相機';

  @override
  String get strengthGentle => '輕度';

  @override
  String get strengthBalanced => '適中';

  @override
  String get strengthStrong => '強力';

  @override
  String get denoiseFast => '快速';

  @override
  String get denoiseBalanced => '均衡';

  @override
  String get denoiseBest => '最佳';

  @override
  String get denoiseMotion => '動態補償';

  @override
  String get deinterlaceAutomatic => '自動';

  @override
  String get deinterlaceAlways => '一律';

  @override
  String get deinterlaceNever => '永不';

  @override
  String get edgesZoom => '放大';

  @override
  String get edgesFill => '填補';

  @override
  String get edgesBlack => '保留黑邊';

  @override
  String get humOff => '關';

  @override
  String get humAutomatic => '自動';

  @override
  String get loudnessOff => '關';

  @override
  String get loudnessMatch => '匹配';

  @override
  String get loudnessEvenOut => '平衡';

  @override
  String get heightOriginal => '原始';

  @override
  String codecHardware(String codec) {
    return '$codec（硬體）';
  }

  @override
  String get speedFast => '快速';

  @override
  String get speedBalanced => '均衡';

  @override
  String get speedSmallest => '檔案最小';

  @override
  String get lookGroupWarm => '暖色';

  @override
  String get lookGroupCool => '冷色';

  @override
  String get lookGroupVintage => '復古';

  @override
  String get lookGroupFilm => '底片';

  @override
  String get lookGroupBlackAndWhite => '黑白';

  @override
  String get lookGroupCinematic => '電影感';

  @override
  String get lookGroupVivid => '鮮豔';

  @override
  String get lookGroupCustom => '自訂';

  @override
  String get lookNone => '無';

  @override
  String get lookGoldenHour => '黃金時刻';

  @override
  String get lookSepia => '棕褐色';

  @override
  String get lookSunset => '日落';

  @override
  String get lookNordic => '北歐';

  @override
  String get lookMoonlight => '月光';

  @override
  String get lookArctic => '極地';

  @override
  String get lookFaded => '褪色';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => '七〇年代';

  @override
  String get lookInstant => '拍立得';

  @override
  String get lookSlideFilm => '正片';

  @override
  String get lookNegativeFilm => '負片';

  @override
  String get lookCrossProcessed => '交叉沖洗';

  @override
  String get lookNeutral => '中性';

  @override
  String get lookHighContrast => '高對比';

  @override
  String get lookSilvery => '銀色調';

  @override
  String get lookNoir => '黑色電影';

  @override
  String get lookTealOrange => '青橙色調';

  @override
  String get lookBleachBypass => '漂白略過';

  @override
  String get lookPunchy => '濃烈';

  @override
  String get lookCustom => '你自己的 LUT 檔案';

  @override
  String get progressAnalyzing => '正在分析攝影機移動';

  @override
  String get progressMeasuringColors => '正在測量色彩';

  @override
  String get progressPreparing => '正在準備影格';

  @override
  String get progressEnhancing => '正在強化';

  @override
  String get progressPreview => '正在算繪預覽';

  @override
  String get progressUpscaling => '正在放大';

  @override
  String get measuringMovie => '正在測量影片';

  @override
  String get renderingFirstPreview => '正在算繪第一個預覽';

  @override
  String get loadingClip => '正在載入片段';

  @override
  String get renderingPreviewClip => '正在算繪預覽片段';

  @override
  String get play => '播放';

  @override
  String get pause => '暫停';

  @override
  String get resume => '繼續';

  @override
  String get close => '關閉';

  @override
  String get original => '原始';

  @override
  String get enhanced => '強化後';

  @override
  String playPreview(int seconds) {
    return '播放 $seconds 秒預覽';
  }

  @override
  String get backToStillFrame => '回到靜態畫面';

  @override
  String get exportingWholeMovie => '匯出整部影片';

  @override
  String exportingRange(String start, String end) {
    return '匯出 $start 至 $end';
  }

  @override
  String get startHere => '從這裡開始';

  @override
  String get endHere => '到這裡結束';

  @override
  String get exportWholeMovie => '匯出整部影片';

  @override
  String get exportQueue => '匯出佇列';

  @override
  String get exportQueueHelp => '匯出工作會從上到下逐一進行。拖移即可調整順序。';

  @override
  String get clearFinished => '清除已完成';

  @override
  String queueFromInto(String source, String folder) {
    return '從 $source 匯出到 $folder';
  }

  @override
  String get cancelAndRemove => '取消並移除';

  @override
  String get remove => '移除';

  @override
  String timeLeft(String time) {
    return '剩餘 $time';
  }

  @override
  String get queueStarting => '正在開始';

  @override
  String queueWaiting(int place, String duration) {
    return '等待中，排第 $place 位，影片長度 $duration';
  }

  @override
  String get statusPaused => '已暫停';

  @override
  String get statusDone => '已完成';

  @override
  String get statusFailed => '失敗';

  @override
  String exportingFile(String file) {
    return '正在匯出 $file';
  }

  @override
  String exportingFileBackground(String file) {
    return '正在背景匯出 $file';
  }

  @override
  String pausedFile(String file) {
    return '已暫停 $file';
  }

  @override
  String pausedFileBackground(String file) {
    return '已暫停背景匯出的 $file';
  }

  @override
  String get openAnotherMeanwhile => '你可以同時開啟其他影片';

  @override
  String framesPerSecond(String rate) {
    return '每秒 $rate 格';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '佇列中還有 $count 個',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '已儲存 $path';
  }

  @override
  String get revealInFinder => '在 Finder 中顯示';

  @override
  String get revealInExplorer => '在檔案總管中顯示';

  @override
  String get revealInFolder => '在資料夾中顯示';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer $version 版已推出。';
  }

  @override
  String get download => '下載';

  @override
  String get fileTypeMovies => '影片';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return '$file 匯出失敗。';
  }

  @override
  String errorOpen(String file) {
    return '無法開啟 $file。';
  }

  @override
  String errorLut(String file) {
    return '無法將 $file 當作濾鏡使用。';
  }

  @override
  String get errorMeasure => '無法測量所選片段。';

  @override
  String get errorPreviewClip => '無法算繪預覽片段。';

  @override
  String get errorPreview => '無法算繪預覽。';

  @override
  String get errorOverwriteOriginal => '請換一個名稱。原始影片永遠不會被覆寫。';

  @override
  String errorQueueCollision(String file) {
    return '佇列中已有另一個匯出工作會寫入 $file。請換一個名稱。';
  }

  @override
  String get reasonDv => '這個檔案包含 DV 影片。';

  @override
  String reasonSilentFilm(int rate) {
    return '無聲，每秒 $rate 格，類似底片掃描。';
  }

  @override
  String reasonSoundFilm(int rate) {
    return '每秒 $rate 格，類似有聲底片。';
  }

  @override
  String get reasonHeadSwitching => '底部幾行有撕裂，類似錄影帶的磁頭切換。';

  @override
  String reasonSlowCamera(int rate) {
    return '畫面較小，每秒 $rate 格，類似早期數位相機。';
  }

  @override
  String reasonCameraCodec(String codec) {
    return '畫面較小，以 $codec 儲存，類似早期數位相機。';
  }

  @override
  String get reasonTapeColorNoise => '色彩雜訊與類比錄影帶一樣多。';

  @override
  String get reasonDvd => '這個檔案包含 MPEG-2 影片，類似 DVD。';

  @override
  String reasonSharp(int height) {
    return '清晰的 $height 線畫面，沒有錄影帶的痕跡。';
  }

  @override
  String get reasonStandardDefinition => '標準畫質的畫面，通常來自 VHS。';

  @override
  String get reasonStandardDefinitionNoTape => '標準畫質的畫面，沒有錄影帶的痕跡，類似 DV。';

  @override
  String get durationUnderMinute => '不到一分鐘';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 小時',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分鐘',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
