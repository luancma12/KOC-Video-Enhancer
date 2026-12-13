// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get openMovie => 'Buka video';

  @override
  String get undoTooltip => 'Urungkan';

  @override
  String get redoTooltip => 'Ulangi';

  @override
  String get openAnotherMovie => 'Buka video lain';

  @override
  String get openAnotherMovieTooltip =>
      'Ekspor tetap berjalan selagi Anda membuka dan mengatur video lain';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate frame per detik';
  }

  @override
  String get addToExportQueue => 'Tambahkan ke antrean ekspor';

  @override
  String get exportEnhancedMovie => 'Ekspor video yang disempurnakan';

  @override
  String get aboutTooltip => 'Tentang Open Video Enhancer';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystemDefault => 'Default sistem';

  @override
  String exportFileName(String name) {
    return '$name disempurnakan';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Gratis dan open source dengan lisensi MIT. Alat yang disertakan tetap memakai lisensinya masing-masing, yang tercantum di \"$viewLicenses\".';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Dibuat oleh $author';
  }

  @override
  String get aboutWebsite => 'Situs web';

  @override
  String get aboutSourceCode => 'Kode sumber';

  @override
  String get welcomeTitle => 'Letakkan video di sini';

  @override
  String get welcomeDescription =>
      'Video apa pun, dari hasil transfer film atau VHS hingga rekaman ponsel, dibersihkan tanpa menghilangkan ciri khas media aslinya.';

  @override
  String get toolsTitle => 'ffmpeg diperlukan';

  @override
  String get toolsBundledFailed =>
      'ffmpeg bawaan Open Video Enhancer tidak dapat dijalankan di komputer ini. Sebagai gantinya, Anda dapat memasang ffmpeg sendiri.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer bekerja dengan ffmpeg, alat video gratis dan open source. Pasang build yang menyertakan libvidstab, misalnya dari ffmpeg.org, lalu pilih folder tempatnya berada.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer bekerja dengan ffmpeg, alat video gratis dan open source. Pasang versi lengkapnya dengan Homebrew dengan menjalankan perintah ini di Terminal:';

  @override
  String get toolsPlainFormula =>
      'Formula ffmpeg biasa juga bisa dipakai, dengan stabilisasi yang lebih sederhana.';

  @override
  String get toolsCheckAgain => 'Periksa lagi';

  @override
  String get toolsChooseFolder => 'Pilih folder ffmpeg';

  @override
  String get navEnhance => 'Sempurnakan';

  @override
  String get navQueue => 'Antrean';

  @override
  String get sectionCleanup => 'Pembersihan';

  @override
  String get sectionStabilize => 'Stabilisasi';

  @override
  String get sectionCharacter => 'Karakter';

  @override
  String get sectionDetail => 'Detail';

  @override
  String get sectionColor => 'Warna';

  @override
  String get sectionFrame => 'Bingkai';

  @override
  String get sectionSound => 'Suara';

  @override
  String get sectionExportFormat => 'Format ekspor';

  @override
  String get sectionFilter => 'Filter';

  @override
  String get noiseLabel => 'Noise';

  @override
  String get noiseHelp =>
      'Menghilangkan noise yang berubah dari frame ke frame.';

  @override
  String get noiseMethodLabel => 'Metode noise';

  @override
  String get noiseMethodHelp =>
      'Cepat menghaluskan setiap frame ke arah frame sebelumnya. Seimbang hanya merata-ratakan piksel yang diam. Terbaik menambahkan proses yang lebih lambat untuk mencari bagian serupa di dalam setiap frame. Kompensasi gerak mengikuti gerakan dari frame ke frame, sehingga menghilangkan jauh lebih banyak butiran tanpa membuat gambar belepotan.';

  @override
  String get motionUnavailableNote =>
      'Penghilangan noise dengan kompensasi gerak memerlukan VapourSynth bawaan aplikasi, yang di macOS memerlukan macOS 15 atau yang lebih baru. Terbaik digunakan sebagai gantinya.';

  @override
  String get colorNoiseLabel => 'Noise warna';

  @override
  String get colorNoiseHelp =>
      'Menghaluskan bintik dan noda warna tanpa mengubah detail kecerahan.';

  @override
  String get compressionBlocksLabel => 'Blok kompresi';

  @override
  String get compressionBlocksHelp =>
      'Melembutkan tepi blok yang tertinggal dari transfer dengan bitrate rendah.';

  @override
  String get dustLabel => 'Debu dan goresan';

  @override
  String get dustHelp =>
      'Memperbaiki bintik yang hanya muncul di satu frame. Juga dapat menghapus detail kecil yang bergerak cepat.';

  @override
  String get flickerLabel => 'Kedipan';

  @override
  String get flickerHelp =>
      'Meratakan kecerahan yang naik turun dari frame ke frame.';

  @override
  String get flickerDetail => 'Ratakan kecerahan';

  @override
  String get steadinessLabel => 'Kestabilan';

  @override
  String get steadinessHelp =>
      'Menghaluskan kamera yang goyang, yang juga membantu penghilangan noise.';

  @override
  String get movingEdgesLabel => 'Tepi bergerak';

  @override
  String get movingEdgesHelp =>
      'Perbesar menyembunyikan tepi yang ditinggalkan gambar yang distabilkan. Isi mengulang gambar di sana, dan Biarkan hitam menampilkannya.';

  @override
  String get deshakeNote =>
      'Stabilisasi yang lebih sederhana sedang digunakan. Gunakan ffmpeg dengan libvidstab, seperti ffmpeg-full dari Homebrew, untuk metode dua tahap yang lebih stabil.';

  @override
  String get keepTextureLabel => 'Jaga tekstur';

  @override
  String get keepTextureHelp =>
      'Mencampurkan kembali sebagian butiran dan noise asli agar gambar tidak tampak seperti lilin.';

  @override
  String get addGrainLabel => 'Tambah butiran';

  @override
  String get addGrainHelp =>
      'Melapisi gambar akhir dengan butiran halus seperti film.';

  @override
  String get cadenceLabel => 'Kadensi asli';

  @override
  String get cadenceHelp =>
      'Membuang frame berulang agar gerakan berjalan pada frame rate saat video direkam.';

  @override
  String get cadenceNone => 'Tidak ada frame berulang';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Satu dari $cycle frame adalah ulangan',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Direkam pada';

  @override
  String get recordedAtHelp =>
      'Frame rate saat film direkam, sering 16 atau 18 untuk 8 mm. Film yang dipindai pada frame rate lebih tinggi diputar terlalu cepat; ini mengembalikan gambar dan suara ke kecepatan saat direkam.';

  @override
  String recordedAtRate(int rate) {
    return '$rate frame per detik';
  }

  @override
  String get heightLabel => 'Tinggi';

  @override
  String get heightHelp =>
      'Tinggi video yang diekspor. Lebarnya mengikuti bentuk gambar.';

  @override
  String get learnedUpscalingLabel => 'Upscaling AI';

  @override
  String get learnedUpscalingHelp =>
      'Jaringan saraf menggambar ulang detail halus seperti mata, rambut, dan tepi saat gambar diperbesar, lalu mencampurnya dengan pembesaran biasa sebanyak nilai ini. Prosesnya lambat, sekitar empat kali durasi video atau lebih. Paling baik sekitar 50.';

  @override
  String get upscalingNoGpuNote =>
      'Upscaling AI tidak dapat berjalan di prosesor grafis komputer ini, jadi pembesaran biasa yang digunakan.';

  @override
  String get upscalingMissingNote =>
      'Upscaling AI memerlukan Real-ESRGAN bawaan aplikasi, jadi pembesaran biasa yang digunakan.';

  @override
  String get upscalingNoEnlargementNote =>
      'Tinggi yang dipilih tidak memperbesar gambar, jadi upscaling AI tidak berpengaruh. Pilih tinggi yang lebih besar.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Butuh sekitar $duration untuk seluruh video, $frames frame dengan sekitar $rate frame per detik.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Butuh sekitar $duration untuk bagian yang dipilih, $frames frame dengan sekitar $rate frame per detik.';
  }

  @override
  String get clarityLabel => 'Kejernihan';

  @override
  String get clarityHelp => 'Menaikkan kontras antara area yang bersebelahan.';

  @override
  String get sharpenLabel => 'Pertajam';

  @override
  String get sharpenHelp => 'Mempertajam tepi halus setelah penskalaan.';

  @override
  String get restoreColorsLabel => 'Pulihkan warna';

  @override
  String get restoreColorsHelp =>
      'Mengukur setiap shot, menghilangkan semburat warnanya, dan memulihkan rentang nadanya, untuk film yang pudar atau bersemburat warna.';

  @override
  String get whiteBalanceLabel => 'Keseimbangan putih';

  @override
  String get whiteBalanceHelp =>
      'Menarik semburat warna ke arah netral, adegan demi adegan.';

  @override
  String get levelsLabel => 'Level';

  @override
  String get levelsHelp => 'Merentangkan kembali hitam dan putih yang pudar.';

  @override
  String get warmthLabel => 'Kehangatan';

  @override
  String get brightnessLabel => 'Kecerahan';

  @override
  String get contrastLabel => 'Kontras';

  @override
  String get saturationLabel => 'Saturasi';

  @override
  String get midtonesLabel => 'Nada tengah';

  @override
  String get midtonesHelp =>
      'Menaikkan atau menurunkan bagian tengah rentang kecerahan.';

  @override
  String get blackBordersLabel => 'Tepi hitam';

  @override
  String get blackBordersHelp => 'Memotong ke area yang berisi gambar.';

  @override
  String get blackBordersNone => 'Tidak ada tepi hitam';

  @override
  String blackBordersFound(int width, int height) {
    return 'Gambar $width x $height';
  }

  @override
  String get rotateLabel => 'Putar';

  @override
  String get rotateHelp =>
      'Memutar gambar yang direkam atau dipindai terbalik. Tepi hitam dan potongan mengikuti gambar yang sudah diputar.';

  @override
  String get rotateNone => 'Tidak ada';

  @override
  String get rotateClockwise => '90° searah jarum jam';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° berlawanan arah jarum jam';

  @override
  String get mirrorLabel => 'Cermin';

  @override
  String get mirrorHelp =>
      'Membalik gambar dari kiri ke kanan, untuk film yang dipindai dari sisi yang salah.';

  @override
  String get mirrorDetail => 'Tukar kiri dan kanan';

  @override
  String get aspectLabel => 'Bentuk';

  @override
  String get aspectHelp =>
      'Bentuk tampilan seluruh frame. Ubah bila orang tampak terlalu kurus atau terlalu lebar, seperti pada DV dan DVD layar lebar yang ditandai 4:3.';

  @override
  String get asStored => 'Sesuai simpanan';

  @override
  String get trimTopLabel => 'Potong atas';

  @override
  String get trimBottomLabel => 'Potong bawah';

  @override
  String get trimBottomHelp =>
      'Menyembunyikan garis berkedip di bagian bawah pita atau tepi frame film berikutnya.';

  @override
  String get trimLeftLabel => 'Potong kiri';

  @override
  String get trimRightLabel => 'Potong kanan';

  @override
  String get deinterlaceLabel => 'Deinterlace';

  @override
  String get deinterlaceHelp =>
      'Mengubah dua field video interlaced menjadi frame utuh, sehingga gerakan halus khas video tetap terjaga.';

  @override
  String get deinterlaceAutomaticOn => 'Otomatis (aktif)';

  @override
  String get deinterlaceAutomaticOff => 'Otomatis (nonaktif)';

  @override
  String get formatLabel => 'Format';

  @override
  String get qualityLabel => 'Kualitas';

  @override
  String get qualityHelp =>
      'Kualitas lebih tinggi mempertahankan lebih banyak butiran dan menghasilkan file lebih besar.';

  @override
  String get encodingLabel => 'Encoding';

  @override
  String get filterLabel => 'Filter';

  @override
  String get filterHelp =>
      'Memberi tampilan khas pada gambar akhir. Diterapkan setelah semua pengaturan lain dan terlihat di pratinjau.';

  @override
  String get filterStrengthLabel => 'Kekuatan';

  @override
  String get filterStrengthHelp => 'Seberapa kuat filter diterapkan.';

  @override
  String get lutNoFile => 'Belum ada file yang dipilih.';

  @override
  String get lutChooseFile => 'Pilih file';

  @override
  String get lutChangeFile => 'Ganti file';

  @override
  String get soundNone =>
      'Video ini tidak memiliki suara, jadi tidak ada yang perlu dibersihkan.';

  @override
  String get channelsLabel => 'Kanal';

  @override
  String get channelsHelp =>
      'Memakai satu kanal di kedua sisi bila kanal lainnya senyap, berdengung, atau berderak, atau mencampur keduanya menjadi satu.';

  @override
  String get channelsAsRecorded => 'Sesuai rekaman';

  @override
  String get channelsLeft => 'Kiri saja';

  @override
  String get channelsRight => 'Kanan saja';

  @override
  String get channelsMix => 'Campur keduanya';

  @override
  String get rumbleLabel => 'Gemuruh';

  @override
  String get rumbleHelp =>
      'Menghilangkan gemuruh rendah dari angin, pegangan kamera, dan motor.';

  @override
  String get rumbleDetail => 'Hilangkan gemuruh';

  @override
  String get humLabel => 'Dengung listrik';

  @override
  String get humHelp =>
      'Menghilangkan dengung jaringan listrik beserta nada harmonisnya. Otomatis mendeteksi dengung 50 Hz atau 60 Hz di bagian jeda.';

  @override
  String get hissLabel => 'Desis';

  @override
  String get hissHelp =>
      'Mengurangi desis pita yang konstan, seperti yang terdengar di bagian paling sunyi. Nilai tinggi dapat membuat suara orang terdengar tipis.';

  @override
  String get whistleLabel => 'Siulan garis';

  @override
  String get whistleHelp =>
      'Menghilangkan siulan tinggi yang bocor ke suara dari garis gambar kamera video atau televisi.';

  @override
  String get whistleDetail => 'Hilangkan siulan';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Hilangkan siulan $frequency Hz';
  }

  @override
  String get pausesLabel => 'Jeda';

  @override
  String get pausesHelp =>
      'Mengurangi noise yang tersisa di antara kata dan suara.';

  @override
  String get pausesDetail => 'Senyapkan jeda';

  @override
  String get loudnessLabel => 'Kenyaringan';

  @override
  String get loudnessHelp =>
      'Samakan membawa video ke volume umum dengan satu penguatan tetap dan mempertahankan perbedaan antara bagian pelan dan keras. Ratakan juga menaikkan bagian pelan dan menurunkan bagian keras.';

  @override
  String get soundMeasuring => 'Mengukur noise dan dengung suara.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Noise floor $floor dB, tidak ada dengung.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Noise floor $floor dB, dengung $frequency Hz ditemukan.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Suara tidak dapat diukur, jadi pengurangan desis mengasumsikan noise floor $floor dB.';
  }

  @override
  String get presets => 'Preset';

  @override
  String get enhancement => 'Penyempurnaan';

  @override
  String get choosePreset => 'Pilih preset';

  @override
  String get presetSuggested => 'Disarankan';

  @override
  String presetSuggestedFor(String reason) {
    return 'Disarankan untuk video ini. $reason';
  }

  @override
  String get adjustedByHand => 'Disesuaikan manual';

  @override
  String get withFilter => 'Dengan filter';

  @override
  String get backToPreset => 'Kembali ke preset';

  @override
  String get savePreset => 'Simpan preset';

  @override
  String get deletePreset => 'Hapus preset';

  @override
  String deletePresetQuestion(String name) {
    return 'Hapus preset \"$name\"?';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get delete => 'Hapus';

  @override
  String get save => 'Simpan';

  @override
  String get overwrite => 'Timpa';

  @override
  String get presetName => 'Nama';

  @override
  String get presetBuiltInError => 'Preset bawaan tidak dapat ditimpa.';

  @override
  String presetOverwrites(String name) {
    return 'Menimpa preset Anda \"$name\".';
  }

  @override
  String get mediumFilm => 'Film 8 mm';

  @override
  String get mediumFilm16 => 'Film 16 mm';

  @override
  String get mediumVideo8 => 'Video8 dan Hi8';

  @override
  String get mediumDigitalCamera => 'Kamera digital awal';

  @override
  String get mediumRecent => 'Ponsel atau kamera baru';

  @override
  String get strengthGentle => 'Lembut';

  @override
  String get strengthBalanced => 'Sedang';

  @override
  String get strengthStrong => 'Kuat';

  @override
  String get denoiseFast => 'Cepat';

  @override
  String get denoiseBalanced => 'Seimbang';

  @override
  String get denoiseBest => 'Terbaik';

  @override
  String get denoiseMotion => 'Kompensasi gerak';

  @override
  String get deinterlaceAutomatic => 'Otomatis';

  @override
  String get deinterlaceAlways => 'Selalu';

  @override
  String get deinterlaceNever => 'Tidak pernah';

  @override
  String get edgesZoom => 'Perbesar';

  @override
  String get edgesFill => 'Isi';

  @override
  String get edgesBlack => 'Biarkan hitam';

  @override
  String get humOff => 'Nonaktif';

  @override
  String get humAutomatic => 'Otomatis';

  @override
  String get loudnessOff => 'Nonaktif';

  @override
  String get loudnessMatch => 'Samakan';

  @override
  String get loudnessEvenOut => 'Ratakan';

  @override
  String get heightOriginal => 'Asli';

  @override
  String codecHardware(String codec) {
    return '$codec (perangkat keras)';
  }

  @override
  String get speedFast => 'Cepat';

  @override
  String get speedBalanced => 'Seimbang';

  @override
  String get speedSmallest => 'File terkecil';

  @override
  String get lookGroupWarm => 'Hangat';

  @override
  String get lookGroupCool => 'Sejuk';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Film';

  @override
  String get lookGroupBlackAndWhite => 'Hitam putih';

  @override
  String get lookGroupCinematic => 'Sinematik';

  @override
  String get lookGroupVivid => 'Cerah';

  @override
  String get lookGroupCustom => 'Kustom';

  @override
  String get lookNone => 'Tidak ada';

  @override
  String get lookGoldenHour => 'Golden hour';

  @override
  String get lookSepia => 'Sepia';

  @override
  String get lookSunset => 'Senja';

  @override
  String get lookNordic => 'Nordik';

  @override
  String get lookMoonlight => 'Cahaya bulan';

  @override
  String get lookArctic => 'Arktik';

  @override
  String get lookFaded => 'Pudar';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Tahun 70-an';

  @override
  String get lookInstant => 'Foto instan';

  @override
  String get lookSlideFilm => 'Film slide';

  @override
  String get lookNegativeFilm => 'Film negatif';

  @override
  String get lookCrossProcessed => 'Cross-process';

  @override
  String get lookNeutral => 'Netral';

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
  String get lookPunchy => 'Mencolok';

  @override
  String get lookCustom => 'File LUT Anda sendiri';

  @override
  String get progressAnalyzing => 'Menganalisis gerakan kamera';

  @override
  String get progressMeasuringColors => 'Mengukur warna';

  @override
  String get progressPreparing => 'Menyiapkan frame';

  @override
  String get progressEnhancing => 'Menyempurnakan';

  @override
  String get progressPreview => 'Merender pratinjau';

  @override
  String get progressUpscaling => 'Melakukan upscaling';

  @override
  String get measuringMovie => 'Mengukur video';

  @override
  String get renderingFirstPreview => 'Merender pratinjau pertama';

  @override
  String get loadingClip => 'Memuat klip';

  @override
  String get renderingPreviewClip => 'Merender klip pratinjau';

  @override
  String get play => 'Putar';

  @override
  String get pause => 'Jeda';

  @override
  String get resume => 'Lanjutkan';

  @override
  String get close => 'Tutup';

  @override
  String get original => 'Asli';

  @override
  String get enhanced => 'Disempurnakan';

  @override
  String playPreview(int seconds) {
    return 'Putar pratinjau $seconds detik';
  }

  @override
  String get backToStillFrame => 'Kembali ke gambar diam';

  @override
  String get exportingWholeMovie => 'Mengekspor seluruh video';

  @override
  String exportingRange(String start, String end) {
    return 'Mengekspor $start hingga $end';
  }

  @override
  String get startHere => 'Mulai di sini';

  @override
  String get endHere => 'Selesai di sini';

  @override
  String get exportWholeMovie => 'Ekspor seluruh video';

  @override
  String get exportQueue => 'Antrean ekspor';

  @override
  String get exportQueueHelp =>
      'Ekspor dijalankan satu per satu dari atas. Seret untuk mengubah urutan.';

  @override
  String get clearFinished => 'Hapus yang selesai';

  @override
  String queueFromInto(String source, String folder) {
    return 'Dari $source ke $folder';
  }

  @override
  String get cancelAndRemove => 'Batalkan dan hapus';

  @override
  String get remove => 'Hapus';

  @override
  String timeLeft(String time) {
    return '$time lagi';
  }

  @override
  String get queueStarting => 'Memulai';

  @override
  String queueWaiting(int place, String duration) {
    return 'Menunggu, nomor $place dalam antrean, video $duration';
  }

  @override
  String get statusPaused => 'Dijeda';

  @override
  String get statusDone => 'Selesai';

  @override
  String get statusFailed => 'Gagal';

  @override
  String exportingFile(String file) {
    return 'Mengekspor $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Mengekspor $file di latar belakang';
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
      'Sementara itu, Anda dapat membuka video lain';

  @override
  String framesPerSecond(String rate) {
    return '$rate frame per detik';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lagi dalam antrean',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path disimpan';
  }

  @override
  String get revealInFinder => 'Tampilkan di Finder';

  @override
  String get revealInExplorer => 'Tampilkan di File Explorer';

  @override
  String get revealInFolder => 'Tampilkan di folder';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer versi $version sudah tersedia.';
  }

  @override
  String get download => 'Unduh';

  @override
  String get fileTypeMovies => 'Video';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'Ekspor $file gagal.';
  }

  @override
  String errorOpen(String file) {
    return 'Tidak dapat membuka $file.';
  }

  @override
  String errorLut(String file) {
    return 'Tidak dapat menggunakan $file sebagai filter.';
  }

  @override
  String get errorMeasure => 'Tidak dapat mengukur bagian yang dipilih.';

  @override
  String get errorPreviewClip => 'Tidak dapat merender klip pratinjau.';

  @override
  String get errorPreview => 'Tidak dapat merender pratinjau.';

  @override
  String get errorOverwriteOriginal =>
      'Pilih nama lain. Video asli tidak pernah ditimpa.';

  @override
  String errorQueueCollision(String file) {
    return 'Ekspor lain dalam antrean sudah menulis ke $file. Pilih nama lain.';
  }

  @override
  String get reasonDv => 'File berisi video DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Tanpa suara pada $rate frame per detik, seperti hasil pindai film.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Berjalan pada $rate frame per detik, seperti film bersuara.';
  }

  @override
  String get reasonHeadSwitching =>
      'Baris paling bawah robek seperti head switching pada pita video.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Gambar kecil pada $rate frame per detik, seperti kamera digital awal.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Gambar kecil yang disimpan sebagai $codec, seperti kamera digital awal.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Noise warnanya setinggi pita video analog.';

  @override
  String get reasonDvd => 'File berisi video MPEG-2, seperti DVD.';

  @override
  String reasonSharp(int height) {
    return 'Gambar tajam $height baris tanpa tanda-tanda pita.';
  }

  @override
  String get reasonStandardDefinition =>
      'Gambar definisi standar, yang paling sering berasal dari VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Gambar definisi standar tanpa tanda-tanda pita, seperti DV.';

  @override
  String get durationUnderMinute => 'kurang dari semenit';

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
      other: '$count menit',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
