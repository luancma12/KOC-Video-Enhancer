// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get openMovie => 'Buka video';

  @override
  String get undoTooltip => 'Buat asal';

  @override
  String get redoTooltip => 'Buat semula';

  @override
  String get openAnotherMovie => 'Buka video lain';

  @override
  String get openAnotherMovieTooltip =>
      'Eksport terus berjalan semasa anda membuka dan menyediakan video lain';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate bingkai sesaat';
  }

  @override
  String get addToExportQueue => 'Tambah ke baris gilir eksport';

  @override
  String get exportEnhancedMovie => 'Eksport video yang dipertingkat';

  @override
  String get aboutTooltip => 'Perihal Open Video Enhancer';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystemDefault => 'Lalai sistem';

  @override
  String exportFileName(String name) {
    return '$name dipertingkat';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Percuma dan sumber terbuka di bawah lesen MIT. Alat yang disertakan mengekalkan lesen masing-masing, yang tersenarai di bawah \"$viewLicenses\".';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Dibuat oleh $author';
  }

  @override
  String get aboutWebsite => 'Laman web';

  @override
  String get aboutSourceCode => 'Kod sumber';

  @override
  String get welcomeTitle => 'Lepaskan video di sini';

  @override
  String get welcomeDescription =>
      'Sebarang video, daripada pindahan filem atau VHS hingga rakaman telefon, dibersihkan tanpa menghilangkan rupa asal medianya.';

  @override
  String get toolsTitle => 'ffmpeg diperlukan';

  @override
  String get toolsBundledFailed =>
      'ffmpeg yang disertakan dengan Open Video Enhancer tidak dapat dimulakan pada komputer ini. Anda boleh memasang salinan anda sendiri sebagai ganti.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer menjalankan kerjanya dengan ffmpeg, alat video percuma dan sumber terbuka. Pasang binaan yang menyertakan libvidstab, contohnya dari ffmpeg.org, dan pilih folder tempat ia berada.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer menjalankan kerjanya dengan ffmpeg, alat video percuma dan sumber terbuka. Pasang versi penuhnya dengan Homebrew dengan menjalankan arahan ini dalam Terminal:';

  @override
  String get toolsPlainFormula =>
      'Formula ffmpeg biasa juga boleh digunakan, dengan penstabilan yang lebih ringkas.';

  @override
  String get toolsCheckAgain => 'Semak semula';

  @override
  String get toolsChooseFolder => 'Pilih folder ffmpeg';

  @override
  String get navEnhance => 'Pertingkat';

  @override
  String get navQueue => 'Baris gilir';

  @override
  String get sectionCleanup => 'Pembersihan';

  @override
  String get sectionStabilize => 'Penstabilan';

  @override
  String get sectionCharacter => 'Ciri asal';

  @override
  String get sectionDetail => 'Perincian';

  @override
  String get sectionColor => 'Warna';

  @override
  String get sectionFrame => 'Bingkai';

  @override
  String get sectionSound => 'Bunyi';

  @override
  String get sectionExportFormat => 'Format eksport';

  @override
  String get sectionFilter => 'Penapis';

  @override
  String get noiseLabel => 'Hingar';

  @override
  String get noiseHelp =>
      'Membuang hingar yang berubah dari bingkai ke bingkai.';

  @override
  String get noiseMethodLabel => 'Kaedah hingar';

  @override
  String get noiseMethodHelp =>
      'Pantas melicinkan setiap bingkai ke arah bingkai sebelumnya. Seimbang hanya mempuratakan piksel yang kekal pegun. Terbaik menambah satu laluan yang lebih perlahan untuk mencari tompok serupa dalam setiap bingkai. Pampasan gerakan mengikut pergerakan dari bingkai ke bingkai, jadi ia membuang lebih banyak butiran tanpa mencomotkan gambar.';

  @override
  String get motionUnavailableNote =>
      'Pembuangan hingar dengan pampasan gerakan memerlukan VapourSynth yang disertakan dengan apl, dan pada macOS ia memerlukan macOS 15 atau lebih baharu. Terbaik digunakan sebagai ganti.';

  @override
  String get colorNoiseLabel => 'Hingar warna';

  @override
  String get colorNoiseHelp =>
      'Melicinkan bintik dan comotan berwarna tanpa menyentuh perincian kecerahan.';

  @override
  String get compressionBlocksLabel => 'Blok mampatan';

  @override
  String get compressionBlocksHelp =>
      'Melembutkan tepi blok yang ditinggalkan oleh pindahan berkadar bit rendah.';

  @override
  String get dustLabel => 'Habuk dan calar';

  @override
  String get dustHelp =>
      'Membaiki bintik yang muncul pada satu bingkai sahaja. Boleh juga membuang perincian kecil yang bergerak pantas.';

  @override
  String get flickerLabel => 'Kerlipan';

  @override
  String get flickerHelp =>
      'Meratakan kecerahan yang turun naik dari bingkai ke bingkai.';

  @override
  String get flickerDetail => 'Ratakan kecerahan';

  @override
  String get steadinessLabel => 'Kestabilan';

  @override
  String get steadinessHelp =>
      'Melicinkan kamera yang bergoyang, yang turut membantu pembuangan hingar.';

  @override
  String get movingEdgesLabel => 'Tepi bergerak';

  @override
  String get movingEdgesHelp =>
      'Zum masuk menyembunyikan tepi yang ditinggalkan oleh gambar yang distabilkan. Isi mengulang gambar di situ dan Biar hitam menunjukkannya.';

  @override
  String get deshakeNote =>
      'Penstabilan yang lebih ringkas sedang digunakan. Gunakan ffmpeg dengan libvidstab, seperti ffmpeg-full daripada Homebrew, untuk kaedah dua laluan yang lebih stabil.';

  @override
  String get keepTextureLabel => 'Kekalkan tekstur';

  @override
  String get keepTextureHelp =>
      'Mencampurkan semula sebahagian butiran dan hingar asal supaya gambar tidak kelihatan seperti lilin.';

  @override
  String get addGrainLabel => 'Tambah butiran';

  @override
  String get addGrainHelp =>
      'Melapisi gambar akhir dengan butiran halus seperti filem.';

  @override
  String get cadenceLabel => 'Kadens asal';

  @override
  String get cadenceHelp =>
      'Membuang bingkai berulang supaya gerakan berjalan pada kadar bingkai semasa video dirakam.';

  @override
  String get cadenceNone => 'Tiada bingkai berulang ditemui';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Satu daripada setiap $cycle bingkai ialah ulangan',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Dirakam pada';

  @override
  String get recordedAtHelp =>
      'Kadar bingkai semasa filem dirakam, selalunya 16 atau 18 untuk 8 mm. Filem yang diimbas pada kadar bingkai lebih tinggi dimainkan terlalu laju; ini mengembalikan gambar dan bunyi kepada kelajuan semasa dirakam.';

  @override
  String recordedAtRate(int rate) {
    return '$rate bingkai sesaat';
  }

  @override
  String get heightLabel => 'Ketinggian';

  @override
  String get heightHelp =>
      'Ketinggian video yang dieksport. Lebarnya mengikut bentuk gambar.';

  @override
  String get learnedUpscalingLabel => 'Upscaling AI';

  @override
  String get learnedUpscalingHelp =>
      'Rangkaian neural melukis semula perincian halus seperti mata, rambut dan tepi semasa gambar dibesarkan, lalu dicampur dengan pembesaran biasa mengikut nilai ini. Ia perlahan, kira-kira empat kali tempoh video atau lebih lama. Paling baik sekitar 50.';

  @override
  String get upscalingNoGpuNote =>
      'Upscaling AI tidak dapat berjalan pada pemproses grafik komputer ini, jadi pembesaran biasa digunakan.';

  @override
  String get upscalingMissingNote =>
      'Upscaling AI memerlukan Real-ESRGAN yang disertakan dengan apl, jadi pembesaran biasa digunakan.';

  @override
  String get upscalingNoEnlargementNote =>
      'Ketinggian yang dipilih tidak membesarkan gambar, jadi upscaling AI tidak memberi kesan. Pilih ketinggian yang lebih besar.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Mengambil masa kira-kira $duration untuk seluruh video, $frames bingkai pada kira-kira $rate bingkai sesaat.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Mengambil masa kira-kira $duration untuk bahagian yang dipilih, $frames bingkai pada kira-kira $rate bingkai sesaat.';
  }

  @override
  String get clarityLabel => 'Kejelasan';

  @override
  String get clarityHelp =>
      'Menaikkan kontras antara kawasan yang bersebelahan.';

  @override
  String get sharpenLabel => 'Tajamkan';

  @override
  String get sharpenHelp => 'Menajamkan tepi halus selepas penskalaan.';

  @override
  String get restoreColorsLabel => 'Pulihkan warna';

  @override
  String get restoreColorsHelp =>
      'Mengukur setiap syot, membuang rona warnanya dan memulihkan julat tonanya, untuk filem yang pudar atau berona.';

  @override
  String get whiteBalanceLabel => 'Imbangan putih';

  @override
  String get whiteBalanceHelp =>
      'Menarik rona warna ke arah neutral, babak demi babak.';

  @override
  String get levelsLabel => 'Aras';

  @override
  String get levelsHelp => 'Meregangkan semula hitam dan putih yang pudar.';

  @override
  String get warmthLabel => 'Kehangatan';

  @override
  String get brightnessLabel => 'Kecerahan';

  @override
  String get contrastLabel => 'Kontras';

  @override
  String get saturationLabel => 'Ketepuan';

  @override
  String get midtonesLabel => 'Tona tengah';

  @override
  String get midtonesHelp =>
      'Menaikkan atau menurunkan bahagian tengah julat kecerahan.';

  @override
  String get blackBordersLabel => 'Jidar hitam';

  @override
  String get blackBordersHelp =>
      'Memangkas ke kawasan yang mengandungi gambar.';

  @override
  String get blackBordersNone => 'Tiada jidar ditemui';

  @override
  String blackBordersFound(int width, int height) {
    return 'Gambar ialah $width x $height';
  }

  @override
  String get rotateLabel => 'Putar';

  @override
  String get rotateHelp =>
      'Memutar gambar yang dirakam atau diimbas terbalik. Jidar hitam dan pangkasan mengikut gambar yang telah diputar.';

  @override
  String get rotateNone => 'Tiada';

  @override
  String get rotateClockwise => '90° ikut arah jam';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° lawan arah jam';

  @override
  String get mirrorLabel => 'Cermin';

  @override
  String get mirrorHelp =>
      'Menterbalikkan gambar dari kiri ke kanan, untuk filem yang diimbas dari sisi yang salah.';

  @override
  String get mirrorDetail => 'Tukar kiri dan kanan';

  @override
  String get aspectLabel => 'Bentuk';

  @override
  String get aspectHelp =>
      'Bentuk paparan seluruh bingkai. Tukar apabila orang kelihatan terlalu kurus atau terlalu lebar, seperti pada DV dan DVD skrin lebar yang ditanda 4:3.';

  @override
  String get asStored => 'Seperti disimpan';

  @override
  String get trimTopLabel => 'Pangkas atas';

  @override
  String get trimBottomLabel => 'Pangkas bawah';

  @override
  String get trimBottomHelp =>
      'Menyembunyikan garis berkelip di bahagian bawah pita atau tepi bingkai filem seterusnya.';

  @override
  String get trimLeftLabel => 'Pangkas kiri';

  @override
  String get trimRightLabel => 'Pangkas kanan';

  @override
  String get deinterlaceLabel => 'Deinterlace';

  @override
  String get deinterlaceHelp =>
      'Menukar dua medan video berjalin (interlaced) kepada bingkai penuh, yang mengekalkan gerakan lancar video.';

  @override
  String get deinterlaceAutomaticOn => 'Automatik (hidup)';

  @override
  String get deinterlaceAutomaticOff => 'Automatik (mati)';

  @override
  String get formatLabel => 'Format';

  @override
  String get qualityLabel => 'Kualiti';

  @override
  String get qualityHelp =>
      'Kualiti lebih tinggi mengekalkan lebih banyak butiran dan menghasilkan fail lebih besar.';

  @override
  String get encodingLabel => 'Pengekodan';

  @override
  String get filterLabel => 'Penapis';

  @override
  String get filterHelp =>
      'Memberi gambar akhir suatu rupa. Ia digunakan selepas semua tetapan lain dan kelihatan dalam pratonton.';

  @override
  String get filterStrengthLabel => 'Kekuatan';

  @override
  String get filterStrengthHelp => 'Sekuat mana penapis digunakan.';

  @override
  String get lutNoFile => 'Tiada fail dipilih.';

  @override
  String get lutChooseFile => 'Pilih fail';

  @override
  String get lutChangeFile => 'Tukar fail';

  @override
  String get soundNone =>
      'Video ini tiada bunyi, jadi tiada apa yang perlu dibersihkan.';

  @override
  String get channelsLabel => 'Saluran';

  @override
  String get channelsHelp =>
      'Menggunakan satu saluran di kedua-dua sisi apabila saluran lain senyap, berdengung atau berdetap, atau mencampurkan kedua-duanya menjadi satu.';

  @override
  String get channelsAsRecorded => 'Seperti dirakam';

  @override
  String get channelsLeft => 'Kiri sahaja';

  @override
  String get channelsRight => 'Kanan sahaja';

  @override
  String get channelsMix => 'Campur kedua-duanya';

  @override
  String get rumbleLabel => 'Gemuruh';

  @override
  String get rumbleHelp =>
      'Membuang gemuruh rendah daripada angin, pegangan kamera dan motor.';

  @override
  String get rumbleDetail => 'Buang gemuruh';

  @override
  String get humLabel => 'Dengung elektrik';

  @override
  String get humHelp =>
      'Membuang dengung grid kuasa dan nada harmoniknya. Automatik mengesan dengung 50 Hz atau 60 Hz dalam jeda.';

  @override
  String get hissLabel => 'Desis';

  @override
  String get hissHelp =>
      'Mengurangkan desis pita yang berterusan, seperti yang kedengaran pada bahagiannya yang paling senyap. Nilai tinggi boleh membuat suara kedengaran nipis.';

  @override
  String get whistleLabel => 'Siulan garis';

  @override
  String get whistleHelp =>
      'Membuang siulan nyaring yang dibocorkan ke dalam bunyi oleh garis gambar kamera video atau televisyen.';

  @override
  String get whistleDetail => 'Buang siulan';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Buang siulan $frequency Hz';
  }

  @override
  String get pausesLabel => 'Jeda';

  @override
  String get pausesHelp =>
      'Mengurangkan hingar yang tinggal antara perkataan dan bunyi.';

  @override
  String get pausesDetail => 'Senyapkan jeda';

  @override
  String get loudnessLabel => 'Kelantangan';

  @override
  String get loudnessHelp =>
      'Padankan membawa video ke kelantangan biasa dengan satu gandaan tetap dan mengekalkan perbezaan antara bahagian perlahan dan kuat. Ratakan juga menaikkan bahagian perlahan dan merendahkan bahagian kuat.';

  @override
  String get soundMeasuring => 'Mengukur hingar dan dengung bunyi.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Aras hingar $floor dB, tiada dengung ditemui.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Aras hingar $floor dB, dengung $frequency Hz ditemui.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Bunyi tidak dapat diukur, jadi pengurangan desis menganggap aras hingar $floor dB.';
  }

  @override
  String get presets => 'Pratetap';

  @override
  String get enhancement => 'Peningkatan';

  @override
  String get choosePreset => 'Pilih pratetap';

  @override
  String get presetSuggested => 'Dicadangkan';

  @override
  String presetSuggestedFor(String reason) {
    return 'Dicadangkan untuk video ini. $reason';
  }

  @override
  String get adjustedByHand => 'Dilaraskan manual';

  @override
  String get withFilter => 'Dengan penapis';

  @override
  String get backToPreset => 'Kembali ke pratetap';

  @override
  String get savePreset => 'Simpan pratetap';

  @override
  String get deletePreset => 'Padam pratetap';

  @override
  String deletePresetQuestion(String name) {
    return 'Padam pratetap \"$name\"?';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get delete => 'Padam';

  @override
  String get save => 'Simpan';

  @override
  String get overwrite => 'Tulis ganti';

  @override
  String get presetName => 'Nama';

  @override
  String get presetBuiltInError =>
      'Pratetap terbina dalam tidak boleh ditulis ganti.';

  @override
  String presetOverwrites(String name) {
    return 'Menulis ganti pratetap anda \"$name\".';
  }

  @override
  String get mediumFilm => 'Filem 8 mm';

  @override
  String get mediumFilm16 => 'Filem 16 mm';

  @override
  String get mediumVideo8 => 'Video8 dan Hi8';

  @override
  String get mediumDigitalCamera => 'Kamera digital awal';

  @override
  String get mediumRecent => 'Telefon atau kamera baharu';

  @override
  String get strengthGentle => 'Lembut';

  @override
  String get strengthBalanced => 'Sederhana';

  @override
  String get strengthStrong => 'Kuat';

  @override
  String get denoiseFast => 'Pantas';

  @override
  String get denoiseBalanced => 'Seimbang';

  @override
  String get denoiseBest => 'Terbaik';

  @override
  String get denoiseMotion => 'Pampasan gerakan';

  @override
  String get deinterlaceAutomatic => 'Automatik';

  @override
  String get deinterlaceAlways => 'Sentiasa';

  @override
  String get deinterlaceNever => 'Tidak pernah';

  @override
  String get edgesZoom => 'Zum masuk';

  @override
  String get edgesFill => 'Isi';

  @override
  String get edgesBlack => 'Biar hitam';

  @override
  String get humOff => 'Mati';

  @override
  String get humAutomatic => 'Automatik';

  @override
  String get loudnessOff => 'Mati';

  @override
  String get loudnessMatch => 'Padankan';

  @override
  String get loudnessEvenOut => 'Ratakan';

  @override
  String get heightOriginal => 'Asal';

  @override
  String codecHardware(String codec) {
    return '$codec (perkakasan)';
  }

  @override
  String get speedFast => 'Pantas';

  @override
  String get speedBalanced => 'Seimbang';

  @override
  String get speedSmallest => 'Fail terkecil';

  @override
  String get lookGroupWarm => 'Hangat';

  @override
  String get lookGroupCool => 'Sejuk';

  @override
  String get lookGroupVintage => 'Vintaj';

  @override
  String get lookGroupFilm => 'Filem';

  @override
  String get lookGroupBlackAndWhite => 'Hitam putih';

  @override
  String get lookGroupCinematic => 'Sinematik';

  @override
  String get lookGroupVivid => 'Terang';

  @override
  String get lookGroupCustom => 'Tersuai';

  @override
  String get lookNone => 'Tiada';

  @override
  String get lookGoldenHour => 'Golden hour';

  @override
  String get lookSepia => 'Sepia';

  @override
  String get lookSunset => 'Matahari terbenam';

  @override
  String get lookNordic => 'Nordik';

  @override
  String get lookMoonlight => 'Cahaya bulan';

  @override
  String get lookArctic => 'Artik';

  @override
  String get lookFaded => 'Pudar';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Tahun 70-an';

  @override
  String get lookInstant => 'Foto segera';

  @override
  String get lookSlideFilm => 'Filem slaid';

  @override
  String get lookNegativeFilm => 'Filem negatif';

  @override
  String get lookCrossProcessed => 'Cross-process';

  @override
  String get lookNeutral => 'Neutral';

  @override
  String get lookHighContrast => 'Kontras tinggi';

  @override
  String get lookSilvery => 'Keperakan';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Menyerlah';

  @override
  String get lookCustom => 'Fail LUT anda sendiri';

  @override
  String get progressAnalyzing => 'Menganalisis gerakan kamera';

  @override
  String get progressMeasuringColors => 'Mengukur warna';

  @override
  String get progressPreparing => 'Menyediakan bingkai';

  @override
  String get progressEnhancing => 'Mempertingkat';

  @override
  String get progressPreview => 'Memaparkan pratonton';

  @override
  String get progressUpscaling => 'Menjalankan upscaling';

  @override
  String get measuringMovie => 'Mengukur video';

  @override
  String get renderingFirstPreview => 'Memaparkan pratonton pertama';

  @override
  String get loadingClip => 'Memuatkan klip';

  @override
  String get renderingPreviewClip => 'Memaparkan klip pratonton';

  @override
  String get play => 'Main';

  @override
  String get pause => 'Jeda';

  @override
  String get resume => 'Sambung';

  @override
  String get close => 'Tutup';

  @override
  String get original => 'Asal';

  @override
  String get enhanced => 'Dipertingkat';

  @override
  String playPreview(int seconds) {
    return 'Main pratonton $seconds saat';
  }

  @override
  String get backToStillFrame => 'Kembali ke bingkai pegun';

  @override
  String get exportingWholeMovie => 'Mengeksport seluruh video';

  @override
  String exportingRange(String start, String end) {
    return 'Mengeksport $start hingga $end';
  }

  @override
  String get startHere => 'Mula di sini';

  @override
  String get endHere => 'Tamat di sini';

  @override
  String get exportWholeMovie => 'Eksport seluruh video';

  @override
  String get exportQueue => 'Baris gilir eksport';

  @override
  String get exportQueueHelp =>
      'Eksport dijalankan satu demi satu dari atas. Seret untuk menukar susunan.';

  @override
  String get clearFinished => 'Kosongkan yang selesai';

  @override
  String queueFromInto(String source, String folder) {
    return 'Daripada $source ke $folder';
  }

  @override
  String get cancelAndRemove => 'Batal dan alih keluar';

  @override
  String get remove => 'Alih keluar';

  @override
  String timeLeft(String time) {
    return '$time lagi';
  }

  @override
  String get queueStarting => 'Memulakan';

  @override
  String queueWaiting(int place, String duration) {
    return 'Menunggu, nombor $place dalam barisan, video $duration';
  }

  @override
  String get statusPaused => 'Dijeda';

  @override
  String get statusDone => 'Selesai';

  @override
  String get statusFailed => 'Gagal';

  @override
  String exportingFile(String file) {
    return 'Mengeksport $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Mengeksport $file di latar belakang';
  }

  @override
  String pausedFile(String file) {
    return '$file dijeda';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file dijeda di latar belakang';
  }

  @override
  String get openAnotherMeanwhile =>
      'Sementara itu, anda boleh membuka video lain';

  @override
  String framesPerSecond(String rate) {
    return '$rate bingkai sesaat';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lagi dalam baris gilir',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path disimpan';
  }

  @override
  String get revealInFinder => 'Tunjukkan dalam Finder';

  @override
  String get revealInExplorer => 'Tunjukkan dalam Penjelajah Fail';

  @override
  String get revealInFolder => 'Tunjukkan dalam folder';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer versi $version kini tersedia.';
  }

  @override
  String get download => 'Muat turun';

  @override
  String get fileTypeMovies => 'Video';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'Eksport $file gagal.';
  }

  @override
  String errorOpen(String file) {
    return 'Tidak dapat membuka $file.';
  }

  @override
  String errorLut(String file) {
    return 'Tidak dapat menggunakan $file sebagai penapis.';
  }

  @override
  String get errorMeasure => 'Tidak dapat mengukur bahagian yang dipilih.';

  @override
  String get errorPreviewClip => 'Tidak dapat memaparkan klip pratonton.';

  @override
  String get errorPreview => 'Tidak dapat memaparkan pratonton.';

  @override
  String get errorOverwriteOriginal =>
      'Pilih nama lain. Video asal tidak akan sekali-kali ditulis ganti.';

  @override
  String errorQueueCollision(String file) {
    return 'Eksport lain dalam baris gilir sudah menulis ke $file. Pilih nama lain.';
  }

  @override
  String get reasonDv => 'Fail ini mengandungi video DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Tanpa bunyi pada $rate bingkai sesaat, seperti imbasan filem.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Berjalan pada $rate bingkai sesaat, seperti filem berbunyi.';
  }

  @override
  String get reasonHeadSwitching =>
      'Baris paling bawah terkoyak seperti pertukaran kepala (head switching) pita video.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Gambar kecil pada $rate bingkai sesaat, seperti kamera digital awal.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Gambar kecil yang disimpan sebagai $codec, seperti kamera digital awal.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Warnanya sehingar warna pita video analog.';

  @override
  String get reasonDvd => 'Fail ini mengandungi video MPEG-2, seperti DVD.';

  @override
  String reasonSharp(int height) {
    return 'Gambar tajam $height garis tanpa tanda pita.';
  }

  @override
  String get reasonStandardDefinition =>
      'Gambar definisi standard, yang selalunya berasal daripada VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Gambar definisi standard tanpa tanda pita, seperti DV.';

  @override
  String get durationUnderMinute => 'kurang daripada seminit';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minit',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
