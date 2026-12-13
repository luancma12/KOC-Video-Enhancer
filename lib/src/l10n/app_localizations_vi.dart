// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get openMovie => 'Mở video';

  @override
  String get undoTooltip => 'Hoàn tác';

  @override
  String get redoTooltip => 'Làm lại';

  @override
  String get openAnotherMovie => 'Mở video khác';

  @override
  String get openAnotherMovieTooltip =>
      'Việc xuất vẫn tiếp tục trong khi bạn mở và thiết lập một video khác';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate khung hình/giây';
  }

  @override
  String get addToExportQueue => 'Thêm vào hàng đợi xuất';

  @override
  String get exportEnhancedMovie => 'Xuất video đã cải thiện';

  @override
  String get aboutTooltip => 'Giới thiệu Open Video Enhancer';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get languageSystemDefault => 'Theo hệ thống';

  @override
  String exportFileName(String name) {
    return '$name đã cải thiện';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Miễn phí và mã nguồn mở theo giấy phép MIT. Các công cụ đi kèm giữ giấy phép riêng của chúng, được liệt kê trong “$viewLicenses”.';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Tạo bởi $author';
  }

  @override
  String get aboutWebsite => 'Trang web';

  @override
  String get aboutSourceCode => 'Mã nguồn';

  @override
  String get welcomeTitle => 'Thả video vào đây';

  @override
  String get welcomeDescription =>
      'Mọi video, từ bản chuyển từ phim nhựa hay băng VHS đến video quay bằng điện thoại, đều được làm sạch mà không mất đi chất riêng của phương tiện đã ghi lại nó.';

  @override
  String get toolsTitle => 'Cần có ffmpeg';

  @override
  String get toolsBundledFailed =>
      'Không thể khởi động ffmpeg đi kèm Open Video Enhancer trên máy tính này. Bạn có thể cài đặt bản ffmpeg của riêng mình để thay thế.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer xử lý video bằng ffmpeg, một công cụ video miễn phí và mã nguồn mở. Hãy cài đặt một bản dựng có libvidstab, chẳng hạn từ ffmpeg.org, rồi chọn thư mục chứa nó.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer xử lý video bằng ffmpeg, một công cụ video miễn phí và mã nguồn mở. Hãy cài đặt bản đầy đủ qua Homebrew bằng cách chạy lệnh sau trong Terminal:';

  @override
  String get toolsPlainFormula =>
      'Formula ffmpeg thông thường cũng dùng được, nhưng với cách chống rung đơn giản hơn.';

  @override
  String get toolsCheckAgain => 'Kiểm tra lại';

  @override
  String get toolsChooseFolder => 'Chọn thư mục chứa ffmpeg';

  @override
  String get navEnhance => 'Cải thiện';

  @override
  String get navQueue => 'Hàng đợi';

  @override
  String get sectionCleanup => 'Làm sạch';

  @override
  String get sectionStabilize => 'Chống rung';

  @override
  String get sectionCharacter => 'Chất riêng';

  @override
  String get sectionDetail => 'Chi tiết';

  @override
  String get sectionColor => 'Màu sắc';

  @override
  String get sectionFrame => 'Khuôn hình';

  @override
  String get sectionSound => 'Âm thanh';

  @override
  String get sectionExportFormat => 'Định dạng xuất';

  @override
  String get sectionFilter => 'Bộ lọc';

  @override
  String get noiseLabel => 'Nhiễu';

  @override
  String get noiseHelp => 'Loại bỏ nhiễu thay đổi theo từng khung hình.';

  @override
  String get noiseMethodLabel => 'Cách khử nhiễu';

  @override
  String get noiseMethodHelp =>
      'Nhanh làm mượt mỗi khung hình theo khung hình trước đó. Cân bằng chỉ lấy trung bình các điểm ảnh đứng yên. Tốt nhất thêm một lượt xử lý chậm hơn để tìm các vùng giống nhau trong mỗi khung hình. Bù chuyển động bám theo chuyển động giữa các khung hình, nên loại bỏ được nhiều hạt hơn hẳn mà không gây nhòe.';

  @override
  String get motionUnavailableNote =>
      'Khử nhiễu bù chuyển động cần VapourSynth đi kèm ứng dụng, và trên macOS cần macOS 15 trở lên. Chế độ Tốt nhất sẽ được dùng thay thế.';

  @override
  String get colorNoiseLabel => 'Nhiễu màu';

  @override
  String get colorNoiseHelp =>
      'Làm mượt các đốm màu và vệt nhòe màu mà không ảnh hưởng đến chi tiết độ sáng.';

  @override
  String get compressionBlocksLabel => 'Khối nén';

  @override
  String get compressionBlocksHelp =>
      'Làm mềm các cạnh khối do bản chuyển có bitrate thấp để lại.';

  @override
  String get dustLabel => 'Bụi và vết xước';

  @override
  String get dustHelp =>
      'Sửa các đốm chỉ xuất hiện trên một khung hình. Cũng có thể xóa mất các chi tiết nhỏ chuyển động nhanh.';

  @override
  String get flickerLabel => 'Nhấp nháy';

  @override
  String get flickerHelp => 'Làm đều độ sáng bị dao động giữa các khung hình.';

  @override
  String get flickerDetail => 'Làm đều độ sáng';

  @override
  String get steadinessLabel => 'Độ ổn định';

  @override
  String get steadinessHelp =>
      'Làm mượt chuyển động rung của máy quay, đồng thời giúp khử nhiễu tốt hơn.';

  @override
  String get movingEdgesLabel => 'Xử lý viền';

  @override
  String get movingEdgesHelp =>
      'Phóng to sẽ ẩn các viền lộ ra khi hình ảnh đã chống rung dịch đi. Lấp đầy lặp lại hình ảnh ở đó, còn Để đen sẽ để lộ các viền đó.';

  @override
  String get deshakeNote =>
      'Đang dùng cách chống rung đơn giản hơn. Hãy dùng ffmpeg có libvidstab, chẳng hạn ffmpeg-full từ Homebrew, để có phương pháp hai lượt ổn định hơn.';

  @override
  String get keepTextureLabel => 'Giữ kết cấu';

  @override
  String get keepTextureHelp =>
      'Trộn lại một phần hạt và nhiễu gốc để hình ảnh không bị bệt như sáp.';

  @override
  String get addGrainLabel => 'Thêm hạt';

  @override
  String get addGrainHelp =>
      'Phủ một lớp hạt mịn giống phim nhựa lên hình ảnh hoàn chỉnh.';

  @override
  String get cadenceLabel => 'Nhịp khung gốc';

  @override
  String get cadenceHelp =>
      'Bỏ các khung hình lặp lại để chuyển động chạy đúng tốc độ khung hình lúc quay.';

  @override
  String get cadenceNone => 'Không tìm thấy khung hình lặp';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Cứ $cycle khung hình có một khung lặp',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Quay ở tốc độ';

  @override
  String get recordedAtHelp =>
      'Tốc độ khung hình khi quay phim, thường là 16 hoặc 18 với phim 8 mm. Phim được quét ở tốc độ khung hình cao hơn sẽ chạy quá nhanh; tùy chọn này đưa hình và tiếng về tốc độ lúc ghi.';

  @override
  String recordedAtRate(int rate) {
    return '$rate khung hình/giây';
  }

  @override
  String get heightLabel => 'Chiều cao';

  @override
  String get heightHelp =>
      'Chiều cao của video xuất ra. Chiều rộng được tính theo tỷ lệ của hình ảnh.';

  @override
  String get learnedUpscalingLabel => 'Phóng to bằng AI';

  @override
  String get learnedUpscalingHelp =>
      'Một mạng nơ-ron vẽ lại các chi tiết nhỏ như mắt, tóc và đường viền khi phóng to hình ảnh, rồi trộn với cách phóng to thông thường theo mức này. Quá trình này chậm, mất khoảng gấp bốn lần thời lượng video hoặc lâu hơn. Tốt nhất là khoảng 50.';

  @override
  String get upscalingNoGpuNote =>
      'Không thể chạy phóng to bằng AI trên bộ xử lý đồ họa của máy tính này, nên cách phóng to thông thường sẽ được dùng.';

  @override
  String get upscalingMissingNote =>
      'Phóng to bằng AI cần Real-ESRGAN đi kèm ứng dụng, nên cách phóng to thông thường sẽ được dùng.';

  @override
  String get upscalingNoEnlargementNote =>
      'Chiều cao đã chọn không làm hình ảnh lớn hơn, nên phóng to bằng AI không có tác dụng. Hãy chọn chiều cao lớn hơn.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Mất khoảng $duration cho cả video, $frames khung hình với tốc độ khoảng $rate khung hình/giây.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Mất khoảng $duration cho đoạn đã chọn, $frames khung hình với tốc độ khoảng $rate khung hình/giây.';
  }

  @override
  String get clarityLabel => 'Độ trong';

  @override
  String get clarityHelp => 'Tăng độ tương phản giữa các vùng lân cận.';

  @override
  String get sharpenLabel => 'Làm nét';

  @override
  String get sharpenHelp => 'Làm nét các cạnh nhỏ sau khi thay đổi kích thước.';

  @override
  String get restoreColorsLabel => 'Phục hồi màu';

  @override
  String get restoreColorsHelp =>
      'Đo từng cảnh quay, loại bỏ ám màu và khôi phục dải tông màu, dành cho phim bị phai hoặc ngả màu.';

  @override
  String get whiteBalanceLabel => 'Cân bằng trắng';

  @override
  String get whiteBalanceHelp => 'Đưa ám màu về trung tính, theo từng cảnh.';

  @override
  String get levelsLabel => 'Mức sáng';

  @override
  String get levelsHelp => 'Kéo giãn lại màu đen và trắng bị phai.';

  @override
  String get warmthLabel => 'Độ ấm';

  @override
  String get brightnessLabel => 'Độ sáng';

  @override
  String get contrastLabel => 'Độ tương phản';

  @override
  String get saturationLabel => 'Độ bão hòa';

  @override
  String get midtonesLabel => 'Tông trung';

  @override
  String get midtonesHelp => 'Nâng hoặc hạ phần giữa của dải độ sáng.';

  @override
  String get blackBordersLabel => 'Viền đen';

  @override
  String get blackBordersHelp => 'Cắt lấy vùng có hình ảnh.';

  @override
  String get blackBordersNone => 'Không tìm thấy viền';

  @override
  String blackBordersFound(int width, int height) {
    return 'Hình ảnh: $width x $height';
  }

  @override
  String get rotateLabel => 'Xoay';

  @override
  String get rotateHelp =>
      'Xoay hình được quay hoặc quét ngược chiều. Viền đen và phần cắt theo hình đã xoay.';

  @override
  String get rotateNone => 'Không';

  @override
  String get rotateClockwise => '90° theo chiều kim đồng hồ';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° ngược chiều kim đồng hồ';

  @override
  String get mirrorLabel => 'Lật gương';

  @override
  String get mirrorHelp =>
      'Lật hình từ trái sang phải, cho phim được quét từ mặt sai.';

  @override
  String get mirrorDetail => 'Đổi trái và phải';

  @override
  String get aspectLabel => 'Hình dạng';

  @override
  String get aspectHelp =>
      'Hình dạng hiển thị của toàn khung hình. Hãy đổi khi người trông quá gầy hoặc quá rộng, như DV và DVD màn ảnh rộng bị đánh dấu là 4:3.';

  @override
  String get asStored => 'Như khi lưu';

  @override
  String get trimTopLabel => 'Cắt trên';

  @override
  String get trimBottomLabel => 'Cắt dưới';

  @override
  String get trimBottomHelp =>
      'Ẩn dòng nhấp nháy ở đáy băng hoặc mép của khung phim kế tiếp.';

  @override
  String get trimLeftLabel => 'Cắt trái';

  @override
  String get trimRightLabel => 'Cắt phải';

  @override
  String get deinterlaceLabel => 'Khử xen kẽ';

  @override
  String get deinterlaceHelp =>
      'Ghép hai trường của video xen kẽ thành khung hình hoàn chỉnh, giữ được chuyển động mượt mà của video.';

  @override
  String get deinterlaceAutomaticOn => 'Tự động (bật)';

  @override
  String get deinterlaceAutomaticOff => 'Tự động (tắt)';

  @override
  String get formatLabel => 'Định dạng';

  @override
  String get qualityLabel => 'Chất lượng';

  @override
  String get qualityHelp =>
      'Chất lượng càng cao càng giữ nhiều hạt và tệp càng lớn.';

  @override
  String get encodingLabel => 'Mã hóa';

  @override
  String get filterLabel => 'Bộ lọc';

  @override
  String get filterHelp =>
      'Tạo phong cách cho hình ảnh hoàn chỉnh. Bộ lọc được áp dụng sau mọi thiết lập khác và hiện trong bản xem trước.';

  @override
  String get filterStrengthLabel => 'Cường độ';

  @override
  String get filterStrengthHelp => 'Mức độ áp dụng bộ lọc.';

  @override
  String get lutNoFile => 'Chưa chọn tệp.';

  @override
  String get lutChooseFile => 'Chọn tệp';

  @override
  String get lutChangeFile => 'Đổi tệp';

  @override
  String get soundNone =>
      'Video này không có âm thanh, nên không có gì để làm sạch.';

  @override
  String get channelsLabel => 'Kênh';

  @override
  String get channelsHelp =>
      'Dùng một kênh cho cả hai bên khi kênh kia im lặng, ù hoặc rè, hoặc trộn cả hai thành một.';

  @override
  String get channelsAsRecorded => 'Như khi ghi';

  @override
  String get channelsLeft => 'Chỉ trái';

  @override
  String get channelsRight => 'Chỉ phải';

  @override
  String get channelsMix => 'Trộn cả hai';

  @override
  String get rumbleLabel => 'Tiếng ù trầm';

  @override
  String get rumbleHelp => 'Loại bỏ tiếng ù trầm do gió, cầm máy và động cơ.';

  @override
  String get rumbleDetail => 'Bỏ tiếng ù trầm';

  @override
  String get humLabel => 'Tiếng ù điện';

  @override
  String get humHelp =>
      'Loại bỏ tiếng ù của lưới điện và các họa âm của nó. Tự động sẽ dò tìm tiếng ù 50 Hz hoặc 60 Hz trong các khoảng lặng.';

  @override
  String get hissLabel => 'Tiếng xì';

  @override
  String get hissHelp =>
      'Giảm tiếng xì đều của băng, dựa trên đoạn yên tĩnh nhất. Mức cao có thể làm giọng nói nghe mỏng.';

  @override
  String get whistleLabel => 'Tiếng rít';

  @override
  String get whistleHelp =>
      'Loại bỏ tiếng rít cao do các dòng quét hình của máy quay video hoặc tivi lọt vào âm thanh.';

  @override
  String get whistleDetail => 'Bỏ tiếng rít';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Bỏ tiếng rít $frequency Hz';
  }

  @override
  String get pausesLabel => 'Khoảng lặng';

  @override
  String get pausesHelp =>
      'Giảm tiếng ồn còn lại giữa các lời nói và âm thanh.';

  @override
  String get pausesDetail => 'Làm êm khoảng lặng';

  @override
  String get loudnessLabel => 'Âm lượng';

  @override
  String get loudnessHelp =>
      'Chuẩn hóa đưa video về mức âm lượng chung bằng một mức khuếch đại cố định và giữ nguyên chênh lệch giữa đoạn nhỏ và đoạn lớn. San đều còn nâng các đoạn nhỏ và hạ các đoạn lớn.';

  @override
  String get soundMeasuring => 'Đang đo tiếng ồn và tiếng ù của âm thanh.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Nhiễu nền $floor dB, không có tiếng ù.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Nhiễu nền $floor dB, có tiếng ù $frequency Hz.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Không đo được âm thanh, nên việc giảm tiếng xì giả định mức nhiễu nền là $floor dB.';
  }

  @override
  String get presets => 'Preset';

  @override
  String get enhancement => 'Mức cải thiện';

  @override
  String get choosePreset => 'Chọn preset';

  @override
  String get presetSuggested => 'Đề xuất';

  @override
  String presetSuggestedFor(String reason) {
    return 'Đề xuất cho video này. $reason';
  }

  @override
  String get adjustedByHand => 'Đã chỉnh tay';

  @override
  String get withFilter => 'Có bộ lọc';

  @override
  String get backToPreset => 'Về preset';

  @override
  String get savePreset => 'Lưu preset';

  @override
  String get deletePreset => 'Xóa preset';

  @override
  String deletePresetQuestion(String name) {
    return 'Xóa preset “$name”?';
  }

  @override
  String get cancel => 'Hủy';

  @override
  String get delete => 'Xóa';

  @override
  String get save => 'Lưu';

  @override
  String get overwrite => 'Ghi đè';

  @override
  String get presetName => 'Tên';

  @override
  String get presetBuiltInError => 'Không thể ghi đè preset có sẵn.';

  @override
  String presetOverwrites(String name) {
    return 'Ghi đè preset “$name” của bạn.';
  }

  @override
  String get mediumFilm => 'Phim 8 mm';

  @override
  String get mediumFilm16 => 'Phim 16 mm';

  @override
  String get mediumVideo8 => 'Video8 và Hi8';

  @override
  String get mediumDigitalCamera => 'Máy ảnh số đời đầu';

  @override
  String get mediumRecent => 'Điện thoại hoặc máy quay mới';

  @override
  String get strengthGentle => 'Nhẹ';

  @override
  String get strengthBalanced => 'Vừa';

  @override
  String get strengthStrong => 'Mạnh';

  @override
  String get denoiseFast => 'Nhanh';

  @override
  String get denoiseBalanced => 'Cân bằng';

  @override
  String get denoiseBest => 'Tốt nhất';

  @override
  String get denoiseMotion => 'Bù chuyển động';

  @override
  String get deinterlaceAutomatic => 'Tự động';

  @override
  String get deinterlaceAlways => 'Luôn luôn';

  @override
  String get deinterlaceNever => 'Không bao giờ';

  @override
  String get edgesZoom => 'Phóng to';

  @override
  String get edgesFill => 'Lấp đầy';

  @override
  String get edgesBlack => 'Để đen';

  @override
  String get humOff => 'Tắt';

  @override
  String get humAutomatic => 'Tự động';

  @override
  String get loudnessOff => 'Tắt';

  @override
  String get loudnessMatch => 'Chuẩn hóa';

  @override
  String get loudnessEvenOut => 'San đều';

  @override
  String get heightOriginal => 'Gốc';

  @override
  String codecHardware(String codec) {
    return '$codec (phần cứng)';
  }

  @override
  String get speedFast => 'Nhanh';

  @override
  String get speedBalanced => 'Cân bằng';

  @override
  String get speedSmallest => 'Tệp nhỏ nhất';

  @override
  String get lookGroupWarm => 'Ấm';

  @override
  String get lookGroupCool => 'Lạnh';

  @override
  String get lookGroupVintage => 'Cổ điển';

  @override
  String get lookGroupFilm => 'Phim';

  @override
  String get lookGroupBlackAndWhite => 'Đen trắng';

  @override
  String get lookGroupCinematic => 'Điện ảnh';

  @override
  String get lookGroupVivid => 'Rực rỡ';

  @override
  String get lookGroupCustom => 'Tùy chỉnh';

  @override
  String get lookNone => 'Không có';

  @override
  String get lookGoldenHour => 'Giờ vàng';

  @override
  String get lookSepia => 'Sepia';

  @override
  String get lookSunset => 'Hoàng hôn';

  @override
  String get lookNordic => 'Bắc Âu';

  @override
  String get lookMoonlight => 'Ánh trăng';

  @override
  String get lookArctic => 'Bắc Cực';

  @override
  String get lookFaded => 'Phai màu';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Thập niên 70';

  @override
  String get lookInstant => 'Ảnh lấy liền';

  @override
  String get lookSlideFilm => 'Phim dương bản';

  @override
  String get lookNegativeFilm => 'Phim âm bản';

  @override
  String get lookCrossProcessed => 'Cross-process';

  @override
  String get lookNeutral => 'Trung tính';

  @override
  String get lookHighContrast => 'Tương phản cao';

  @override
  String get lookSilvery => 'Ánh bạc';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Đậm nét';

  @override
  String get lookCustom => 'Tệp LUT của bạn';

  @override
  String get progressAnalyzing => 'Đang phân tích chuyển động máy quay';

  @override
  String get progressMeasuringColors => 'Đang đo màu sắc';

  @override
  String get progressPreparing => 'Đang chuẩn bị khung hình';

  @override
  String get progressEnhancing => 'Đang cải thiện';

  @override
  String get progressPreview => 'Đang tạo bản xem trước';

  @override
  String get progressUpscaling => 'Đang phóng to';

  @override
  String get measuringMovie => 'Đang đo video';

  @override
  String get renderingFirstPreview => 'Đang tạo bản xem trước đầu tiên';

  @override
  String get loadingClip => 'Đang tải clip';

  @override
  String get renderingPreviewClip => 'Đang tạo clip xem trước';

  @override
  String get play => 'Phát';

  @override
  String get pause => 'Tạm dừng';

  @override
  String get resume => 'Tiếp tục';

  @override
  String get close => 'Đóng';

  @override
  String get original => 'Gốc';

  @override
  String get enhanced => 'Đã cải thiện';

  @override
  String playPreview(int seconds) {
    return 'Phát bản xem trước $seconds giây';
  }

  @override
  String get backToStillFrame => 'Về khung hình tĩnh';

  @override
  String get exportingWholeMovie => 'Sẽ xuất toàn bộ video';

  @override
  String exportingRange(String start, String end) {
    return 'Sẽ xuất từ $start đến $end';
  }

  @override
  String get startHere => 'Bắt đầu tại đây';

  @override
  String get endHere => 'Kết thúc tại đây';

  @override
  String get exportWholeMovie => 'Xuất toàn bộ video';

  @override
  String get exportQueue => 'Hàng đợi xuất';

  @override
  String get exportQueueHelp =>
      'Các lượt xuất chạy lần lượt từ trên xuống. Kéo để đổi thứ tự.';

  @override
  String get clearFinished => 'Xóa mục đã xong';

  @override
  String queueFromInto(String source, String folder) {
    return 'Từ $source vào $folder';
  }

  @override
  String get cancelAndRemove => 'Hủy và gỡ bỏ';

  @override
  String get remove => 'Gỡ bỏ';

  @override
  String timeLeft(String time) {
    return 'Còn $time';
  }

  @override
  String get queueStarting => 'Đang bắt đầu';

  @override
  String queueWaiting(int place, String duration) {
    return 'Đang chờ, thứ $place trong hàng, video dài $duration';
  }

  @override
  String get statusPaused => 'Đã tạm dừng';

  @override
  String get statusDone => 'Xong';

  @override
  String get statusFailed => 'Thất bại';

  @override
  String exportingFile(String file) {
    return 'Đang xuất $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Đang xuất $file trong nền';
  }

  @override
  String pausedFile(String file) {
    return 'Đã tạm dừng $file';
  }

  @override
  String pausedFileBackground(String file) {
    return 'Đã tạm dừng $file trong nền';
  }

  @override
  String get openAnotherMeanwhile => 'Trong lúc chờ, bạn có thể mở video khác';

  @override
  String framesPerSecond(String rate) {
    return '$rate khung hình/giây';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count mục nữa trong hàng đợi',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Đã lưu $path';
  }

  @override
  String get revealInFinder => 'Hiển thị trong Finder';

  @override
  String get revealInExplorer => 'Hiển thị trong File Explorer';

  @override
  String get revealInFolder => 'Hiển thị trong thư mục';

  @override
  String updateAvailable(String version) {
    return 'Đã có Open Video Enhancer phiên bản $version.';
  }

  @override
  String get download => 'Tải xuống';

  @override
  String get fileTypeMovies => 'Video';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'Xuất $file thất bại.';
  }

  @override
  String errorOpen(String file) {
    return 'Không thể mở $file.';
  }

  @override
  String errorLut(String file) {
    return 'Không thể dùng $file làm bộ lọc.';
  }

  @override
  String get errorMeasure => 'Không thể đo đoạn đã chọn.';

  @override
  String get errorPreviewClip => 'Không thể tạo clip xem trước.';

  @override
  String get errorPreview => 'Không thể tạo bản xem trước.';

  @override
  String get errorOverwriteOriginal =>
      'Hãy chọn tên khác. Video gốc không bao giờ bị ghi đè.';

  @override
  String errorQueueCollision(String file) {
    return 'Một lượt xuất khác trong hàng đợi đã ghi vào $file. Hãy chọn tên khác.';
  }

  @override
  String get reasonDv => 'Tệp chứa video DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Không có tiếng, $rate khung hình/giây, giống bản quét phim nhựa.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Chạy ở $rate khung hình/giây, giống phim có tiếng.';
  }

  @override
  String get reasonHeadSwitching =>
      'Các dòng dưới cùng bị xé giống hiện tượng chuyển đầu từ của băng video.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Hình ảnh nhỏ ở $rate khung hình/giây, giống máy ảnh số đời đầu.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Hình ảnh nhỏ lưu dưới dạng $codec, giống máy ảnh số đời đầu.';
  }

  @override
  String get reasonTapeColorNoise => 'Màu bị nhiễu như của băng video analog.';

  @override
  String get reasonDvd => 'Tệp chứa video MPEG-2, giống DVD.';

  @override
  String reasonSharp(int height) {
    return 'Hình ảnh sắc nét $height dòng, không có dấu hiệu của băng.';
  }

  @override
  String get reasonStandardDefinition =>
      'Hình ảnh độ nét tiêu chuẩn, thường là từ băng VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Hình ảnh độ nét tiêu chuẩn, không có dấu hiệu của băng, giống DV.';

  @override
  String get durationUnderMinute => 'dưới một phút';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giờ',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phút',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
