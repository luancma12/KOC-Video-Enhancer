// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get openMovie => 'Video aç';

  @override
  String get undoTooltip => 'Geri al';

  @override
  String get redoTooltip => 'Yinele';

  @override
  String get openAnotherMovie => 'Başka bir video aç';

  @override
  String get openAnotherMovieTooltip =>
      'Siz başka bir video açıp ayarlarken dışa aktarma devam eder';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, saniyede $frameRate kare';
  }

  @override
  String get addToExportQueue => 'Dışa aktarma kuyruğuna ekle';

  @override
  String get exportEnhancedMovie => 'İyileştirilmiş videoyu dışa aktar';

  @override
  String get aboutTooltip => 'Open Video Enhancer hakkında';

  @override
  String get language => 'Dil';

  @override
  String get languageSystemDefault => 'Sistem varsayılanı';

  @override
  String exportFileName(String name) {
    return '$name iyileştirilmiş';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'MIT lisansı altında ücretsiz ve açık kaynaklı. Birlikte gelen araçlar kendi lisanslarını korur; bunlar \"$viewLicenses\" altında listelenir.';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Geliştiren: $author';
  }

  @override
  String get aboutWebsite => 'Web sitesi';

  @override
  String get aboutSourceCode => 'Kaynak kodu';

  @override
  String get welcomeTitle => 'Videoyu buraya bırakın';

  @override
  String get welcomeDescription =>
      'Film veya VHS aktarımından telefon kaydına kadar her video, kaydedildiği ortamın havasını kaybetmeden temizlenir.';

  @override
  String get toolsTitle => 'ffmpeg gerekli';

  @override
  String get toolsBundledFailed =>
      'Open Video Enhancer ile gelen ffmpeg bu bilgisayarda başlatılamadı. Bunun yerine kendi kopyanızı yükleyebilirsiniz.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer işini ücretsiz ve açık kaynaklı bir video aracı olan ffmpeg ile yapar. Örneğin ffmpeg.org adresinden libvidstab içeren bir sürüm yükleyin ve bulunduğu klasörü seçin.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer işini ücretsiz ve açık kaynaklı bir video aracı olan ffmpeg ile yapar. Tam sürümü Homebrew ile yüklemek için Terminal\'de şunu çalıştırın:';

  @override
  String get toolsPlainFormula =>
      'Sade ffmpeg formülü de çalışır, ancak daha basit bir sabitleme sunar.';

  @override
  String get toolsCheckAgain => 'Tekrar denetle';

  @override
  String get toolsChooseFolder => 'ffmpeg klasörünü seç';

  @override
  String get navEnhance => 'İyileştir';

  @override
  String get navQueue => 'Kuyruk';

  @override
  String get sectionCleanup => 'Temizleme';

  @override
  String get sectionStabilize => 'Sabitleme';

  @override
  String get sectionCharacter => 'Karakter';

  @override
  String get sectionDetail => 'Ayrıntı';

  @override
  String get sectionColor => 'Renk';

  @override
  String get sectionFrame => 'Kenarlar';

  @override
  String get sectionSound => 'Ses';

  @override
  String get sectionExportFormat => 'Dışa aktarma biçimi';

  @override
  String get sectionFilter => 'Filtre';

  @override
  String get noiseLabel => 'Gürültü';

  @override
  String get noiseHelp => 'Kareden kareye değişen gürültüyü giderir.';

  @override
  String get noiseMethodLabel => 'Gürültü yöntemi';

  @override
  String get noiseMethodHelp =>
      'Hızlı, her kareyi bir öncekine doğru yumuşatır. Dengeli yalnızca sabit kalan pikselleri ortalar. En iyi, her karenin içindeki benzer noktaları bulan daha yavaş bir geçiş ekler. Hareket telafili, hareketi kareden kareye izler; böylece bulaştırmadan çok daha fazla gren giderir.';

  @override
  String get motionUnavailableNote =>
      'Hareket telafili gürültü giderme, uygulamayla gelen VapourSynth\'i gerektirir; bu da macOS\'te macOS 15 veya daha yenisini gerektirir. Bunun yerine En iyi kullanılır.';

  @override
  String get colorNoiseLabel => 'Renk gürültüsü';

  @override
  String get colorNoiseHelp =>
      'Parlaklık ayrıntısına dokunmadan renkli benekleri ve bulaşmaları yumuşatır.';

  @override
  String get compressionBlocksLabel => 'Sıkıştırma blokları';

  @override
  String get compressionBlocksHelp =>
      'Düşük bit hızlı bir aktarımın bıraktığı blok kenarlarını yumuşatır.';

  @override
  String get dustLabel => 'Toz ve çizikler';

  @override
  String get dustHelp =>
      'Yalnızca tek bir karede görünen lekeleri onarır. Hızlı hareket eden küçük ayrıntıları da silebilir.';

  @override
  String get flickerLabel => 'Titreme';

  @override
  String get flickerHelp => 'Kareden kareye dalgalanan parlaklığı dengeler.';

  @override
  String get flickerDetail => 'Parlaklığı dengele';

  @override
  String get steadinessLabel => 'Sabitlik';

  @override
  String get steadinessHelp =>
      'Sallanan kamerayı yumuşatır; bu, gürültü gidermeye de yardımcı olur.';

  @override
  String get movingEdgesLabel => 'Hareketli kenarlar';

  @override
  String get movingEdgesHelp =>
      'Yakınlaştır, sabitlenen görüntünün uzaklaştığı kenarları gizler. Doldur oralarda görüntüyü tekrarlar, Siyah bırak ise kenarları gösterir.';

  @override
  String get deshakeNote =>
      'Daha basit sabitleme kullanılıyor. Daha sağlam iki geçişli yöntem için Homebrew\'daki ffmpeg-full gibi libvidstab içeren bir ffmpeg kullanın.';

  @override
  String get keepTextureLabel => 'Dokuyu koru';

  @override
  String get keepTextureHelp =>
      'Görüntü mum gibi görünmesin diye özgün gren ve gürültünün bir kısmını geri katar.';

  @override
  String get addGrainLabel => 'Gren ekle';

  @override
  String get addGrainHelp =>
      'Bitmiş görüntünün üzerine ince, film benzeri gren ekler.';

  @override
  String get cadenceLabel => 'Özgün kadans';

  @override
  String get cadenceHelp =>
      'Hareket, videonun kaydedildiği kare hızında aksın diye tekrarlanan kareleri çıkarır.';

  @override
  String get cadenceNone => 'Tekrarlanan kare bulunamadı';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Her $cycle kareden biri tekrar',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Çekim hızı';

  @override
  String get recordedAtHelp =>
      'Filmin çekildiği kare hızı, 8 mm için çoğunlukla 16 ya da 18. Daha yüksek kare hızıyla taranan film fazla hızlı oynar; bu, görüntüyü ve sesi kaydedildikleri hıza geri getirir.';

  @override
  String recordedAtRate(int rate) {
    return 'saniyede $rate kare';
  }

  @override
  String get heightLabel => 'Yükseklik';

  @override
  String get heightHelp =>
      'Dışa aktarılan videonun yüksekliği. Genişlik, görüntünün en boy oranına göre belirlenir.';

  @override
  String get learnedUpscalingLabel => 'YZ ile büyütme';

  @override
  String get learnedUpscalingHelp =>
      'Görüntü büyütülürken bir sinir ağı göz, saç ve kenar gibi ince ayrıntıları yeniden çizer; sonuç bu oranda sıradan büyütmeyle karıştırılır. Yavaştır: videonun süresinin yaklaşık dört katı veya daha uzun sürer. En iyisi 50 civarı.';

  @override
  String get upscalingNoGpuNote =>
      'YZ ile büyütme bu bilgisayarın grafik işlemcisinde çalıştırılamadı, bu yüzden sıradan büyütme kullanılıyor.';

  @override
  String get upscalingMissingNote =>
      'YZ ile büyütme, uygulamayla gelen Real-ESRGAN\'ı gerektirir, bu yüzden sıradan büyütme kullanılıyor.';

  @override
  String get upscalingNoEnlargementNote =>
      'Seçilen yükseklik görüntüyü büyütmüyor, bu yüzden YZ ile büyütme bir şey yapmaz. Daha büyük bir yükseklik seçin.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Videonun tamamı için yaklaşık $duration sürer: saniyede yaklaşık $rate kare hızla $frames kare.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Seçili bölüm için yaklaşık $duration sürer: saniyede yaklaşık $rate kare hızla $frames kare.';
  }

  @override
  String get clarityLabel => 'Netlik';

  @override
  String get clarityHelp => 'Komşu alanlar arasındaki kontrastı artırır.';

  @override
  String get sharpenLabel => 'Keskinleştir';

  @override
  String get sharpenHelp => 'Ölçeklemeden sonra ince kenarları keskinleştirir.';

  @override
  String get restoreColorsLabel => 'Renkleri onar';

  @override
  String get restoreColorsHelp =>
      'Solmuş veya renk atmış filmler için her çekimi ölçer, renk kaymasını giderir ve ton aralığını geri getirir.';

  @override
  String get whiteBalanceLabel => 'Beyaz dengesi';

  @override
  String get whiteBalanceHelp =>
      'Renk kaymasını sahne sahne nötre doğru çeker.';

  @override
  String get levelsLabel => 'Seviyeler';

  @override
  String get levelsHelp => 'Solmuş siyahları ve beyazları yeniden açar.';

  @override
  String get warmthLabel => 'Sıcaklık';

  @override
  String get brightnessLabel => 'Parlaklık';

  @override
  String get contrastLabel => 'Kontrast';

  @override
  String get saturationLabel => 'Doygunluk';

  @override
  String get midtonesLabel => 'Orta tonlar';

  @override
  String get midtonesHelp =>
      'Parlaklık aralığının ortasını yükseltir veya düşürür.';

  @override
  String get blackBordersLabel => 'Siyah kenarlar';

  @override
  String get blackBordersHelp => 'Görüntünün bulunduğu alana göre kırpar.';

  @override
  String get blackBordersNone => 'Kenar bulunamadı';

  @override
  String blackBordersFound(int width, int height) {
    return 'Görüntü $width x $height';
  }

  @override
  String get rotateLabel => 'Döndür';

  @override
  String get rotateHelp =>
      'Ters çekilmiş ya da taranmış bir görüntüyü döndürür. Siyah kenarlar ve kırpmalar döndürülmüş görüntüye göre uygulanır.';

  @override
  String get rotateNone => 'Yok';

  @override
  String get rotateClockwise => 'Saat yönünde 90°';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => 'Saat yönünün tersine 90°';

  @override
  String get mirrorLabel => 'Ayna';

  @override
  String get mirrorHelp =>
      'Yanlış taraftan taranmış bir film için görüntüyü soldan sağa çevirir.';

  @override
  String get mirrorDetail => 'Sol ve sağı değiştir';

  @override
  String get aspectLabel => 'Biçim';

  @override
  String get aspectHelp =>
      'Karenin tamamının gösterildiği biçim. 4:3 olarak işaretlenmiş geniş ekran DV ve DVD\'lerde olduğu gibi insanlar fazla ince ya da geniş görünüyorsa değiştirin.';

  @override
  String get asStored => 'Kaydedildiği gibi';

  @override
  String get trimTopLabel => 'Üstten kırp';

  @override
  String get trimBottomLabel => 'Alttan kırp';

  @override
  String get trimBottomHelp =>
      'Bir kasetin altındaki titreyen çizgiyi veya sonraki film karesinin kenarını gizler.';

  @override
  String get trimLeftLabel => 'Soldan kırp';

  @override
  String get trimRightLabel => 'Sağdan kırp';

  @override
  String get deinterlaceLabel => 'Deinterlace';

  @override
  String get deinterlaceHelp =>
      'Geçmeli (interlaced) videonun iki alanını tam karelere dönüştürür; böylece videonun akıcı hareketi korunur.';

  @override
  String get deinterlaceAutomaticOn => 'Otomatik (açık)';

  @override
  String get deinterlaceAutomaticOff => 'Otomatik (kapalı)';

  @override
  String get formatLabel => 'Biçim';

  @override
  String get qualityLabel => 'Kalite';

  @override
  String get qualityHelp =>
      'Daha yüksek kalite daha fazla gren korur ve daha büyük dosyalar oluşturur.';

  @override
  String get encodingLabel => 'Kodlama';

  @override
  String get filterLabel => 'Filtre';

  @override
  String get filterHelp =>
      'Bitmiş görüntüye bir hava katar. Diğer tüm ayarlardan sonra uygulanır ve önizlemede görünür.';

  @override
  String get filterStrengthLabel => 'Yoğunluk';

  @override
  String get filterStrengthHelp => 'Filtrenin ne kadar güçlü uygulanacağı.';

  @override
  String get lutNoFile => 'Dosya seçilmedi.';

  @override
  String get lutChooseFile => 'Dosya seç';

  @override
  String get lutChangeFile => 'Dosyayı değiştir';

  @override
  String get soundNone =>
      'Bu videonun sesi yok, bu yüzden temizlenecek bir şey yok.';

  @override
  String get channelsLabel => 'Kanallar';

  @override
  String get channelsHelp =>
      'Diğeri sessiz olduğunda, uğuldadığında ya da cızırdadığında tek bir kanalı iki tarafta da kullanır ya da ikisini bire karıştırır.';

  @override
  String get channelsAsRecorded => 'Kaydedildiği gibi';

  @override
  String get channelsLeft => 'Yalnızca sol';

  @override
  String get channelsRight => 'Yalnızca sağ';

  @override
  String get channelsMix => 'İkisini karıştır';

  @override
  String get rumbleLabel => 'Gümbürtü';

  @override
  String get rumbleHelp =>
      'Rüzgârdan, kamerayı tutmaktan ve motorlardan gelen derin gümbürtüyü giderir.';

  @override
  String get rumbleDetail => 'Gümbürtüyü gider';

  @override
  String get humLabel => 'Şebeke uğultusu';

  @override
  String get humHelp =>
      'Elektrik şebekesinin uğultusunu ve harmoniklerini giderir. Otomatik, duraklamalarda 50 Hz veya 60 Hz uğultuyu dinler.';

  @override
  String get hissLabel => 'Hışırtı';

  @override
  String get hissHelp =>
      'Kasetin en sessiz bölümünde duyulan sabit hışırtıyı azaltır. Yüksek değerler sesleri cılız duyurabilir.';

  @override
  String get whistleLabel => 'Satır ıslığı';

  @override
  String get whistleHelp =>
      'Video kamerasının veya televizyonun görüntü satırlarının sese sızdırdığı tiz ıslığı giderir.';

  @override
  String get whistleDetail => 'Islığı gider';

  @override
  String whistleDetailFrequency(String frequency) {
    return '$frequency Hz ıslığı gider';
  }

  @override
  String get pausesLabel => 'Duraklamalar';

  @override
  String get pausesHelp =>
      'Sözcükler ve sesler arasında kalan gürültüyü azaltır.';

  @override
  String get pausesDetail => 'Duraklamaları sessizleştir';

  @override
  String get loudnessLabel => 'Ses yüksekliği';

  @override
  String get loudnessHelp =>
      'Normalleştir, videoyu tek bir sabit kazançla ortak bir ses düzeyine getirir ve sessiz ile yüksek bölümler arasındaki farkı korur. Dengele ayrıca sessiz bölümleri yükseltir, yüksek olanları düşürür.';

  @override
  String get soundMeasuring => 'Sesin gürültüsü ve uğultusu ölçülüyor.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Gürültü tabanı $floor dB, uğultu bulunamadı.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Gürültü tabanı $floor dB, $frequency Hz uğultu bulundu.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Ses ölçülemedi, bu yüzden hışırtı azaltma $floor dB gürültü tabanı varsayıyor.';
  }

  @override
  String get presets => 'Hazır ayarlar';

  @override
  String get enhancement => 'İyileştirme';

  @override
  String get choosePreset => 'Hazır ayar seç';

  @override
  String get presetSuggested => 'Önerilen';

  @override
  String presetSuggestedFor(String reason) {
    return 'Bu video için önerilir. $reason';
  }

  @override
  String get adjustedByHand => 'Elle ayarlandı';

  @override
  String get withFilter => 'Filtreli';

  @override
  String get backToPreset => 'Hazır ayara dön';

  @override
  String get savePreset => 'Hazır ayarı kaydet';

  @override
  String get deletePreset => 'Hazır ayarı sil';

  @override
  String deletePresetQuestion(String name) {
    return '\"$name\" hazır ayarı silinsin mi?';
  }

  @override
  String get cancel => 'İptal';

  @override
  String get delete => 'Sil';

  @override
  String get save => 'Kaydet';

  @override
  String get overwrite => 'Üzerine yaz';

  @override
  String get presetName => 'Ad';

  @override
  String get presetBuiltInError =>
      'Yerleşik hazır ayarların üzerine yazılamaz.';

  @override
  String presetOverwrites(String name) {
    return '\"$name\" hazır ayarınızın üzerine yazar.';
  }

  @override
  String get mediumFilm => '8 mm film';

  @override
  String get mediumFilm16 => '16 mm film';

  @override
  String get mediumVideo8 => 'Video8 ve Hi8';

  @override
  String get mediumDigitalCamera => 'Eski dijital kamera';

  @override
  String get mediumRecent => 'Telefon veya yeni kamera';

  @override
  String get strengthGentle => 'Hafif';

  @override
  String get strengthBalanced => 'Dengeli';

  @override
  String get strengthStrong => 'Güçlü';

  @override
  String get denoiseFast => 'Hızlı';

  @override
  String get denoiseBalanced => 'Dengeli';

  @override
  String get denoiseBest => 'En iyi';

  @override
  String get denoiseMotion => 'Hareket telafili';

  @override
  String get deinterlaceAutomatic => 'Otomatik';

  @override
  String get deinterlaceAlways => 'Her zaman';

  @override
  String get deinterlaceNever => 'Asla';

  @override
  String get edgesZoom => 'Yakınlaştır';

  @override
  String get edgesFill => 'Doldur';

  @override
  String get edgesBlack => 'Siyah bırak';

  @override
  String get humOff => 'Kapalı';

  @override
  String get humAutomatic => 'Otomatik';

  @override
  String get loudnessOff => 'Kapalı';

  @override
  String get loudnessMatch => 'Normalleştir';

  @override
  String get loudnessEvenOut => 'Dengele';

  @override
  String get heightOriginal => 'Özgün';

  @override
  String codecHardware(String codec) {
    return '$codec (donanım)';
  }

  @override
  String get speedFast => 'Hızlı';

  @override
  String get speedBalanced => 'Dengeli';

  @override
  String get speedSmallest => 'En küçük dosya';

  @override
  String get lookGroupWarm => 'Sıcak';

  @override
  String get lookGroupCool => 'Soğuk';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Film';

  @override
  String get lookGroupBlackAndWhite => 'Siyah beyaz';

  @override
  String get lookGroupCinematic => 'Sinematik';

  @override
  String get lookGroupVivid => 'Canlı';

  @override
  String get lookGroupCustom => 'Özel';

  @override
  String get lookNone => 'Yok';

  @override
  String get lookGoldenHour => 'Golden hour';

  @override
  String get lookSepia => 'Sepya';

  @override
  String get lookSunset => 'Gün batımı';

  @override
  String get lookNordic => 'İskandinav';

  @override
  String get lookMoonlight => 'Ay ışığı';

  @override
  String get lookArctic => 'Kutup';

  @override
  String get lookFaded => 'Soluk';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Yetmişler';

  @override
  String get lookInstant => 'Anlık fotoğraf';

  @override
  String get lookSlideFilm => 'Slayt filmi';

  @override
  String get lookNegativeFilm => 'Negatif film';

  @override
  String get lookCrossProcessed => 'Cross-process';

  @override
  String get lookNeutral => 'Nötr';

  @override
  String get lookHighContrast => 'Yüksek kontrast';

  @override
  String get lookSilvery => 'Gümüşi';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Çarpıcı';

  @override
  String get lookCustom => 'Kendi LUT dosyanız';

  @override
  String get progressAnalyzing => 'Kamera hareketi analiz ediliyor';

  @override
  String get progressMeasuringColors => 'Renkler ölçülüyor';

  @override
  String get progressPreparing => 'Kareler hazırlanıyor';

  @override
  String get progressEnhancing => 'İyileştiriliyor';

  @override
  String get progressPreview => 'Önizleme oluşturuluyor';

  @override
  String get progressUpscaling => 'Büyütülüyor';

  @override
  String get measuringMovie => 'Video analiz ediliyor';

  @override
  String get renderingFirstPreview => 'İlk önizleme oluşturuluyor';

  @override
  String get loadingClip => 'Klip yükleniyor';

  @override
  String get renderingPreviewClip => 'Önizleme klibi oluşturuluyor';

  @override
  String get play => 'Oynat';

  @override
  String get pause => 'Duraklat';

  @override
  String get resume => 'Sürdür';

  @override
  String get close => 'Kapat';

  @override
  String get original => 'Özgün';

  @override
  String get enhanced => 'İyileştirilmiş';

  @override
  String playPreview(int seconds) {
    return '$seconds saniyelik önizlemeyi oynat';
  }

  @override
  String get backToStillFrame => 'Durağan kareye dön';

  @override
  String get exportingWholeMovie => 'Videonun tamamı dışa aktarılıyor';

  @override
  String exportingRange(String start, String end) {
    return '$start ile $end arası dışa aktarılıyor';
  }

  @override
  String get startHere => 'Burada başlat';

  @override
  String get endHere => 'Burada bitir';

  @override
  String get exportWholeMovie => 'Videonun tamamını dışa aktar';

  @override
  String get exportQueue => 'Dışa aktarma kuyruğu';

  @override
  String get exportQueueHelp =>
      'Dışa aktarmalar en üstten başlayarak birer birer çalışır. Sırayı değiştirmek için sürükleyin.';

  @override
  String get clearFinished => 'Bitenleri temizle';

  @override
  String queueFromInto(String source, String folder) {
    return 'Kaynak: $source, hedef klasör: $folder';
  }

  @override
  String get cancelAndRemove => 'İptal et ve kaldır';

  @override
  String get remove => 'Kaldır';

  @override
  String timeLeft(String time) {
    return '$time kaldı';
  }

  @override
  String get queueStarting => 'Başlatılıyor';

  @override
  String queueWaiting(int place, String duration) {
    return 'Bekliyor, sıra: $place, $duration video';
  }

  @override
  String get statusPaused => 'Duraklatıldı';

  @override
  String get statusDone => 'Tamamlandı';

  @override
  String get statusFailed => 'Başarısız';

  @override
  String exportingFile(String file) {
    return '$file dışa aktarılıyor';
  }

  @override
  String exportingFileBackground(String file) {
    return '$file arka planda dışa aktarılıyor';
  }

  @override
  String pausedFile(String file) {
    return '$file duraklatıldı';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file arka planda duraklatıldı';
  }

  @override
  String get openAnotherMeanwhile => 'Bu sırada başka bir video açabilirsiniz';

  @override
  String framesPerSecond(String rate) {
    return 'Saniyede $rate kare';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kuyrukta $count tane daha',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path kaydedildi';
  }

  @override
  String get revealInFinder => 'Finder\'da göster';

  @override
  String get revealInExplorer => 'Dosya Gezgini\'nde göster';

  @override
  String get revealInFolder => 'Klasörde göster';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer\'ın $version sürümü kullanıma sunuldu.';
  }

  @override
  String get download => 'İndir';

  @override
  String get fileTypeMovies => 'Videolar';

  @override
  String get fileTypeLuts => '3D LUT dosyaları';

  @override
  String errorExportFailed(String file) {
    return '$file dışa aktarılamadı.';
  }

  @override
  String errorOpen(String file) {
    return '$file açılamadı.';
  }

  @override
  String errorLut(String file) {
    return '$file filtre olarak kullanılamadı.';
  }

  @override
  String get errorMeasure => 'Seçili bölüm ölçülemedi.';

  @override
  String get errorPreviewClip => 'Önizleme klibi oluşturulamadı.';

  @override
  String get errorPreview => 'Önizleme oluşturulamadı.';

  @override
  String get errorOverwriteOriginal =>
      'Başka bir ad seçin. Özgün videonun üzerine asla yazılmaz.';

  @override
  String errorQueueCollision(String file) {
    return 'Kuyruktaki başka bir dışa aktarma zaten $file dosyasına yazıyor. Başka bir ad seçin.';
  }

  @override
  String get reasonDv => 'Dosya DV video içeriyor.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Saniyede $rate kare ve sessiz, bir film taraması gibi.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Saniyede $rate kare hızında, sesli film gibi.';
  }

  @override
  String get reasonHeadSwitching =>
      'Alt satırlar, bir video kasetinin kafa geçişindeki gibi yırtılıyor.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Saniyede $rate karelik küçük bir görüntü, eski bir dijital kamera gibi.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return '$codec olarak kaydedilmiş küçük bir görüntü, eski bir dijital kamera gibi.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Renkler, analog bir video kaseti kadar gürültülü.';

  @override
  String get reasonDvd => 'Dosya, bir DVD gibi MPEG-2 video içeriyor.';

  @override
  String reasonSharp(int height) {
    return 'Kaset izi olmayan, $height satırlık keskin bir görüntü.';
  }

  @override
  String get reasonStandardDefinition =>
      'Çoğunlukla VHS\'ten gelen standart çözünürlüklü bir görüntü.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Kaset izi olmayan standart çözünürlüklü bir görüntü, DV gibi.';

  @override
  String get durationUnderMinute => 'bir dakikadan az';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
