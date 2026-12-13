// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get openMovie => 'Άνοιγμα βίντεο';

  @override
  String get undoTooltip => 'Αναίρεση';

  @override
  String get redoTooltip => 'Επανάληψη';

  @override
  String get openAnotherMovie => 'Άνοιγμα άλλου βίντεο';

  @override
  String get openAnotherMovieTooltip =>
      'Η εξαγωγή συνεχίζεται ενώ ανοίγετε και ρυθμίζετε άλλο βίντεο';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate καρέ ανά δευτερόλεπτο';
  }

  @override
  String get addToExportQueue => 'Προσθήκη στην ουρά εξαγωγής';

  @override
  String get exportEnhancedMovie => 'Εξαγωγή βελτιωμένου βίντεο';

  @override
  String get aboutTooltip => 'Σχετικά με το Open Video Enhancer';

  @override
  String get language => 'Γλώσσα';

  @override
  String get languageSystemDefault => 'Προεπιλογή συστήματος';

  @override
  String exportFileName(String name) {
    return '$name βελτιωμένο';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Δωρεάν και ανοιχτού κώδικα με την άδεια MIT. Τα ενσωματωμένα εργαλεία διατηρούν τις δικές τους άδειες, που αναφέρονται στο «$viewLicenses».';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Δημιουργός: $author';
  }

  @override
  String get aboutWebsite => 'Ιστότοπος';

  @override
  String get aboutSourceCode => 'Πηγαίος κώδικας';

  @override
  String get welcomeTitle => 'Αφήστε ένα βίντεο εδώ';

  @override
  String get welcomeDescription =>
      'Κάθε βίντεο, από μεταφορά φιλμ ή VHS έως εγγραφή κινητού, καθαρίζεται χωρίς να χάσει την όψη του μέσου στο οποίο γράφτηκε.';

  @override
  String get toolsTitle => 'Απαιτείται το ffmpeg';

  @override
  String get toolsBundledFailed =>
      'Το ffmpeg που συνοδεύει το Open Video Enhancer δεν μπόρεσε να ξεκινήσει σε αυτόν τον υπολογιστή. Μπορείτε να εγκαταστήσετε το δικό σας αντίγραφο.';

  @override
  String get toolsInstall =>
      'Το Open Video Enhancer κάνει τη δουλειά του με το ffmpeg, ένα δωρεάν εργαλείο βίντεο ανοιχτού κώδικα. Εγκαταστήστε μια έκδοση που περιλαμβάνει το libvidstab, για παράδειγμα από το ffmpeg.org, και επιλέξτε τον φάκελο όπου βρίσκεται.';

  @override
  String get toolsInstallMacos =>
      'Το Open Video Enhancer κάνει τη δουλειά του με το ffmpeg, ένα δωρεάν εργαλείο βίντεο ανοιχτού κώδικα. Εγκαταστήστε την πλήρη έκδοση με το Homebrew, εκτελώντας αυτό στο Τερματικό:';

  @override
  String get toolsPlainFormula =>
      'Λειτουργεί και η απλή formula ffmpeg, με απλούστερη σταθεροποίηση.';

  @override
  String get toolsCheckAgain => 'Νέος έλεγχος';

  @override
  String get toolsChooseFolder => 'Επιλογή φακέλου του ffmpeg';

  @override
  String get navEnhance => 'Βελτίωση';

  @override
  String get navQueue => 'Ουρά';

  @override
  String get sectionCleanup => 'Καθαρισμός';

  @override
  String get sectionStabilize => 'Σταθεροποίηση';

  @override
  String get sectionCharacter => 'Χαρακτήρας';

  @override
  String get sectionDetail => 'Λεπτομέρεια';

  @override
  String get sectionColor => 'Χρώμα';

  @override
  String get sectionFrame => 'Κάδρο';

  @override
  String get sectionSound => 'Ήχος';

  @override
  String get sectionExportFormat => 'Μορφή εξαγωγής';

  @override
  String get sectionFilter => 'Φίλτρο';

  @override
  String get noiseLabel => 'Θόρυβος';

  @override
  String get noiseHelp => 'Αφαιρεί τον θόρυβο που αλλάζει από καρέ σε καρέ.';

  @override
  String get noiseMethodLabel => 'Μέθοδος';

  @override
  String get noiseMethodHelp =>
      'Η Γρήγορη εξομαλύνει κάθε καρέ προς το προηγούμενο. Η Ισορροπημένη βγάζει μέσο όρο μόνο στα pixel που μένουν ακίνητα. Η Βέλτιστη προσθέτει ένα πιο αργό πέρασμα που βρίσκει παρόμοια σημεία μέσα σε κάθε καρέ. Η Αντιστάθμιση κίνησης ακολουθεί την κίνηση από καρέ σε καρέ, οπότε αφαιρεί πολύ περισσότερο κόκκο χωρίς μουτζούρωμα.';

  @override
  String get motionUnavailableNote =>
      'Η αφαίρεση θορύβου με αντιστάθμιση κίνησης χρειάζεται το VapourSynth που συνοδεύει την εφαρμογή, το οποίο σε macOS απαιτεί macOS 15 ή νεότερο. Στη θέση της χρησιμοποιείται η Βέλτιστη.';

  @override
  String get colorNoiseLabel => 'Χρωμ. θόρυβος';

  @override
  String get colorNoiseHelp =>
      'Εξομαλύνει χρωματιστές κηλίδες και μουτζούρες χωρίς να αγγίζει τη λεπτομέρεια της φωτεινότητας.';

  @override
  String get compressionBlocksLabel => 'Μπλοκ συμπίεσης';

  @override
  String get compressionBlocksHelp =>
      'Μαλακώνει τις άκρες των μπλοκ που αφήνει μια μεταφορά με χαμηλό ρυθμό bit.';

  @override
  String get dustLabel => 'Σκόνη, γρατζουνιές';

  @override
  String get dustHelp =>
      'Επιδιορθώνει κηλίδες που εμφανίζονται σε ένα μόνο καρέ. Μπορεί να αφαιρέσει και μικρές λεπτομέρειες που κινούνται γρήγορα.';

  @override
  String get flickerLabel => 'Τρεμόπαιγμα';

  @override
  String get flickerHelp =>
      'Εξισώνει τη φωτεινότητα που πάλλεται από καρέ σε καρέ.';

  @override
  String get flickerDetail => 'Εξίσωση φωτεινότητας';

  @override
  String get steadinessLabel => 'Σταθερότητα';

  @override
  String get steadinessHelp =>
      'Εξομαλύνει το κούνημα της κάμερας, κάτι που βοηθά και την αφαίρεση θορύβου.';

  @override
  String get movingEdgesLabel => 'Κινούμενες άκρες';

  @override
  String get movingEdgesHelp =>
      'Η Μεγέθυνση κρύβει τις άκρες από τις οποίες απομακρύνεται η σταθεροποιημένη εικόνα. Η Συμπλήρωση επαναλαμβάνει εκεί την εικόνα και η επιλογή Μαύρες άκρες τις αφήνει ορατές.';

  @override
  String get deshakeNote =>
      'Χρησιμοποιείται απλούστερη σταθεροποίηση. Για τη σταθερότερη μέθοδο δύο περασμάτων, χρησιμοποιήστε ένα ffmpeg με libvidstab, όπως το ffmpeg-full από το Homebrew.';

  @override
  String get keepTextureLabel => 'Διατήρηση υφής';

  @override
  String get keepTextureHelp =>
      'Αναμειγνύει ξανά μέρος του αρχικού κόκκου και θορύβου, ώστε η εικόνα να μη μοιάζει κέρινη.';

  @override
  String get addGrainLabel => 'Προσθήκη κόκκου';

  @override
  String get addGrainHelp =>
      'Απλώνει λεπτό κόκκο σαν του φιλμ πάνω στην τελική εικόνα.';

  @override
  String get cadenceLabel => 'Αρχικός ρυθμός';

  @override
  String get cadenceHelp =>
      'Αφαιρεί τα επαναλαμβανόμενα καρέ, ώστε η κίνηση να έχει τον ρυθμό καρέ με τον οποίο γυρίστηκε το βίντεο.';

  @override
  String get cadenceNone => 'Δεν βρέθηκαν επαναλαμβανόμενα καρέ';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Ένα στα $cycle καρέ είναι επανάληψη',
      one: 'Ένα στα $cycle καρέ είναι επανάληψη',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Τραβήχτηκε με';

  @override
  String get recordedAtHelp =>
      'Ο ρυθμός καρέ με τον οποίο τραβήχτηκε το φιλμ, συχνά 16 ή 18 στα 8 mm. Ένα φιλμ σαρωμένο με υψηλότερο ρυθμό παίζει πολύ γρήγορα· αυτό επαναφέρει την εικόνα και τον ήχο στην ταχύτητα με την οποία εγγράφηκαν.';

  @override
  String recordedAtRate(int rate) {
    return '$rate καρέ ανά δευτερόλεπτο';
  }

  @override
  String get heightLabel => 'Ύψος';

  @override
  String get heightHelp =>
      'Το ύψος του εξαγόμενου βίντεο. Το πλάτος προκύπτει από τις αναλογίες της εικόνας.';

  @override
  String get learnedUpscalingLabel => 'Μεγέθυνση με AI';

  @override
  String get learnedUpscalingHelp =>
      'Ένα νευρωνικό δίκτυο ξανασχεδιάζει λεπτές λεπτομέρειες, όπως μάτια, μαλλιά και άκρες, καθώς η εικόνα μεγεθύνεται, και το αποτέλεσμα αναμειγνύεται με τη συνηθισμένη μεγέθυνση κατά αυτό το ποσοστό. Είναι αργή: διαρκεί περίπου τέσσερις φορές όσο το βίντεο ή και περισσότερο. Ιδανικά γύρω στο 50.';

  @override
  String get upscalingNoGpuNote =>
      'Η μεγέθυνση με AI δεν μπόρεσε να εκτελεστεί στον επεξεργαστή γραφικών αυτού του υπολογιστή, οπότε χρησιμοποιείται η συνηθισμένη μεγέθυνση.';

  @override
  String get upscalingMissingNote =>
      'Η μεγέθυνση με AI χρειάζεται το Real-ESRGAN που συνοδεύει την εφαρμογή, οπότε χρησιμοποιείται η συνηθισμένη μεγέθυνση.';

  @override
  String get upscalingNoEnlargementNote =>
      'Το επιλεγμένο ύψος δεν μεγεθύνει την εικόνα, οπότε η μεγέθυνση με AI δεν κάνει τίποτα. Επιλέξτε μεγαλύτερο ύψος.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Διαρκεί περίπου $duration για όλο το βίντεο: $frames καρέ με περίπου $rate καρέ ανά δευτερόλεπτο.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Διαρκεί περίπου $duration για το επιλεγμένο τμήμα: $frames καρέ με περίπου $rate καρέ ανά δευτερόλεπτο.';
  }

  @override
  String get clarityLabel => 'Διαύγεια';

  @override
  String get clarityHelp =>
      'Αυξάνει την αντίθεση ανάμεσα σε γειτονικές περιοχές.';

  @override
  String get sharpenLabel => 'Όξυνση';

  @override
  String get sharpenHelp => 'Οξύνει τις λεπτές άκρες μετά την κλιμάκωση.';

  @override
  String get restoreColorsLabel => 'Επαναφορά χρωμάτων';

  @override
  String get restoreColorsHelp =>
      'Μετρά κάθε πλάνο, αφαιρεί τη χρωματική του απόκλιση και επαναφέρει το εύρος των τόνων του, για ξεθωριασμένο ή χρωματισμένο φιλμ.';

  @override
  String get whiteBalanceLabel => 'Ισορροπία λευκού';

  @override
  String get whiteBalanceHelp =>
      'Φέρνει τη χρωματική απόκλιση προς το ουδέτερο, σκηνή προς σκηνή.';

  @override
  String get levelsLabel => 'Επίπεδα';

  @override
  String get levelsHelp => 'Απλώνει ξανά τα ξεθωριασμένα μαύρα και λευκά.';

  @override
  String get warmthLabel => 'Θερμότητα';

  @override
  String get brightnessLabel => 'Φωτεινότητα';

  @override
  String get contrastLabel => 'Αντίθεση';

  @override
  String get saturationLabel => 'Κορεσμός';

  @override
  String get midtonesLabel => 'Μεσαίοι τόνοι';

  @override
  String get midtonesHelp =>
      'Ανεβάζει ή κατεβάζει το μέσο του εύρους φωτεινότητας.';

  @override
  String get blackBordersLabel => 'Μαύρα περιθώρια';

  @override
  String get blackBordersHelp =>
      'Περικόπτει στην περιοχή που περιέχει την εικόνα.';

  @override
  String get blackBordersNone => 'Δεν βρέθηκαν περιθώρια';

  @override
  String blackBordersFound(int width, int height) {
    return 'Η εικόνα είναι $width x $height';
  }

  @override
  String get rotateLabel => 'Περιστροφή';

  @override
  String get rotateHelp =>
      'Περιστρέφει μια εικόνα που τραβήχτηκε ή σαρώθηκε ανάποδα. Τα μαύρα περιθώρια και οι περικοπές ακολουθούν την περιστραμμένη εικόνα.';

  @override
  String get rotateNone => 'Καμία';

  @override
  String get rotateClockwise => '90° δεξιόστροφα';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° αριστερόστροφα';

  @override
  String get mirrorLabel => 'Κατοπτρισμός';

  @override
  String get mirrorHelp =>
      'Αναποδογυρίζει την εικόνα από αριστερά προς τα δεξιά, για φιλμ που σαρώθηκε από τη λάθος πλευρά.';

  @override
  String get mirrorDetail => 'Αντιστροφή αριστερά-δεξιά';

  @override
  String get aspectLabel => 'Σχήμα';

  @override
  String get aspectHelp =>
      'Το σχήμα με το οποίο εμφανίζεται ολόκληρο το καρέ. Αλλάξτε το όταν οι άνθρωποι φαίνονται πολύ λεπτοί ή πολύ φαρδιοί, όπως σε ευρείας οθόνης DV και DVD με σήμανση 4:3.';

  @override
  String get asStored => 'Όπως είναι αποθηκευμένο';

  @override
  String get trimTopLabel => 'Περικοπή πάνω';

  @override
  String get trimBottomLabel => 'Περικοπή κάτω';

  @override
  String get trimBottomHelp =>
      'Κρύβει τη γραμμή που τρεμοπαίζει στο κάτω μέρος μιας κασέτας ή την άκρη του επόμενου καρέ του φιλμ.';

  @override
  String get trimLeftLabel => 'Περικοπή αριστερά';

  @override
  String get trimRightLabel => 'Περικοπή δεξιά';

  @override
  String get deinterlaceLabel => 'Deinterlace';

  @override
  String get deinterlaceHelp =>
      'Μετατρέπει τα δύο πεδία του πεπλεγμένου (interlaced) βίντεο σε ολόκληρα καρέ, διατηρώντας τη ρευστή κίνηση του βίντεο.';

  @override
  String get deinterlaceAutomaticOn => 'Αυτόματα (ενεργό)';

  @override
  String get deinterlaceAutomaticOff => 'Αυτόματα (ανενεργό)';

  @override
  String get formatLabel => 'Μορφή';

  @override
  String get qualityLabel => 'Ποιότητα';

  @override
  String get qualityHelp =>
      'Η υψηλότερη ποιότητα διατηρεί περισσότερο κόκκο και δημιουργεί μεγαλύτερα αρχεία.';

  @override
  String get encodingLabel => 'Κωδικοποίηση';

  @override
  String get filterLabel => 'Φίλτρο';

  @override
  String get filterHelp =>
      'Δίνει στην τελική εικόνα μια αισθητική. Εφαρμόζεται μετά από κάθε άλλη ρύθμιση και φαίνεται στην προεπισκόπηση.';

  @override
  String get filterStrengthLabel => 'Ένταση';

  @override
  String get filterStrengthHelp => 'Πόσο έντονα εφαρμόζεται το φίλτρο.';

  @override
  String get lutNoFile => 'Δεν επιλέχθηκε αρχείο.';

  @override
  String get lutChooseFile => 'Επιλογή αρχείου';

  @override
  String get lutChangeFile => 'Αλλαγή αρχείου';

  @override
  String get soundNone =>
      'Αυτό το βίντεο δεν έχει ήχο, οπότε δεν υπάρχει κάτι για καθάρισμα.';

  @override
  String get channelsLabel => 'Κανάλια';

  @override
  String get channelsHelp =>
      'Χρησιμοποιεί ένα κανάλι και στις δύο πλευρές όταν το άλλο είναι σιωπηλό, βουίζει ή τρίζει, ή αναμειγνύει και τα δύο σε ένα.';

  @override
  String get channelsAsRecorded => 'Όπως εγγράφηκε';

  @override
  String get channelsLeft => 'Μόνο αριστερό';

  @override
  String get channelsRight => 'Μόνο δεξί';

  @override
  String get channelsMix => 'Ανάμειξη και των δύο';

  @override
  String get rumbleLabel => 'Βουητό';

  @override
  String get rumbleHelp =>
      'Αφαιρεί το βαθύ βουητό από αέρα, χειρισμό και μοτέρ.';

  @override
  String get rumbleDetail => 'Αφαίρεση βουητού';

  @override
  String get humLabel => 'Βόμβος δικτύου';

  @override
  String get humHelp =>
      'Αφαιρεί τον βόμβο του ηλεκτρικού δικτύου και τις αρμονικές του. Η επιλογή Αυτόματα αναζητά βόμβο 50 Hz ή 60 Hz στις παύσεις.';

  @override
  String get hissLabel => 'Συριγμός';

  @override
  String get hissHelp =>
      'Μειώνει τον σταθερό συριγμό της κασέτας, όπως ακούγεται στο πιο ήσυχο σημείο της. Υψηλές τιμές μπορεί να κάνουν τις φωνές να ακούγονται λεπτές.';

  @override
  String get whistleLabel => 'Σφύριγμα γραμμών';

  @override
  String get whistleHelp =>
      'Αφαιρεί το οξύ σφύριγμα που διαρρέει στον ήχο από τις γραμμές εικόνας μιας βιντεοκάμερας ή τηλεόρασης.';

  @override
  String get whistleDetail => 'Αφαίρεση σφυρίγματος';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Αφαίρεση σφυρίγματος $frequency Hz';
  }

  @override
  String get pausesLabel => 'Παύσεις';

  @override
  String get pausesHelp =>
      'Χαμηλώνει τον θόρυβο που μένει ανάμεσα σε λέξεις και ήχους.';

  @override
  String get pausesDetail => 'Ησυχία στις παύσεις';

  @override
  String get loudnessLabel => 'Ένταση ήχου';

  @override
  String get loudnessHelp =>
      'Η Στάθμιση φέρνει το βίντεο σε μια κοινή ένταση με ένα σταθερό κέρδος και διατηρεί τη διαφορά ανάμεσα στα ήσυχα και τα δυνατά μέρη. Η Εξομάλυνση επιπλέον ανεβάζει τα ήσυχα μέρη και χαμηλώνει τα δυνατά.';

  @override
  String get soundMeasuring => 'Μέτρηση του θορύβου και του βόμβου του ήχου.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Επίπεδο θορύβου $floor dB, δεν βρέθηκε βόμβος.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Επίπεδο θορύβου $floor dB, βρέθηκε βόμβος $frequency Hz.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Δεν ήταν δυνατή η μέτρηση του ήχου, οπότε η μείωση συριγμού υποθέτει επίπεδο θορύβου $floor dB.';
  }

  @override
  String get presets => 'Προεπιλογές';

  @override
  String get enhancement => 'Βελτίωση';

  @override
  String get choosePreset => 'Επιλέξτε προεπιλογή';

  @override
  String get presetSuggested => 'Προτεινόμενη';

  @override
  String presetSuggestedFor(String reason) {
    return 'Προτείνεται για αυτό το βίντεο. $reason';
  }

  @override
  String get adjustedByHand => 'Χειροκίνητη ρύθμιση';

  @override
  String get withFilter => 'Με φίλτρο';

  @override
  String get backToPreset => 'Πίσω στην προεπιλογή';

  @override
  String get savePreset => 'Αποθήκευση προεπιλογής';

  @override
  String get deletePreset => 'Διαγραφή προεπιλογής';

  @override
  String deletePresetQuestion(String name) {
    return 'Διαγραφή της προεπιλογής «$name»;';
  }

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get overwrite => 'Αντικατάσταση';

  @override
  String get presetName => 'Όνομα';

  @override
  String get presetBuiltInError =>
      'Οι ενσωματωμένες προεπιλογές δεν μπορούν να αντικατασταθούν.';

  @override
  String presetOverwrites(String name) {
    return 'Αντικαθιστά την προεπιλογή σας «$name».';
  }

  @override
  String get mediumFilm => 'Φιλμ 8 mm';

  @override
  String get mediumFilm16 => 'Φιλμ 16 mm';

  @override
  String get mediumVideo8 => 'Video8 και Hi8';

  @override
  String get mediumDigitalCamera => 'Πρώιμη ψηφιακή κάμερα';

  @override
  String get mediumRecent => 'Κινητό ή σύγχρονη κάμερα';

  @override
  String get strengthGentle => 'Ήπια';

  @override
  String get strengthBalanced => 'Ισορροπημένη';

  @override
  String get strengthStrong => 'Έντονη';

  @override
  String get denoiseFast => 'Γρήγορη';

  @override
  String get denoiseBalanced => 'Ισορροπημένη';

  @override
  String get denoiseBest => 'Βέλτιστη';

  @override
  String get denoiseMotion => 'Αντιστάθμιση κίνησης';

  @override
  String get deinterlaceAutomatic => 'Αυτόματα';

  @override
  String get deinterlaceAlways => 'Πάντα';

  @override
  String get deinterlaceNever => 'Ποτέ';

  @override
  String get edgesZoom => 'Μεγέθυνση';

  @override
  String get edgesFill => 'Συμπλήρωση';

  @override
  String get edgesBlack => 'Μαύρες άκρες';

  @override
  String get humOff => 'Ανενεργό';

  @override
  String get humAutomatic => 'Αυτόματα';

  @override
  String get loudnessOff => 'Ανενεργή';

  @override
  String get loudnessMatch => 'Στάθμιση';

  @override
  String get loudnessEvenOut => 'Εξομάλυνση';

  @override
  String get heightOriginal => 'Αρχικό';

  @override
  String codecHardware(String codec) {
    return '$codec (υλικό)';
  }

  @override
  String get speedFast => 'Γρήγορη';

  @override
  String get speedBalanced => 'Ισορροπημένη';

  @override
  String get speedSmallest => 'Μικρότερο αρχείο';

  @override
  String get lookGroupWarm => 'Θερμά';

  @override
  String get lookGroupCool => 'Ψυχρά';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Φιλμ';

  @override
  String get lookGroupBlackAndWhite => 'Ασπρόμαυρα';

  @override
  String get lookGroupCinematic => 'Κινηματογραφικά';

  @override
  String get lookGroupVivid => 'Ζωντανά';

  @override
  String get lookGroupCustom => 'Προσαρμοσμένο';

  @override
  String get lookNone => 'Κανένα';

  @override
  String get lookGoldenHour => 'Χρυσή ώρα';

  @override
  String get lookSepia => 'Σέπια';

  @override
  String get lookSunset => 'Ηλιοβασίλεμα';

  @override
  String get lookNordic => 'Σκανδιναβικό';

  @override
  String get lookMoonlight => 'Σεληνόφως';

  @override
  String get lookArctic => 'Αρκτικό';

  @override
  String get lookFaded => 'Ξεθωριασμένο';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Δεκαετία του \'70';

  @override
  String get lookInstant => 'Στιγμιαία φωτογραφία';

  @override
  String get lookSlideFilm => 'Φιλμ διαφανειών';

  @override
  String get lookNegativeFilm => 'Αρνητικό φιλμ';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'Ουδέτερο';

  @override
  String get lookHighContrast => 'Υψηλή αντίθεση';

  @override
  String get lookSilvery => 'Ασημένιο';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Έντονο';

  @override
  String get lookCustom => 'Δικό σας αρχείο LUT';

  @override
  String get progressAnalyzing => 'Ανάλυση της κίνησης της κάμερας';

  @override
  String get progressMeasuringColors => 'Μέτρηση των χρωμάτων';

  @override
  String get progressPreparing => 'Προετοιμασία των καρέ';

  @override
  String get progressEnhancing => 'Βελτίωση';

  @override
  String get progressPreview => 'Απόδοση της προεπισκόπησης';

  @override
  String get progressUpscaling => 'Μεγέθυνση';

  @override
  String get measuringMovie => 'Μέτρηση του βίντεο';

  @override
  String get renderingFirstPreview => 'Απόδοση της πρώτης προεπισκόπησης';

  @override
  String get loadingClip => 'Φόρτωση του κλιπ';

  @override
  String get renderingPreviewClip => 'Απόδοση του κλιπ προεπισκόπησης';

  @override
  String get play => 'Αναπαραγωγή';

  @override
  String get pause => 'Παύση';

  @override
  String get resume => 'Συνέχεια';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get original => 'Αρχικό';

  @override
  String get enhanced => 'Βελτιωμένο';

  @override
  String playPreview(int seconds) {
    return 'Αναπαραγωγή προεπισκόπησης $seconds δευτερολέπτων';
  }

  @override
  String get backToStillFrame => 'Πίσω στο σταθερό καρέ';

  @override
  String get exportingWholeMovie => 'Εξαγωγή ολόκληρου του βίντεο';

  @override
  String exportingRange(String start, String end) {
    return 'Εξαγωγή από $start έως $end';
  }

  @override
  String get startHere => 'Αρχή εδώ';

  @override
  String get endHere => 'Τέλος εδώ';

  @override
  String get exportWholeMovie => 'Εξαγωγή ολόκληρου του βίντεο';

  @override
  String get exportQueue => 'Ουρά εξαγωγής';

  @override
  String get exportQueueHelp =>
      'Οι εξαγωγές εκτελούνται μία τη φορά, από πάνω προς τα κάτω. Σύρετέ τις για να αλλάξετε τη σειρά.';

  @override
  String get clearFinished => 'Απαλοιφή ολοκληρωμένων';

  @override
  String queueFromInto(String source, String folder) {
    return 'Από $source στον φάκελο $folder';
  }

  @override
  String get cancelAndRemove => 'Ακύρωση και αφαίρεση';

  @override
  String get remove => 'Αφαίρεση';

  @override
  String timeLeft(String time) {
    return 'Απομένουν $time';
  }

  @override
  String get queueStarting => 'Έναρξη';

  @override
  String queueWaiting(int place, String duration) {
    return 'Σε αναμονή, θέση $place στην ουρά, $duration βίντεο';
  }

  @override
  String get statusPaused => 'Σε παύση';

  @override
  String get statusDone => 'Ολοκληρώθηκε';

  @override
  String get statusFailed => 'Απέτυχε';

  @override
  String exportingFile(String file) {
    return 'Εξαγωγή του $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Εξαγωγή του $file στο παρασκήνιο';
  }

  @override
  String pausedFile(String file) {
    return 'Σε παύση: $file';
  }

  @override
  String pausedFileBackground(String file) {
    return 'Σε παύση στο παρασκήνιο: $file';
  }

  @override
  String get openAnotherMeanwhile =>
      'Στο μεταξύ μπορείτε να ανοίξετε άλλο βίντεο';

  @override
  String framesPerSecond(String rate) {
    return '$rate καρέ ανά δευτερόλεπτο';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ακόμη στην ουρά',
      one: '1 ακόμη στην ουρά',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Αποθηκεύτηκε: $path';
  }

  @override
  String get revealInFinder => 'Εμφάνιση στο Finder';

  @override
  String get revealInExplorer => 'Εμφάνιση στην Εξερεύνηση αρχείων';

  @override
  String get revealInFolder => 'Εμφάνιση στον φάκελο';

  @override
  String updateAvailable(String version) {
    return 'Η έκδοση $version του Open Video Enhancer είναι διαθέσιμη.';
  }

  @override
  String get download => 'Λήψη';

  @override
  String get fileTypeMovies => 'Βίντεο';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'Η εξαγωγή του $file απέτυχε.';
  }

  @override
  String errorOpen(String file) {
    return 'Δεν ήταν δυνατό το άνοιγμα του $file.';
  }

  @override
  String errorLut(String file) {
    return 'Δεν ήταν δυνατή η χρήση του $file ως φίλτρου.';
  }

  @override
  String get errorMeasure =>
      'Δεν ήταν δυνατή η μέτρηση του επιλεγμένου τμήματος.';

  @override
  String get errorPreviewClip =>
      'Δεν ήταν δυνατή η απόδοση του κλιπ προεπισκόπησης.';

  @override
  String get errorPreview => 'Δεν ήταν δυνατή η απόδοση της προεπισκόπησης.';

  @override
  String get errorOverwriteOriginal =>
      'Επιλέξτε άλλο όνομα. Το αρχικό βίντεο δεν αντικαθίσταται ποτέ.';

  @override
  String errorQueueCollision(String file) {
    return 'Μια άλλη εξαγωγή στην ουρά γράφει ήδη στο $file. Επιλέξτε άλλο όνομα.';
  }

  @override
  String get reasonDv => 'Το αρχείο περιέχει βίντεο DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Χωρίς ήχο, στα $rate καρέ ανά δευτερόλεπτο, όπως μια σάρωση φιλμ.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Παίζει στα $rate καρέ ανά δευτερόλεπτο, όπως το ηχητικό φιλμ.';
  }

  @override
  String get reasonHeadSwitching =>
      'Οι κάτω γραμμές σκίζονται, όπως στην εναλλαγή κεφαλών μιας βιντεοκασέτας.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Μικρή εικόνα στα $rate καρέ ανά δευτερόλεπτο, όπως από πρώιμη ψηφιακή κάμερα.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Μικρή εικόνα αποθηκευμένη ως $codec, όπως από πρώιμη ψηφιακή κάμερα.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Τα χρώματα έχουν τόσο θόρυβο όσο σε μια αναλογική βιντεοκασέτα.';

  @override
  String get reasonDvd => 'Το αρχείο περιέχει βίντεο MPEG-2, όπως ένα DVD.';

  @override
  String reasonSharp(int height) {
    return 'Ευκρινής εικόνα $height γραμμών χωρίς σημάδια κασέτας.';
  }

  @override
  String get reasonStandardDefinition =>
      'Εικόνα τυπικής ανάλυσης, που συνήθως προέρχεται από VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Εικόνα τυπικής ανάλυσης χωρίς σημάδια κασέτας, όπως το DV.';

  @override
  String get durationUnderMinute => 'λιγότερο από ένα λεπτό';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ώρες',
      one: '1 ώρα',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count λεπτά',
      one: '1 λεπτό',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
