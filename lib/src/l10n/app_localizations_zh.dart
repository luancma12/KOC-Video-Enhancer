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
