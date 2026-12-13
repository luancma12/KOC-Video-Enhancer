// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get openMovie => 'เปิดวิดีโอ';

  @override
  String get undoTooltip => 'เลิกทำ';

  @override
  String get redoTooltip => 'ทำซ้ำ';

  @override
  String get openAnotherMovie => 'เปิดวิดีโออื่น';

  @override
  String get openAnotherMovieTooltip =>
      'การส่งออกจะทำงานต่อไปขณะที่คุณเปิดและตั้งค่าวิดีโออื่น';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate เฟรมต่อวินาที';
  }

  @override
  String get addToExportQueue => 'เพิ่มลงในคิวส่งออก';

  @override
  String get exportEnhancedMovie => 'ส่งออกวิดีโอที่ปรับปรุงแล้ว';

  @override
  String get aboutTooltip => 'เกี่ยวกับ Open Video Enhancer';

  @override
  String get language => 'ภาษา';

  @override
  String get languageSystemDefault => 'ตามระบบ';

  @override
  String exportFileName(String name) {
    return '$name ปรับปรุงแล้ว';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'ซอฟต์แวร์ฟรีและโอเพนซอร์สภายใต้สัญญาอนุญาต MIT เครื่องมือที่มาพร้อมกันยังคงใช้สัญญาอนุญาตของตนเอง ดูได้ที่ “$viewLicenses”';
  }

  @override
  String aboutMadeBy(String author) {
    return 'สร้างโดย $author';
  }

  @override
  String get aboutWebsite => 'เว็บไซต์';

  @override
  String get aboutSourceCode => 'ซอร์สโค้ด';

  @override
  String get welcomeTitle => 'ลากวิดีโอมาวางที่นี่';

  @override
  String get welcomeDescription =>
      'วิดีโอทุกแบบ ตั้งแต่ที่แปลงจากฟิล์มหรือ VHS ไปจนถึงที่ถ่ายด้วยโทรศัพท์ จะถูกทำให้สะอาดขึ้นโดยไม่สูญเสียเอกลักษณ์ของสื่อต้นฉบับ';

  @override
  String get toolsTitle => 'ต้องใช้ ffmpeg';

  @override
  String get toolsBundledFailed =>
      'ffmpeg ที่มาพร้อมกับ Open Video Enhancer ไม่สามารถเริ่มทำงานบนคอมพิวเตอร์เครื่องนี้ได้ คุณสามารถติดตั้ง ffmpeg ของคุณเองแทนได้';

  @override
  String get toolsInstall =>
      'Open Video Enhancer ทำงานด้วย ffmpeg ซึ่งเป็นเครื่องมือวิดีโอฟรีและโอเพนซอร์ส ติดตั้งรุ่นที่มี libvidstab เช่น จาก ffmpeg.org แล้วเลือกโฟลเดอร์ที่เก็บไว้';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer ทำงานด้วย ffmpeg ซึ่งเป็นเครื่องมือวิดีโอฟรีและโอเพนซอร์ส ติดตั้งเวอร์ชันเต็มด้วย Homebrew โดยเรียกใช้คำสั่งนี้ในเทอร์มินัล:';

  @override
  String get toolsPlainFormula =>
      'สูตร ffmpeg แบบธรรมดาก็ใช้ได้ แต่การกันสั่นจะเรียบง่ายกว่า';

  @override
  String get toolsCheckAgain => 'ตรวจสอบอีกครั้ง';

  @override
  String get toolsChooseFolder => 'เลือกโฟลเดอร์ที่มี ffmpeg';

  @override
  String get navEnhance => 'ปรับปรุง';

  @override
  String get navQueue => 'คิว';

  @override
  String get sectionCleanup => 'ทำความสะอาด';

  @override
  String get sectionStabilize => 'กันสั่น';

  @override
  String get sectionCharacter => 'เอกลักษณ์';

  @override
  String get sectionDetail => 'รายละเอียด';

  @override
  String get sectionColor => 'สี';

  @override
  String get sectionFrame => 'ขอบภาพ';

  @override
  String get sectionSound => 'เสียง';

  @override
  String get sectionExportFormat => 'รูปแบบส่งออก';

  @override
  String get sectionFilter => 'ฟิลเตอร์';

  @override
  String get noiseLabel => 'นอยส์';

  @override
  String get noiseHelp => 'ลบนอยส์ที่เปลี่ยนไปในแต่ละเฟรม';

  @override
  String get noiseMethodLabel => 'วิธีลดนอยส์';

  @override
  String get noiseMethodHelp =>
      '“เร็ว” จะทำให้แต่ละเฟรมเรียบเข้าหาเฟรมก่อนหน้า “สมดุล” จะเฉลี่ยเฉพาะพิกเซลที่อยู่นิ่ง “ดีที่สุด” จะเพิ่มรอบประมวลผลที่ช้ากว่าเพื่อหาจุดที่คล้ายกันภายในแต่ละเฟรม “ชดเชยการเคลื่อนไหว” จะติดตามการเคลื่อนไหวจากเฟรมสู่เฟรม จึงลบเกรนได้มากขึ้นโดยไม่ทำให้ภาพเบลอเป็นคราบ';

  @override
  String get motionUnavailableNote =>
      'การลดนอยส์แบบชดเชยการเคลื่อนไหวต้องใช้ VapourSynth ที่มาพร้อมกับแอป ซึ่งบน macOS ต้องใช้ macOS 15 ขึ้นไป จึงใช้ “ดีที่สุด” แทน';

  @override
  String get colorNoiseLabel => 'นอยส์สี';

  @override
  String get colorNoiseHelp => 'ลดจุดสีและสีเลอะโดยไม่กระทบรายละเอียดความสว่าง';

  @override
  String get compressionBlocksLabel => 'บล็อกจากการบีบอัด';

  @override
  String get compressionBlocksHelp =>
      'ทำให้ขอบบล็อกที่เกิดจากการแปลงด้วยบิตเรตต่ำนุ่มนวลขึ้น';

  @override
  String get dustLabel => 'ฝุ่นและรอยขีดข่วน';

  @override
  String get dustHelp =>
      'ซ่อมจุดที่ปรากฏเพียงเฟรมเดียว อาจลบรายละเอียดเล็กๆ ที่เคลื่อนที่เร็วไปด้วย';

  @override
  String get flickerLabel => 'ภาพกะพริบ';

  @override
  String get flickerHelp => 'ปรับความสว่างที่วูบวาบจากเฟรมสู่เฟรมให้สม่ำเสมอ';

  @override
  String get flickerDetail => 'ปรับความสว่างให้สม่ำเสมอ';

  @override
  String get steadinessLabel => 'ความนิ่ง';

  @override
  String get steadinessHelp =>
      'ลดอาการกล้องสั่น ซึ่งยังช่วยให้ลดนอยส์ได้ดีขึ้นด้วย';

  @override
  String get movingEdgesLabel => 'ขอบที่เคลื่อนที่';

  @override
  String get movingEdgesHelp =>
      '“ซูมเข้า” จะซ่อนขอบที่ภาพซึ่งกันสั่นแล้วเลื่อนออกไป “เติมภาพ” จะทำซ้ำภาพบริเวณนั้น และ “ปล่อยเป็นสีดำ” จะแสดงขอบเหล่านั้นไว้';

  @override
  String get deshakeNote =>
      'กำลังใช้การกันสั่นแบบง่าย หากต้องการวิธีสองรอบที่นิ่งกว่า ให้ใช้ ffmpeg ที่มี libvidstab เช่น ffmpeg-full จาก Homebrew';

  @override
  String get keepTextureLabel => 'คงพื้นผิว';

  @override
  String get keepTextureHelp =>
      'ผสมเกรนและนอยส์เดิมกลับเข้าไปบางส่วน เพื่อไม่ให้ภาพดูเหมือนขี้ผึ้ง';

  @override
  String get addGrainLabel => 'เพิ่มเกรน';

  @override
  String get addGrainHelp => 'เพิ่มเกรนละเอียดคล้ายฟิล์มลงบนภาพที่เสร็จแล้ว';

  @override
  String get cadenceLabel => 'จังหวะเดิม';

  @override
  String get cadenceHelp =>
      'ตัดเฟรมที่ซ้ำออก เพื่อให้การเคลื่อนไหวเล่นตามเฟรมเรตที่ใช้บันทึกวิดีโอ';

  @override
  String get cadenceNone => 'ไม่พบเฟรมที่ซ้ำ';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'ทุก $cycle เฟรมมี 1 เฟรมที่ซ้ำ',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'ความเร็วที่ถ่าย';

  @override
  String get recordedAtHelp =>
      'อัตราเฟรมที่ใช้ถ่ายฟิล์ม มักเป็น 16 หรือ 18 สำหรับ 8 มม. ฟิล์มที่สแกนด้วยอัตราเฟรมสูงกว่าจะเล่นเร็วเกินไป ตัวเลือกนี้คืนภาพและเสียงสู่ความเร็วที่บันทึกไว้';

  @override
  String recordedAtRate(int rate) {
    return '$rate เฟรมต่อวินาที';
  }

  @override
  String get heightLabel => 'ความสูง';

  @override
  String get heightHelp =>
      'ความสูงของวิดีโอที่ส่งออก ความกว้างจะคำนวณตามสัดส่วนของภาพ';

  @override
  String get learnedUpscalingLabel => 'อัปสเกลด้วย AI';

  @override
  String get learnedUpscalingHelp =>
      'โครงข่ายประสาทเทียมจะวาดรายละเอียดเล็กๆ เช่น ดวงตา เส้นผม และขอบ ขึ้นใหม่ขณะขยายภาพ แล้วผสมกับการขยายแบบปกติตามค่านี้ ใช้เวลานาน ประมาณสี่เท่าของความยาววิดีโอหรือนานกว่านั้น ค่าที่ดีที่สุดประมาณ 50';

  @override
  String get upscalingNoGpuNote =>
      'อัปสเกลด้วย AI ไม่สามารถทำงานบนการ์ดจอของคอมพิวเตอร์เครื่องนี้ได้ จึงใช้การขยายแบบปกติแทน';

  @override
  String get upscalingMissingNote =>
      'อัปสเกลด้วย AI ต้องใช้ Real-ESRGAN ที่มาพร้อมกับแอป จึงใช้การขยายแบบปกติแทน';

  @override
  String get upscalingNoEnlargementNote =>
      'ความสูงที่เลือกไม่ได้ขยายภาพ อัปสเกลด้วย AI จึงไม่มีผล โปรดเลือกความสูงที่มากขึ้น';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'ใช้เวลาประมาณ $duration สำหรับทั้งวิดีโอ $frames เฟรม ที่ประมาณ $rate เฟรมต่อวินาที';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'ใช้เวลาประมาณ $duration สำหรับส่วนที่เลือก $frames เฟรม ที่ประมาณ $rate เฟรมต่อวินาที';
  }

  @override
  String get clarityLabel => 'ความชัดเจน';

  @override
  String get clarityHelp => 'เพิ่มคอนทราสต์ระหว่างบริเวณที่อยู่ติดกัน';

  @override
  String get sharpenLabel => 'เพิ่มความคม';

  @override
  String get sharpenHelp => 'เพิ่มความคมให้ขอบเล็กๆ หลังปรับขนาด';

  @override
  String get restoreColorsLabel => 'ฟื้นฟูสี';

  @override
  String get restoreColorsHelp =>
      'วัดทุกช็อต ลบสีเพี้ยน และคืนช่วงโทนสี สำหรับฟิล์มที่สีซีดหรือเพี้ยน';

  @override
  String get whiteBalanceLabel => 'สมดุลแสงขาว';

  @override
  String get whiteBalanceHelp => 'ดึงสีเพี้ยนกลับสู่สีกลางทีละฉาก';

  @override
  String get levelsLabel => 'ระดับสี';

  @override
  String get levelsHelp => 'ยืดสีดำและสีขาวที่ซีดจางกลับออกไป';

  @override
  String get warmthLabel => 'ความอุ่น';

  @override
  String get brightnessLabel => 'ความสว่าง';

  @override
  String get contrastLabel => 'คอนทราสต์';

  @override
  String get saturationLabel => 'ความอิ่มสี';

  @override
  String get midtonesLabel => 'โทนกลาง';

  @override
  String get midtonesHelp => 'เพิ่มหรือลดช่วงกลางของความสว่าง';

  @override
  String get blackBordersLabel => 'ขอบดำ';

  @override
  String get blackBordersHelp => 'ครอปให้เหลือเฉพาะบริเวณที่มีภาพ';

  @override
  String get blackBordersNone => 'ไม่พบขอบดำ';

  @override
  String blackBordersFound(int width, int height) {
    return 'ภาพมีขนาด $width x $height';
  }

  @override
  String get rotateLabel => 'หมุน';

  @override
  String get rotateHelp =>
      'หมุนภาพที่ถ่ายหรือสแกนกลับด้าน ขอบดำและการตัดขอบจะเป็นไปตามภาพที่หมุนแล้ว';

  @override
  String get rotateNone => 'ไม่หมุน';

  @override
  String get rotateClockwise => '90° ตามเข็มนาฬิกา';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° ทวนเข็มนาฬิกา';

  @override
  String get mirrorLabel => 'กลับด้าน';

  @override
  String get mirrorHelp => 'พลิกภาพจากซ้ายไปขวา สำหรับฟิล์มที่สแกนผิดด้าน';

  @override
  String get mirrorDetail => 'สลับซ้ายและขวา';

  @override
  String get aspectLabel => 'รูปทรง';

  @override
  String get aspectHelp =>
      'รูปทรงที่ใช้แสดงทั้งเฟรม เปลี่ยนเมื่อคนในภาพดูผอมหรือกว้างเกินไป เช่น DV และ DVD จอกว้างที่ระบุว่าเป็น 4:3';

  @override
  String get asStored => 'ตามที่บันทึกไว้';

  @override
  String get trimTopLabel => 'ตัดขอบบน';

  @override
  String get trimBottomLabel => 'ตัดขอบล่าง';

  @override
  String get trimBottomHelp =>
      'ซ่อนเส้นที่กะพริบด้านล่างของเทป หรือขอบของเฟรมฟิล์มถัดไป';

  @override
  String get trimLeftLabel => 'ตัดขอบซ้าย';

  @override
  String get trimRightLabel => 'ตัดขอบขวา';

  @override
  String get deinterlaceLabel => 'ดีอินเตอร์เลซ';

  @override
  String get deinterlaceHelp =>
      'รวมสองฟิลด์ของวิดีโอแบบอินเตอร์เลซให้เป็นเฟรมเต็ม ซึ่งคงการเคลื่อนไหวที่ลื่นไหลของวิดีโอไว้';

  @override
  String get deinterlaceAutomaticOn => 'อัตโนมัติ (เปิด)';

  @override
  String get deinterlaceAutomaticOff => 'อัตโนมัติ (ปิด)';

  @override
  String get formatLabel => 'รูปแบบ';

  @override
  String get qualityLabel => 'คุณภาพ';

  @override
  String get qualityHelp => 'คุณภาพสูงขึ้นจะคงเกรนไว้มากขึ้นและได้ไฟล์ใหญ่ขึ้น';

  @override
  String get encodingLabel => 'การเข้ารหัส';

  @override
  String get filterLabel => 'ฟิลเตอร์';

  @override
  String get filterHelp =>
      'ให้ภาพที่เสร็จแล้วมีลุคเฉพาะ ฟิลเตอร์จะใช้หลังการตั้งค่าอื่นทั้งหมด และแสดงในตัวอย่าง';

  @override
  String get filterStrengthLabel => 'ความแรง';

  @override
  String get filterStrengthHelp => 'ความแรงของฟิลเตอร์ที่ใช้';

  @override
  String get lutNoFile => 'ยังไม่ได้เลือกไฟล์';

  @override
  String get lutChooseFile => 'เลือกไฟล์';

  @override
  String get lutChangeFile => 'เปลี่ยนไฟล์';

  @override
  String get soundNone => 'วิดีโอนี้ไม่มีเสียง จึงไม่มีอะไรให้ทำความสะอาด';

  @override
  String get channelsLabel => 'ช่องเสียง';

  @override
  String get channelsHelp =>
      'ใช้ช่องเสียงเดียวทั้งสองข้างเมื่ออีกช่องเงียบ มีเสียงฮัม หรือเสียงแตก หรือผสมทั้งสองช่องเป็นช่องเดียว';

  @override
  String get channelsAsRecorded => 'ตามที่บันทึก';

  @override
  String get channelsLeft => 'ซ้ายเท่านั้น';

  @override
  String get channelsRight => 'ขวาเท่านั้น';

  @override
  String get channelsMix => 'ผสมทั้งสอง';

  @override
  String get rumbleLabel => 'เสียงครางต่ำ';

  @override
  String get rumbleHelp => 'ลบเสียงครางทุ้มต่ำจากลม การจับกล้อง และมอเตอร์';

  @override
  String get rumbleDetail => 'ลบเสียงครางต่ำ';

  @override
  String get humLabel => 'เสียงฮัมไฟฟ้า';

  @override
  String get humHelp =>
      'ลบเสียงฮัมของระบบไฟฟ้าและฮาร์มอนิกของมัน “อัตโนมัติ” จะฟังหาเสียงฮัม 50 Hz หรือ 60 Hz ในช่วงที่เงียบ';

  @override
  String get hissLabel => 'เสียงซ่า';

  @override
  String get hissHelp =>
      'ลดเสียงซ่าคงที่ของเทป ตามที่ได้ยินในช่วงที่เงียบที่สุด ค่าที่สูงอาจทำให้เสียงพูดฟังดูบาง';

  @override
  String get whistleLabel => 'เสียงหวีดจากเส้นภาพ';

  @override
  String get whistleHelp =>
      'ลบเสียงหวีดแหลมที่เส้นภาพของกล้องวิดีโอหรือโทรทัศน์รั่วเข้ามาในเสียง';

  @override
  String get whistleDetail => 'ลบเสียงหวีด';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'ลบเสียงหวีด $frequency Hz';
  }

  @override
  String get pausesLabel => 'ช่วงเงียบ';

  @override
  String get pausesHelp => 'ลดนอยส์ที่เหลืออยู่ระหว่างคำพูดและเสียงต่างๆ';

  @override
  String get pausesDetail => 'ทำให้ช่วงเงียบเงียบลง';

  @override
  String get loudnessLabel => 'ความดัง';

  @override
  String get loudnessHelp =>
      '“ปรับให้ตรง” จะปรับวิดีโอให้มีระดับเสียงมาตรฐานด้วยเกนคงที่ค่าเดียว และคงความต่างระหว่างช่วงเบาและช่วงดังไว้ “ปรับให้สม่ำเสมอ” จะเพิ่มช่วงที่เบาและลดช่วงที่ดังด้วย';

  @override
  String get soundMeasuring => 'กำลังวัดนอยส์และเสียงฮัมของเสียง';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'นอยส์พื้นหลัง $floor dB ไม่พบเสียงฮัม';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'นอยส์พื้นหลัง $floor dB พบเสียงฮัม $frequency Hz';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'ไม่สามารถวัดเสียงได้ การลดเสียงซ่าจึงถือว่านอยส์พื้นหลังเป็น $floor dB';
  }

  @override
  String get presets => 'พรีเซ็ต';

  @override
  String get enhancement => 'การปรับปรุง';

  @override
  String get choosePreset => 'เลือกพรีเซ็ต';

  @override
  String get presetSuggested => 'แนะนำ';

  @override
  String presetSuggestedFor(String reason) {
    return 'แนะนำสำหรับวิดีโอนี้ $reason';
  }

  @override
  String get adjustedByHand => 'ปรับเองแล้ว';

  @override
  String get withFilter => 'ใช้ฟิลเตอร์';

  @override
  String get backToPreset => 'กลับไปที่พรีเซ็ต';

  @override
  String get savePreset => 'บันทึกพรีเซ็ต';

  @override
  String get deletePreset => 'ลบพรีเซ็ต';

  @override
  String deletePresetQuestion(String name) {
    return 'ลบพรีเซ็ต “$name” ใช่ไหม';
  }

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get delete => 'ลบ';

  @override
  String get save => 'บันทึก';

  @override
  String get overwrite => 'เขียนทับ';

  @override
  String get presetName => 'ชื่อ';

  @override
  String get presetBuiltInError => 'ไม่สามารถเขียนทับพรีเซ็ตในตัวได้';

  @override
  String presetOverwrites(String name) {
    return 'จะเขียนทับพรีเซ็ต “$name” ของคุณ';
  }

  @override
  String get mediumFilm => 'ฟิล์ม 8 มม.';

  @override
  String get mediumFilm16 => 'ฟิล์ม 16 มม.';

  @override
  String get mediumVideo8 => 'Video8 และ Hi8';

  @override
  String get mediumDigitalCamera => 'กล้องดิจิทัลยุคแรก';

  @override
  String get mediumRecent => 'โทรศัพท์หรือกล้องรุ่นใหม่';

  @override
  String get strengthGentle => 'อ่อน';

  @override
  String get strengthBalanced => 'ปานกลาง';

  @override
  String get strengthStrong => 'แรง';

  @override
  String get denoiseFast => 'เร็ว';

  @override
  String get denoiseBalanced => 'สมดุล';

  @override
  String get denoiseBest => 'ดีที่สุด';

  @override
  String get denoiseMotion => 'ชดเชยการเคลื่อนไหว';

  @override
  String get deinterlaceAutomatic => 'อัตโนมัติ';

  @override
  String get deinterlaceAlways => 'เสมอ';

  @override
  String get deinterlaceNever => 'ไม่เลย';

  @override
  String get edgesZoom => 'ซูมเข้า';

  @override
  String get edgesFill => 'เติมภาพ';

  @override
  String get edgesBlack => 'ปล่อยเป็นสีดำ';

  @override
  String get humOff => 'ปิด';

  @override
  String get humAutomatic => 'อัตโนมัติ';

  @override
  String get loudnessOff => 'ปิด';

  @override
  String get loudnessMatch => 'ปรับให้ตรง';

  @override
  String get loudnessEvenOut => 'ปรับให้สม่ำเสมอ';

  @override
  String get heightOriginal => 'ต้นฉบับ';

  @override
  String codecHardware(String codec) {
    return '$codec (ฮาร์ดแวร์)';
  }

  @override
  String get speedFast => 'เร็ว';

  @override
  String get speedBalanced => 'สมดุล';

  @override
  String get speedSmallest => 'ไฟล์เล็กที่สุด';

  @override
  String get lookGroupWarm => 'โทนอุ่น';

  @override
  String get lookGroupCool => 'โทนเย็น';

  @override
  String get lookGroupVintage => 'วินเทจ';

  @override
  String get lookGroupFilm => 'ฟิล์ม';

  @override
  String get lookGroupBlackAndWhite => 'ขาวดำ';

  @override
  String get lookGroupCinematic => 'ภาพยนตร์';

  @override
  String get lookGroupVivid => 'สดใส';

  @override
  String get lookGroupCustom => 'กำหนดเอง';

  @override
  String get lookNone => 'ไม่มี';

  @override
  String get lookGoldenHour => 'Golden hour';

  @override
  String get lookSepia => 'ซีเปีย';

  @override
  String get lookSunset => 'พระอาทิตย์ตก';

  @override
  String get lookNordic => 'นอร์ดิก';

  @override
  String get lookMoonlight => 'แสงจันทร์';

  @override
  String get lookArctic => 'ขั้วโลก';

  @override
  String get lookFaded => 'สีซีด';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'ยุค 70';

  @override
  String get lookInstant => 'ภาพโพลารอยด์';

  @override
  String get lookSlideFilm => 'ฟิล์มสไลด์';

  @override
  String get lookNegativeFilm => 'ฟิล์มเนกาทีฟ';

  @override
  String get lookCrossProcessed => 'Cross-process';

  @override
  String get lookNeutral => 'เป็นกลาง';

  @override
  String get lookHighContrast => 'คอนทราสต์สูง';

  @override
  String get lookSilvery => 'โทนเงิน';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'จัดจ้าน';

  @override
  String get lookCustom => 'ไฟล์ LUT ของคุณเอง';

  @override
  String get progressAnalyzing => 'กำลังวิเคราะห์การเคลื่อนไหวของกล้อง';

  @override
  String get progressMeasuringColors => 'กำลังวัดสี';

  @override
  String get progressPreparing => 'กำลังเตรียมเฟรม';

  @override
  String get progressEnhancing => 'กำลังปรับปรุง';

  @override
  String get progressPreview => 'กำลังเรนเดอร์ตัวอย่าง';

  @override
  String get progressUpscaling => 'กำลังอัปสเกล';

  @override
  String get measuringMovie => 'กำลังวัดวิดีโอ';

  @override
  String get renderingFirstPreview => 'กำลังเรนเดอร์ตัวอย่างแรก';

  @override
  String get loadingClip => 'กำลังโหลดคลิป';

  @override
  String get renderingPreviewClip => 'กำลังเรนเดอร์คลิปตัวอย่าง';

  @override
  String get play => 'เล่น';

  @override
  String get pause => 'หยุดชั่วคราว';

  @override
  String get resume => 'ทำต่อ';

  @override
  String get close => 'ปิด';

  @override
  String get original => 'ต้นฉบับ';

  @override
  String get enhanced => 'ปรับปรุงแล้ว';

  @override
  String playPreview(int seconds) {
    return 'เล่นตัวอย่าง $seconds วินาที';
  }

  @override
  String get backToStillFrame => 'กลับไปที่ภาพนิ่ง';

  @override
  String get exportingWholeMovie => 'ส่งออกทั้งวิดีโอ';

  @override
  String exportingRange(String start, String end) {
    return 'ส่งออก $start ถึง $end';
  }

  @override
  String get startHere => 'เริ่มที่นี่';

  @override
  String get endHere => 'จบที่นี่';

  @override
  String get exportWholeMovie => 'ส่งออกทั้งวิดีโอ';

  @override
  String get exportQueue => 'คิวส่งออก';

  @override
  String get exportQueueHelp =>
      'การส่งออกจะทำทีละรายการจากบนลงล่าง ลากเพื่อเปลี่ยนลำดับ';

  @override
  String get clearFinished => 'ล้างรายการที่เสร็จแล้ว';

  @override
  String queueFromInto(String source, String folder) {
    return 'จาก $source ไปยัง $folder';
  }

  @override
  String get cancelAndRemove => 'ยกเลิกและลบออก';

  @override
  String get remove => 'ลบออก';

  @override
  String timeLeft(String time) {
    return 'เหลือ $time';
  }

  @override
  String get queueStarting => 'กำลังเริ่ม';

  @override
  String queueWaiting(int place, String duration) {
    return 'กำลังรอ ลำดับที่ $place ในคิว ความยาววิดีโอ $duration';
  }

  @override
  String get statusPaused => 'หยุดชั่วคราว';

  @override
  String get statusDone => 'เสร็จแล้ว';

  @override
  String get statusFailed => 'ล้มเหลว';

  @override
  String exportingFile(String file) {
    return 'กำลังส่งออก $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'กำลังส่งออก $file ในเบื้องหลัง';
  }

  @override
  String pausedFile(String file) {
    return 'หยุด $file ชั่วคราว';
  }

  @override
  String pausedFileBackground(String file) {
    return 'หยุด $file ในเบื้องหลังชั่วคราว';
  }

  @override
  String get openAnotherMeanwhile => 'ระหว่างนี้คุณสามารถเปิดวิดีโออื่นได้';

  @override
  String framesPerSecond(String rate) {
    return '$rate เฟรมต่อวินาที';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อีก $count รายการในคิว',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'บันทึก $path แล้ว';
  }

  @override
  String get revealInFinder => 'แสดงใน Finder';

  @override
  String get revealInExplorer => 'แสดงใน File Explorer';

  @override
  String get revealInFolder => 'แสดงในโฟลเดอร์';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer เวอร์ชัน $version พร้อมให้ใช้งานแล้ว';
  }

  @override
  String get download => 'ดาวน์โหลด';

  @override
  String get fileTypeMovies => 'วิดีโอ';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'การส่งออก $file ล้มเหลว';
  }

  @override
  String errorOpen(String file) {
    return 'ไม่สามารถเปิด $file';
  }

  @override
  String errorLut(String file) {
    return 'ไม่สามารถใช้ $file เป็นฟิลเตอร์';
  }

  @override
  String get errorMeasure => 'ไม่สามารถวัดส่วนที่เลือก';

  @override
  String get errorPreviewClip => 'ไม่สามารถเรนเดอร์คลิปตัวอย่าง';

  @override
  String get errorPreview => 'ไม่สามารถเรนเดอร์ตัวอย่าง';

  @override
  String get errorOverwriteOriginal =>
      'โปรดเลือกชื่ออื่น วิดีโอต้นฉบับจะไม่ถูกเขียนทับ';

  @override
  String errorQueueCollision(String file) {
    return 'มีการส่งออกอื่นในคิวที่เขียนไปยัง $file อยู่แล้ว โปรดเลือกชื่ออื่น';
  }

  @override
  String get reasonDv => 'ไฟล์นี้มีวิดีโอ DV';

  @override
  String reasonSilentFilm(int rate) {
    return 'ไม่มีเสียง ที่ $rate เฟรมต่อวินาที เหมือนฟิล์มที่สแกนมา';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'เล่นที่ $rate เฟรมต่อวินาที เหมือนฟิล์มที่มีเสียง';
  }

  @override
  String get reasonHeadSwitching =>
      'แถวล่างสุดฉีกขาดเหมือนการสลับหัวอ่านของเทปวิดีโอ';

  @override
  String reasonSlowCamera(int rate) {
    return 'ภาพขนาดเล็กที่ $rate เฟรมต่อวินาที เหมือนกล้องดิจิทัลยุคแรก';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'ภาพขนาดเล็กที่เก็บเป็น $codec เหมือนกล้องดิจิทัลยุคแรก';
  }

  @override
  String get reasonTapeColorNoise => 'สีมีนอยส์มากพอๆ กับเทปวิดีโอแบบแอนะล็อก';

  @override
  String get reasonDvd => 'ไฟล์นี้มีวิดีโอ MPEG-2 เหมือน DVD';

  @override
  String reasonSharp(int height) {
    return 'ภาพคมชัด $height เส้น ไม่มีร่องรอยของเทป';
  }

  @override
  String get reasonStandardDefinition =>
      'ภาพความละเอียดมาตรฐาน ซึ่งส่วนใหญ่มาจาก VHS';

  @override
  String get reasonStandardDefinitionNoTape =>
      'ภาพความละเอียดมาตรฐานที่ไม่มีร่องรอยของเทป เหมือน DV';

  @override
  String get durationUnderMinute => 'ไม่ถึงหนึ่งนาที';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
