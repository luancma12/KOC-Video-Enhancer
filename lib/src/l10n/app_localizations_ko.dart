// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get openMovie => '동영상 열기';

  @override
  String get undoTooltip => '실행 취소';

  @override
  String get redoTooltip => '다시 실행';

  @override
  String get openAnotherMovie => '다른 동영상 열기';

  @override
  String get openAnotherMovieTooltip => '다른 동영상을 열고 설정하는 동안에도 내보내기는 계속됩니다';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, 초당 $frameRate프레임';
  }

  @override
  String get addToExportQueue => '내보내기 대기열에 추가';

  @override
  String get exportEnhancedMovie => '보정된 동영상 내보내기';

  @override
  String get aboutTooltip => 'Open Video Enhancer 정보';

  @override
  String get language => '언어';

  @override
  String get languageSystemDefault => '시스템 기본값';

  @override
  String exportFileName(String name) {
    return '$name 보정됨';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'MIT 라이선스로 배포되는 무료 오픈 소스 소프트웨어입니다. 함께 제공되는 도구에는 각각의 라이선스가 적용되며, \'$viewLicenses\'에서 확인할 수 있습니다.';
  }

  @override
  String aboutMadeBy(String author) {
    return '제작: $author';
  }

  @override
  String get aboutWebsite => '웹사이트';

  @override
  String get aboutSourceCode => '소스 코드';

  @override
  String get welcomeTitle => '여기에 동영상을 놓으세요';

  @override
  String get welcomeDescription =>
      '필름이나 VHS에서 옮긴 영상부터 휴대폰으로 찍은 동영상까지, 원래 매체의 느낌은 그대로 살리면서 깨끗하게 다듬어 줍니다.';

  @override
  String get toolsTitle => 'ffmpeg가 필요합니다';

  @override
  String get toolsBundledFailed =>
      'Open Video Enhancer에 포함된 ffmpeg를 이 컴퓨터에서 실행할 수 없습니다. 대신 ffmpeg를 직접 설치할 수 있습니다.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer는 무료 오픈 소스 동영상 도구인 ffmpeg로 작업합니다. ffmpeg.org 등에서 libvidstab이 포함된 빌드를 설치한 다음, 해당 폴더를 선택하세요.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer는 무료 오픈 소스 동영상 도구인 ffmpeg로 작업합니다. 터미널에서 다음 명령을 실행해 Homebrew로 전체 버전을 설치하세요:';

  @override
  String get toolsPlainFormula =>
      '기본 ffmpeg 포뮬러도 사용할 수 있지만, 흔들림 보정 방식이 더 단순해집니다.';

  @override
  String get toolsCheckAgain => '다시 확인';

  @override
  String get toolsChooseFolder => 'ffmpeg 폴더 선택';

  @override
  String get navEnhance => '보정';

  @override
  String get navQueue => '대기열';

  @override
  String get sectionCleanup => '정리';

  @override
  String get sectionStabilize => '흔들림 보정';

  @override
  String get sectionCharacter => '질감';

  @override
  String get sectionDetail => '디테일';

  @override
  String get sectionColor => '색상';

  @override
  String get sectionFrame => '화면';

  @override
  String get sectionSound => '오디오';

  @override
  String get sectionExportFormat => '내보내기 형식';

  @override
  String get sectionFilter => '필터';

  @override
  String get noiseLabel => '노이즈';

  @override
  String get noiseHelp => '프레임마다 달라지는 노이즈를 제거합니다.';

  @override
  String get noiseMethodLabel => '노이즈 제거 방식';

  @override
  String get noiseMethodHelp =>
      '\'빠름\'은 각 프레임을 이전 프레임에 가깝게 부드럽게 만듭니다. \'균형\'은 움직이지 않는 픽셀만 평균합니다. \'고품질\'은 각 프레임 안에서 비슷한 부분을 찾는 느린 처리를 추가합니다. \'움직임 보정\'은 프레임 사이의 움직임을 따라가므로 번짐 없이 훨씬 더 많은 그레인을 제거합니다.';

  @override
  String get motionUnavailableNote =>
      '움직임 보정 노이즈 제거에는 앱에 포함된 VapourSynth가 필요하며, macOS에서는 macOS 15 이상이 필요합니다. 대신 \'고품질\'을 사용합니다.';

  @override
  String get colorNoiseLabel => '색상 노이즈';

  @override
  String get colorNoiseHelp => '밝기 디테일은 건드리지 않고 색 얼룩과 번짐을 부드럽게 만듭니다.';

  @override
  String get compressionBlocksLabel => '압축 블록';

  @override
  String get compressionBlocksHelp => '낮은 비트레이트로 옮긴 영상에 남은 블록 경계를 부드럽게 합니다.';

  @override
  String get dustLabel => '먼지와 긁힘';

  @override
  String get dustHelp => '한 프레임에만 나타나는 점을 복구합니다. 빠르게 움직이는 작은 디테일까지 지워질 수 있습니다.';

  @override
  String get flickerLabel => '깜빡임';

  @override
  String get flickerHelp => '프레임마다 출렁이는 밝기를 고르게 맞춥니다.';

  @override
  String get flickerDetail => '밝기 고르게 맞추기';

  @override
  String get steadinessLabel => '안정화';

  @override
  String get steadinessHelp => '흔들리는 카메라를 부드럽게 잡아 주며, 노이즈 제거에도 도움이 됩니다.';

  @override
  String get movingEdgesLabel => '가장자리 처리';

  @override
  String get movingEdgesHelp =>
      '\'확대\'는 안정화된 화면이 움직이면서 드러나는 가장자리를 숨깁니다. \'채우기\'는 그 부분을 화면을 늘여 채우고, \'검게 두기\'는 그대로 보여 줍니다.';

  @override
  String get deshakeNote =>
      '단순한 흔들림 보정을 사용하고 있습니다. 더 안정적인 2패스 방식을 사용하려면 Homebrew의 ffmpeg-full처럼 libvidstab이 포함된 ffmpeg를 사용하세요.';

  @override
  String get keepTextureLabel => '질감 유지';

  @override
  String get keepTextureHelp => '원본의 그레인과 노이즈를 일부 다시 섞어 화면이 밀랍처럼 뭉개지지 않게 합니다.';

  @override
  String get addGrainLabel => '그레인 추가';

  @override
  String get addGrainHelp => '완성된 화면 위에 필름 같은 고운 그레인을 입힙니다.';

  @override
  String get cadenceLabel => '원래 프레임 속도';

  @override
  String get cadenceHelp => '반복된 프레임을 없애 촬영 당시의 프레임 속도로 움직임이 재생되게 합니다.';

  @override
  String get cadenceNone => '반복된 프레임이 없습니다';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: '$cycle프레임 중 1프레임이 반복됨',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => '촬영 속도';

  @override
  String get recordedAtHelp =>
      '필름을 촬영한 프레임 속도로, 8mm는 보통 16이나 18입니다. 더 높은 프레임 속도로 스캔한 필름은 너무 빨리 재생되는데, 이 설정은 화면과 소리를 녹화된 속도로 되돌립니다.';

  @override
  String recordedAtRate(int rate) {
    return '초당 $rate프레임';
  }

  @override
  String get heightLabel => '높이';

  @override
  String get heightHelp => '내보낼 동영상의 높이입니다. 너비는 화면 비율에 따라 정해집니다.';

  @override
  String get learnedUpscalingLabel => 'AI 업스케일링';

  @override
  String get learnedUpscalingHelp =>
      '화면을 확대할 때 신경망이 눈, 머리카락, 윤곽 같은 세밀한 디테일을 다시 그리고, 그 결과를 일반 확대와 이 비율로 섞습니다. 처리 속도가 느려 동영상 재생 시간의 약 4배 이상이 걸립니다. 50 정도가 가장 좋습니다.';

  @override
  String get upscalingNoGpuNote =>
      '이 컴퓨터의 그래픽 프로세서에서 AI 업스케일링을 실행할 수 없어 일반 확대를 사용합니다.';

  @override
  String get upscalingMissingNote =>
      'AI 업스케일링에는 앱에 포함된 Real-ESRGAN이 필요하므로 일반 확대를 사용합니다.';

  @override
  String get upscalingNoEnlargementNote =>
      '선택한 높이로는 화면이 확대되지 않으므로 AI 업스케일링이 적용되지 않습니다. 더 큰 높이를 선택하세요.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return '동영상 전체를 처리하는 데 약 $duration 걸립니다($frames프레임, 초당 약 $rate프레임).';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return '선택한 구간을 처리하는 데 약 $duration 걸립니다($frames프레임, 초당 약 $rate프레임).';
  }

  @override
  String get clarityLabel => '부분 대비';

  @override
  String get clarityHelp => '인접한 영역 사이의 대비를 높입니다.';

  @override
  String get sharpenLabel => '선명하게';

  @override
  String get sharpenHelp => '크기를 조정한 후 세밀한 윤곽을 선명하게 합니다.';

  @override
  String get restoreColorsLabel => '색 복원';

  @override
  String get restoreColorsHelp =>
      '장면마다 측정해 색 틀어짐을 없애고 계조를 되살립니다. 바래거나 색이 낀 필름에 알맞습니다.';

  @override
  String get whiteBalanceLabel => '화이트 밸런스';

  @override
  String get whiteBalanceHelp => '장면마다 색 틀어짐을 중립에 가깝게 되돌립니다.';

  @override
  String get levelsLabel => '레벨';

  @override
  String get levelsHelp => '바랜 검정과 흰색을 다시 넓게 펼칩니다.';

  @override
  String get warmthLabel => '따뜻함';

  @override
  String get brightnessLabel => '밝기';

  @override
  String get contrastLabel => '대비';

  @override
  String get saturationLabel => '채도';

  @override
  String get midtonesLabel => '중간 톤';

  @override
  String get midtonesHelp => '밝기 범위의 중간 부분을 올리거나 내립니다.';

  @override
  String get blackBordersLabel => '검은 테두리';

  @override
  String get blackBordersHelp => '화면이 있는 영역만 남기고 잘라냅니다.';

  @override
  String get blackBordersNone => '테두리가 없습니다';

  @override
  String blackBordersFound(int width, int height) {
    return '화면 크기 $width x $height';
  }

  @override
  String get rotateLabel => '회전';

  @override
  String get rotateHelp => '거꾸로 촬영되거나 스캔된 화면을 돌립니다. 검은 테두리와 자르기는 돌린 화면을 따릅니다.';

  @override
  String get rotateNone => '없음';

  @override
  String get rotateClockwise => '시계 방향 90°';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '반시계 방향 90°';

  @override
  String get mirrorLabel => '좌우 반전';

  @override
  String get mirrorHelp => '반대쪽에서 스캔한 필름을 위해 화면을 좌우로 뒤집습니다.';

  @override
  String get mirrorDetail => '왼쪽과 오른쪽 바꾸기';

  @override
  String get aspectLabel => '모양';

  @override
  String get aspectHelp =>
      '전체 프레임이 표시되는 모양입니다. 4:3으로 표시된 와이드스크린 DV와 DVD처럼 사람이 너무 마르거나 넓어 보일 때 바꾸세요.';

  @override
  String get asStored => '저장된 그대로';

  @override
  String get trimTopLabel => '위쪽 자르기';

  @override
  String get trimBottomLabel => '아래쪽 자르기';

  @override
  String get trimBottomHelp => '테이프 아래쪽에서 깜빡이는 선이나 다음 필름 프레임의 가장자리를 가립니다.';

  @override
  String get trimLeftLabel => '왼쪽 자르기';

  @override
  String get trimRightLabel => '오른쪽 자르기';

  @override
  String get deinterlaceLabel => '디인터레이스';

  @override
  String get deinterlaceHelp =>
      '인터레이스 영상의 두 필드를 완전한 프레임으로 바꾸어 비디오 특유의 부드러운 움직임을 유지합니다.';

  @override
  String get deinterlaceAutomaticOn => '자동(켬)';

  @override
  String get deinterlaceAutomaticOff => '자동(끔)';

  @override
  String get formatLabel => '형식';

  @override
  String get qualityLabel => '품질';

  @override
  String get qualityHelp => '품질이 높을수록 그레인이 더 많이 남고 파일이 커집니다.';

  @override
  String get encodingLabel => '인코딩';

  @override
  String get filterLabel => '필터';

  @override
  String get filterHelp =>
      '완성된 화면에 분위기를 더합니다. 다른 모든 설정 다음에 적용되며 미리 보기에도 표시됩니다.';

  @override
  String get filterStrengthLabel => '강도';

  @override
  String get filterStrengthHelp => '필터를 적용하는 강도입니다.';

  @override
  String get lutNoFile => '선택한 파일이 없습니다.';

  @override
  String get lutChooseFile => '파일 선택';

  @override
  String get lutChangeFile => '파일 변경';

  @override
  String get soundNone => '이 동영상에는 소리가 없어 정리할 것이 없습니다.';

  @override
  String get channelsLabel => '채널';

  @override
  String get channelsHelp =>
      '한쪽 채널이 조용하거나 험이나 잡음이 있으면 다른 채널을 양쪽에 쓰거나, 두 채널을 하나로 섞습니다.';

  @override
  String get channelsAsRecorded => '녹음된 그대로';

  @override
  String get channelsLeft => '왼쪽만';

  @override
  String get channelsRight => '오른쪽만';

  @override
  String get channelsMix => '둘 다 섞기';

  @override
  String get rumbleLabel => '저음 소음';

  @override
  String get rumbleHelp => '바람, 기기를 만지는 소리, 모터에서 생기는 낮은 울림을 제거합니다.';

  @override
  String get rumbleDetail => '저음 소음 제거';

  @override
  String get humLabel => '전원 험';

  @override
  String get humHelp =>
      '전력망에서 생기는 험과 그 배음을 제거합니다. \'자동\'은 조용한 구간에서 50 Hz 또는 60 Hz 험을 찾아냅니다.';

  @override
  String get hissLabel => '히스 노이즈';

  @override
  String get hissHelp =>
      '테이프의 가장 조용한 구간에서 들리는 일정한 히스 노이즈를 줄입니다. 값이 높으면 목소리가 가늘게 들릴 수 있습니다.';

  @override
  String get whistleLabel => '주사선 잡음';

  @override
  String get whistleHelp => '비디오카메라나 TV의 주사선에서 소리로 새어 들어오는 높은 \'삐\' 소리를 제거합니다.';

  @override
  String get whistleDetail => '고음 잡음 제거';

  @override
  String whistleDetailFrequency(String frequency) {
    return '$frequency Hz 고음 잡음 제거';
  }

  @override
  String get pausesLabel => '무음 구간';

  @override
  String get pausesHelp => '말과 소리 사이에 남는 잡음을 줄입니다.';

  @override
  String get pausesDetail => '무음 구간 조용하게';

  @override
  String get loudnessLabel => '음량';

  @override
  String get loudnessHelp =>
      '\'맞추기\'는 고정된 게인 하나로 동영상을 일반적인 음량에 맞추며, 조용한 부분과 큰 부분의 차이는 유지합니다. \'고르게\'는 조용한 부분은 키우고 큰 부분은 줄이기까지 합니다.';

  @override
  String get soundMeasuring => '소리의 잡음과 험을 측정하는 중입니다.';

  @override
  String soundMeasuredNoHum(int floor) {
    return '노이즈 플로어 $floor dB, 험이 없습니다.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return '노이즈 플로어 $floor dB, $frequency Hz 험이 있습니다.';
  }

  @override
  String soundNotMeasured(int floor) {
    return '소리를 측정할 수 없어 히스 노이즈 감소에 노이즈 플로어를 $floor dB로 가정합니다.';
  }

  @override
  String get presets => '프리셋';

  @override
  String get enhancement => '보정 강도';

  @override
  String get choosePreset => '프리셋 선택';

  @override
  String get presetSuggested => '추천';

  @override
  String presetSuggestedFor(String reason) {
    return '이 동영상에 추천합니다. $reason';
  }

  @override
  String get adjustedByHand => '직접 조정함';

  @override
  String get withFilter => '필터 적용됨';

  @override
  String get backToPreset => '프리셋으로 되돌리기';

  @override
  String get savePreset => '프리셋 저장';

  @override
  String get deletePreset => '프리셋 삭제';

  @override
  String deletePresetQuestion(String name) {
    return '\'$name\' 프리셋을 삭제할까요?';
  }

  @override
  String get cancel => '취소';

  @override
  String get delete => '삭제';

  @override
  String get save => '저장';

  @override
  String get overwrite => '덮어쓰기';

  @override
  String get presetName => '이름';

  @override
  String get presetBuiltInError => '기본 제공 프리셋은 덮어쓸 수 없습니다.';

  @override
  String presetOverwrites(String name) {
    return '내 프리셋 \'$name\'을(를) 덮어씁니다.';
  }

  @override
  String get mediumFilm => '8 mm 필름';

  @override
  String get mediumFilm16 => '16 mm 필름';

  @override
  String get mediumVideo8 => 'Video8 및 Hi8';

  @override
  String get mediumDigitalCamera => '초기 디지털 카메라';

  @override
  String get mediumRecent => '휴대폰 또는 최신 카메라';

  @override
  String get strengthGentle => '약하게';

  @override
  String get strengthBalanced => '보통';

  @override
  String get strengthStrong => '강하게';

  @override
  String get denoiseFast => '빠름';

  @override
  String get denoiseBalanced => '균형';

  @override
  String get denoiseBest => '고품질';

  @override
  String get denoiseMotion => '움직임 보정';

  @override
  String get deinterlaceAutomatic => '자동';

  @override
  String get deinterlaceAlways => '항상';

  @override
  String get deinterlaceNever => '안 함';

  @override
  String get edgesZoom => '확대';

  @override
  String get edgesFill => '채우기';

  @override
  String get edgesBlack => '검게 두기';

  @override
  String get humOff => '끔';

  @override
  String get humAutomatic => '자동';

  @override
  String get loudnessOff => '끔';

  @override
  String get loudnessMatch => '맞추기';

  @override
  String get loudnessEvenOut => '고르게';

  @override
  String get heightOriginal => '원본';

  @override
  String codecHardware(String codec) {
    return '$codec(하드웨어)';
  }

  @override
  String get speedFast => '빠름';

  @override
  String get speedBalanced => '균형';

  @override
  String get speedSmallest => '최소 크기';

  @override
  String get lookGroupWarm => '따뜻한 톤';

  @override
  String get lookGroupCool => '차가운 톤';

  @override
  String get lookGroupVintage => '빈티지';

  @override
  String get lookGroupFilm => '필름';

  @override
  String get lookGroupBlackAndWhite => '흑백';

  @override
  String get lookGroupCinematic => '시네마틱';

  @override
  String get lookGroupVivid => '선명한 색';

  @override
  String get lookGroupCustom => '사용자 지정';

  @override
  String get lookNone => '없음';

  @override
  String get lookGoldenHour => '골든 아워';

  @override
  String get lookSepia => '세피아';

  @override
  String get lookSunset => '노을';

  @override
  String get lookNordic => '북유럽';

  @override
  String get lookMoonlight => '달빛';

  @override
  String get lookArctic => '북극';

  @override
  String get lookFaded => '빛바랜';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => '70년대';

  @override
  String get lookInstant => '인스턴트 사진';

  @override
  String get lookSlideFilm => '슬라이드 필름';

  @override
  String get lookNegativeFilm => '네거티브 필름';

  @override
  String get lookCrossProcessed => '크로스 프로세스';

  @override
  String get lookNeutral => '뉴트럴';

  @override
  String get lookHighContrast => '고대비';

  @override
  String get lookSilvery => '은빛';

  @override
  String get lookNoir => '누아르';

  @override
  String get lookTealOrange => '틸 앤 오렌지';

  @override
  String get lookBleachBypass => '블리치 바이패스';

  @override
  String get lookPunchy => '강렬함';

  @override
  String get lookCustom => '내 LUT 파일';

  @override
  String get progressAnalyzing => '카메라 움직임 분석 중';

  @override
  String get progressMeasuringColors => '색상 측정 중';

  @override
  String get progressPreparing => '프레임 준비 중';

  @override
  String get progressEnhancing => '보정 중';

  @override
  String get progressPreview => '미리 보기 렌더링 중';

  @override
  String get progressUpscaling => '업스케일링 중';

  @override
  String get measuringMovie => '동영상 측정 중';

  @override
  String get renderingFirstPreview => '첫 미리 보기 렌더링 중';

  @override
  String get loadingClip => '클립 불러오는 중';

  @override
  String get renderingPreviewClip => '미리 보기 클립 렌더링 중';

  @override
  String get play => '재생';

  @override
  String get pause => '일시 정지';

  @override
  String get resume => '재개';

  @override
  String get close => '닫기';

  @override
  String get original => '원본';

  @override
  String get enhanced => '보정본';

  @override
  String playPreview(int seconds) {
    return '$seconds초 미리 보기 재생';
  }

  @override
  String get backToStillFrame => '정지 화면으로 돌아가기';

  @override
  String get exportingWholeMovie => '동영상 전체를 내보냅니다';

  @override
  String exportingRange(String start, String end) {
    return '$start~$end 구간을 내보냅니다';
  }

  @override
  String get startHere => '여기서 시작';

  @override
  String get endHere => '여기서 끝';

  @override
  String get exportWholeMovie => '동영상 전체 내보내기';

  @override
  String get exportQueue => '내보내기 대기열';

  @override
  String get exportQueueHelp => '내보내기는 위에서부터 하나씩 진행됩니다. 드래그해서 순서를 바꿀 수 있습니다.';

  @override
  String get clearFinished => '완료 항목 지우기';

  @override
  String queueFromInto(String source, String folder) {
    return '원본: $source, 저장 위치: $folder';
  }

  @override
  String get cancelAndRemove => '취소 후 제거';

  @override
  String get remove => '제거';

  @override
  String timeLeft(String time) {
    return '$time 남음';
  }

  @override
  String get queueStarting => '시작하는 중';

  @override
  String queueWaiting(int place, String duration) {
    return '대기 중, $place번째, 동영상 길이 $duration';
  }

  @override
  String get statusPaused => '일시 정지됨';

  @override
  String get statusDone => '완료';

  @override
  String get statusFailed => '실패';

  @override
  String exportingFile(String file) {
    return '$file 내보내는 중';
  }

  @override
  String exportingFileBackground(String file) {
    return '백그라운드에서 $file 내보내는 중';
  }

  @override
  String pausedFile(String file) {
    return '$file 일시 정지됨';
  }

  @override
  String pausedFileBackground(String file) {
    return '백그라운드의 $file 일시 정지됨';
  }

  @override
  String get openAnotherMeanwhile => '그동안 다른 동영상을 열 수 있습니다';

  @override
  String framesPerSecond(String rate) {
    return '초당 $rate프레임';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '대기열에 $count개 더 있음',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path 저장됨';
  }

  @override
  String get revealInFinder => 'Finder에서 보기';

  @override
  String get revealInExplorer => '파일 탐색기에서 보기';

  @override
  String get revealInFolder => '폴더에서 보기';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer $version 버전을 사용할 수 있습니다.';
  }

  @override
  String get download => '다운로드';

  @override
  String get fileTypeMovies => '동영상';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return '$file 내보내기에 실패했습니다.';
  }

  @override
  String errorOpen(String file) {
    return '$file 파일을 열 수 없습니다.';
  }

  @override
  String errorLut(String file) {
    return '$file 파일을 필터로 사용할 수 없습니다.';
  }

  @override
  String get errorMeasure => '선택한 구간을 측정할 수 없습니다.';

  @override
  String get errorPreviewClip => '미리 보기 클립을 렌더링할 수 없습니다.';

  @override
  String get errorPreview => '미리 보기를 렌더링할 수 없습니다.';

  @override
  String get errorOverwriteOriginal => '다른 이름을 선택하세요. 원본 동영상은 절대 덮어쓰지 않습니다.';

  @override
  String errorQueueCollision(String file) {
    return '대기열의 다른 내보내기 작업이 이미 $file 파일에 저장하도록 되어 있습니다. 다른 이름을 선택하세요.';
  }

  @override
  String get reasonDv => '파일에 DV 영상이 들어 있습니다.';

  @override
  String reasonSilentFilm(int rate) {
    return '소리 없이 초당 $rate프레임으로, 필름 스캔과 비슷합니다.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return '초당 $rate프레임으로, 유성 필름과 비슷합니다.';
  }

  @override
  String get reasonHeadSwitching => '맨 아래 줄이 비디오테이프의 헤드 스위칭처럼 찢어져 있습니다.';

  @override
  String reasonSlowCamera(int rate) {
    return '초당 $rate프레임의 작은 화면으로, 초기 디지털 카메라와 비슷합니다.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return '$codec 형식으로 저장된 작은 화면으로, 초기 디지털 카메라와 비슷합니다.';
  }

  @override
  String get reasonTapeColorNoise => '색상 노이즈가 아날로그 비디오테이프만큼 많습니다.';

  @override
  String get reasonDvd => '파일에 DVD처럼 MPEG-2 영상이 들어 있습니다.';

  @override
  String reasonSharp(int height) {
    return '테이프 흔적이 없는 $height줄의 선명한 화면입니다.';
  }

  @override
  String get reasonStandardDefinition => '표준 화질 화면으로, 대부분 VHS에서 옮긴 영상입니다.';

  @override
  String get reasonStandardDefinitionNoTape =>
      '테이프 흔적이 없는 표준 화질 화면으로, DV와 비슷합니다.';

  @override
  String get durationUnderMinute => '1분 미만';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
