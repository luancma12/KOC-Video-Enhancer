// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get openMovie => 'ভিডিও খুলুন';

  @override
  String get undoTooltip => 'পূর্বাবস্থায় ফেরান';

  @override
  String get redoTooltip => 'আবার করুন';

  @override
  String get openAnotherMovie => 'আরেকটি ভিডিও খুলুন';

  @override
  String get openAnotherMovieTooltip =>
      'আপনি আরেকটি ভিডিও খুলে সেট আপ করার সময়ও রপ্তানি চলতে থাকে';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, প্রতি সেকেন্ডে $frameRate ফ্রেম';
  }

  @override
  String get addToExportQueue => 'রপ্তানির সারিতে যোগ করুন';

  @override
  String get exportEnhancedMovie => 'উন্নত ভিডিও রপ্তানি করুন';

  @override
  String get aboutTooltip => 'Open Video Enhancer সম্পর্কে';

  @override
  String get language => 'ভাষা';

  @override
  String get languageSystemDefault => 'সিস্টেম ডিফল্ট';

  @override
  String exportFileName(String name) {
    return '$name উন্নত';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'MIT লাইসেন্সের অধীনে বিনামূল্যে ও ওপেন সোর্স। সঙ্গে থাকা টুলগুলোর নিজস্ব লাইসেন্স রয়েছে, যা \"$viewLicenses\"-এ তালিকাভুক্ত।';
  }

  @override
  String aboutMadeBy(String author) {
    return 'তৈরি করেছেন $author';
  }

  @override
  String get aboutWebsite => 'ওয়েবসাইট';

  @override
  String get aboutSourceCode => 'সোর্স কোড';

  @override
  String get welcomeTitle => 'এখানে একটি ভিডিও ছেড়ে দিন';

  @override
  String get welcomeDescription =>
      'ফিল্ম বা VHS থেকে ট্রান্সফার করা ভিডিও হোক বা ফোনের রেকর্ডিং, যেকোনো ভিডিও মাধ্যমের নিজস্ব চেহারা না হারিয়েই পরিষ্কার করা হয়।';

  @override
  String get toolsTitle => 'ffmpeg প্রয়োজন';

  @override
  String get toolsBundledFailed =>
      'Open Video Enhancer-এর সঙ্গে আসা ffmpeg এই কম্পিউটারে চালু হতে পারেনি। এর বদলে আপনি নিজের একটি কপি ইনস্টল করতে পারেন।';

  @override
  String get toolsInstall =>
      'Open Video Enhancer তার কাজ করে ffmpeg দিয়ে, যা একটি বিনামূল্যের ও ওপেন সোর্স ভিডিও টুল। libvidstab সহ একটি বিল্ড ইনস্টল করুন, যেমন ffmpeg.org থেকে, এবং যে ফোল্ডারে সেটি আছে তা বেছে নিন।';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer তার কাজ করে ffmpeg দিয়ে, যা একটি বিনামূল্যের ও ওপেন সোর্স ভিডিও টুল। Terminal-এ এটি চালিয়ে Homebrew দিয়ে পূর্ণ সংস্করণ ইনস্টল করুন:';

  @override
  String get toolsPlainFormula =>
      'সাধারণ ffmpeg ফর্মুলাও কাজ করে, তবে সহজতর স্থিরীকরণ সহ।';

  @override
  String get toolsCheckAgain => 'আবার দেখুন';

  @override
  String get toolsChooseFolder => 'ffmpeg-এর ফোল্ডার বেছে নিন';

  @override
  String get navEnhance => 'উন্নত করুন';

  @override
  String get navQueue => 'সারি';

  @override
  String get sectionCleanup => 'পরিষ্কার';

  @override
  String get sectionStabilize => 'স্থিরীকরণ';

  @override
  String get sectionCharacter => 'মূল চরিত্র';

  @override
  String get sectionDetail => 'খুঁটিনাটি';

  @override
  String get sectionColor => 'রং';

  @override
  String get sectionFrame => 'প্রান্ত';

  @override
  String get sectionSound => 'শব্দ';

  @override
  String get sectionExportFormat => 'রপ্তানি ফরম্যাট';

  @override
  String get sectionFilter => 'ফিল্টার';

  @override
  String get noiseLabel => 'নয়েজ';

  @override
  String get noiseHelp => 'যে নয়েজ প্রতি ফ্রেমে বদলায় তা সরিয়ে দেয়।';

  @override
  String get noiseMethodLabel => 'নয়েজ পদ্ধতি';

  @override
  String get noiseMethodHelp =>
      'দ্রুত প্রতিটি ফ্রেমকে আগের ফ্রেমের দিকে মসৃণ করে। ভারসাম্যপূর্ণ শুধু স্থির থাকা পিক্সেলের গড় নেয়। সেরা একটি ধীর ধাপ যোগ করে যা প্রতিটি ফ্রেমের ভেতরে একই রকম অংশ খোঁজে। মোশন কম্পেনসেটেড ফ্রেম থেকে ফ্রেমে নড়াচড়া অনুসরণ করে, তাই ঝাপসা না করেই অনেক বেশি গ্রেন সরায়।';

  @override
  String get motionUnavailableNote =>
      'মোশন কম্পেনসেটেড নয়েজ অপসারণের জন্য অ্যাপের সঙ্গে আসা VapourSynth প্রয়োজন, যার জন্য macOS-এ macOS 15 বা নতুন সংস্করণ লাগে। এর বদলে সেরা ব্যবহার করা হচ্ছে।';

  @override
  String get colorNoiseLabel => 'রঙিন নয়েজ';

  @override
  String get colorNoiseHelp =>
      'উজ্জ্বলতার খুঁটিনাটি না ছুঁয়ে রঙিন দাগ ও লেপটে যাওয়া মসৃণ করে।';

  @override
  String get compressionBlocksLabel => 'কম্প্রেশন ব্লক';

  @override
  String get compressionBlocksHelp =>
      'কম বিটরেটের ট্রান্সফারে তৈরি ব্লকের প্রান্ত নরম করে।';

  @override
  String get dustLabel => 'ধুলো ও আঁচড়';

  @override
  String get dustHelp =>
      'শুধু একটি ফ্রেমে দেখা দেওয়া দাগ মেরামত করে। দ্রুত নড়া ছোট খুঁটিনাটিও সরে যেতে পারে।';

  @override
  String get flickerLabel => 'ঝিকিমিকি';

  @override
  String get flickerHelp => 'ফ্রেম থেকে ফ্রেমে ওঠানামা করা উজ্জ্বলতা সমান করে।';

  @override
  String get flickerDetail => 'উজ্জ্বলতা সমান করুন';

  @override
  String get steadinessLabel => 'স্থিরতা';

  @override
  String get steadinessHelp =>
      'কাঁপা ক্যামেরা মসৃণ করে, যা নয়েজ অপসারণেও সাহায্য করে।';

  @override
  String get movingEdgesLabel => 'নড়া প্রান্ত';

  @override
  String get movingEdgesHelp =>
      'জুম ইন সেই প্রান্তগুলো লুকায় যেগুলো থেকে স্থির করা ছবি সরে যায়। পূরণ করুন সেখানে ছবির পুনরাবৃত্তি করে এবং কালো রাখুন সেগুলো দেখায়।';

  @override
  String get deshakeNote =>
      'সহজতর স্থিরীকরণ ব্যবহার করা হচ্ছে। আরও স্থির দুই-ধাপের পদ্ধতির জন্য libvidstab সহ ffmpeg ব্যবহার করুন, যেমন Homebrew থেকে ffmpeg-full।';

  @override
  String get keepTextureLabel => 'টেক্সচার রাখুন';

  @override
  String get keepTextureHelp =>
      'মূল গ্রেন ও নয়েজের কিছু অংশ আবার মিশিয়ে দেয়, যাতে ছবি মোমের মতো না দেখায়।';

  @override
  String get addGrainLabel => 'গ্রেন যোগ করুন';

  @override
  String get addGrainHelp =>
      'চূড়ান্ত ছবির ওপর ফিল্মের মতো সূক্ষ্ম গ্রেন দেয়।';

  @override
  String get cadenceLabel => 'মূল ক্যাডেন্স';

  @override
  String get cadenceHelp =>
      'পুনরাবৃত্ত ফ্রেম বাদ দেয়, যাতে নড়াচড়া সেই ফ্রেম রেটে চলে যাতে ভিডিওটি রেকর্ড করা হয়েছিল।';

  @override
  String get cadenceNone => 'কোনো পুনরাবৃত্ত ফ্রেম পাওয়া যায়নি';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'প্রতি $cycleটি ফ্রেমে একটি পুনরাবৃত্ত',
      one: 'প্রতি $cycleটি ফ্রেমে একটি পুনরাবৃত্ত',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'যে গতিতে তোলা';

  @override
  String get recordedAtHelp =>
      'ফিল্মটি যে ফ্রেম রেটে তোলা হয়েছিল, 8 mm-এ প্রায়ই 16 বা 18। বেশি ফ্রেম রেটে স্ক্যান করা ফিল্ম খুব দ্রুত চলে; এটি ছবি আর শব্দকে রেকর্ডের গতিতে ফিরিয়ে আনে।';

  @override
  String recordedAtRate(int rate) {
    return 'প্রতি সেকেন্ডে $rate ফ্রেম';
  }

  @override
  String get heightLabel => 'উচ্চতা';

  @override
  String get heightHelp =>
      'রপ্তানি করা ভিডিওর উচ্চতা। প্রস্থ ছবির আকৃতি অনুযায়ী ঠিক হয়।';

  @override
  String get learnedUpscalingLabel => 'AI আপস্কেলিং';

  @override
  String get learnedUpscalingHelp =>
      'ছবি বড় করার সময় একটি নিউরাল নেটওয়ার্ক চোখ, চুল ও প্রান্তের মতো সূক্ষ্ম খুঁটিনাটি নতুন করে আঁকে, এবং এই পরিমাণে সাধারণ বড় করার সঙ্গে মেশানো হয়। এটি ধীর, ভিডিওর দৈর্ঘ্যের প্রায় চার গুণ বা তার বেশি সময় নেয়। প্রায় 50-এ সবচেয়ে ভালো।';

  @override
  String get upscalingNoGpuNote =>
      'AI আপস্কেলিং এই কম্পিউটারের গ্রাফিক্স প্রসেসরে চলতে পারেনি, তাই সাধারণভাবে বড় করা হচ্ছে।';

  @override
  String get upscalingMissingNote =>
      'AI আপস্কেলিংয়ের জন্য অ্যাপের সঙ্গে আসা Real-ESRGAN প্রয়োজন, তাই সাধারণভাবে বড় করা হচ্ছে।';

  @override
  String get upscalingNoEnlargementNote =>
      'বেছে নেওয়া উচ্চতা ছবিকে বড় করে না, তাই AI আপস্কেলিং কিছুই করে না। আরও বড় উচ্চতা বেছে নিন।';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'পুরো ভিডিওর জন্য প্রায় $duration লাগবে, $framesটি ফ্রেম, প্রতি সেকেন্ডে প্রায় $rate ফ্রেম।';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'বেছে নেওয়া অংশের জন্য প্রায় $duration লাগবে, $framesটি ফ্রেম, প্রতি সেকেন্ডে প্রায় $rate ফ্রেম।';
  }

  @override
  String get clarityLabel => 'স্পষ্টতা';

  @override
  String get clarityHelp => 'পাশাপাশি অংশের মধ্যে কনট্রাস্ট বাড়ায়।';

  @override
  String get sharpenLabel => 'শার্পেন';

  @override
  String get sharpenHelp => 'স্কেল করার পরে সূক্ষ্ম প্রান্ত তীক্ষ্ণ করে।';

  @override
  String get restoreColorsLabel => 'রং পুনরুদ্ধার';

  @override
  String get restoreColorsHelp =>
      'প্রতিটি শট মেপে তার রঙের আভা সরায় এবং টোনের পরিসর ফিরিয়ে আনে, ফিকে বা রঙিন আভাযুক্ত ফিল্মের জন্য।';

  @override
  String get whiteBalanceLabel => 'হোয়াইট ব্যালান্স';

  @override
  String get whiteBalanceHelp =>
      'দৃশ্য অনুযায়ী রঙের আভাকে নিরপেক্ষের দিকে আনে।';

  @override
  String get levelsLabel => 'লেভেল';

  @override
  String get levelsHelp => 'ফিকে কালো ও সাদাকে আবার প্রসারিত করে।';

  @override
  String get warmthLabel => 'উষ্ণতা';

  @override
  String get brightnessLabel => 'উজ্জ্বলতা';

  @override
  String get contrastLabel => 'কনট্রাস্ট';

  @override
  String get saturationLabel => 'স্যাচুরেশন';

  @override
  String get midtonesLabel => 'মিডটোন';

  @override
  String get midtonesHelp => 'উজ্জ্বলতার পরিসরের মাঝের অংশ বাড়ায় বা কমায়।';

  @override
  String get blackBordersLabel => 'কালো পাড়';

  @override
  String get blackBordersHelp => 'ছবি থাকা অংশ পর্যন্ত ক্রপ করে।';

  @override
  String get blackBordersNone => 'কোনো পাড় পাওয়া যায়নি';

  @override
  String blackBordersFound(int width, int height) {
    return 'ছবি $width x $height';
  }

  @override
  String get rotateLabel => 'ঘোরান';

  @override
  String get rotateHelp =>
      'ভুল দিকে তোলা বা স্ক্যান করা ছবি ঘুরিয়ে দেয়। কালো পাড় আর ছাঁটাই ঘোরানো ছবি অনুযায়ী হয়।';

  @override
  String get rotateNone => 'কিছু না';

  @override
  String get rotateClockwise => 'ঘড়ির কাঁটার দিকে 90°';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => 'ঘড়ির কাঁটার উল্টো দিকে 90°';

  @override
  String get mirrorLabel => 'আয়না';

  @override
  String get mirrorHelp =>
      'ছবিকে বাঁ থেকে ডানে উল্টে দেয়, ভুল দিক থেকে স্ক্যান করা ফিল্মের জন্য।';

  @override
  String get mirrorDetail => 'বাঁ আর ডান উল্টান';

  @override
  String get aspectLabel => 'আকার';

  @override
  String get aspectHelp =>
      'পুরো ফ্রেম যে আকারে দেখানো হয়। মানুষকে বেশি রোগা বা বেশি চওড়া দেখালে বদলান, যেমন 4:3 চিহ্নিত ওয়াইডস্ক্রিন DV ও DVD-তে।';

  @override
  String get asStored => 'যেমন সংরক্ষিত';

  @override
  String get trimTopLabel => 'ওপরে ছাঁটুন';

  @override
  String get trimBottomLabel => 'নিচে ছাঁটুন';

  @override
  String get trimBottomHelp =>
      'টেপের নিচের ঝিকিমিকি রেখা বা পরের ফিল্ম ফ্রেমের প্রান্ত লুকায়।';

  @override
  String get trimLeftLabel => 'বাঁয়ে ছাঁটুন';

  @override
  String get trimRightLabel => 'ডানে ছাঁটুন';

  @override
  String get deinterlaceLabel => 'ডিইন্টারলেস';

  @override
  String get deinterlaceHelp =>
      'ইন্টারলেসড ভিডিওর দুটি ফিল্ডকে পূর্ণ ফ্রেমে পরিণত করে, যা ভিডিওর সাবলীল নড়াচড়া বজায় রাখে।';

  @override
  String get deinterlaceAutomaticOn => 'স্বয়ংক্রিয় (চালু)';

  @override
  String get deinterlaceAutomaticOff => 'স্বয়ংক্রিয় (বন্ধ)';

  @override
  String get formatLabel => 'ফরম্যাট';

  @override
  String get qualityLabel => 'গুণমান';

  @override
  String get qualityHelp => 'উচ্চ গুণমানে বেশি গ্রেন থাকে এবং ফাইল বড় হয়।';

  @override
  String get encodingLabel => 'এনকোডিং';

  @override
  String get filterLabel => 'ফিল্টার';

  @override
  String get filterHelp =>
      'চূড়ান্ত ছবিকে একটি বিশেষ চেহারা দেয়। এটি অন্য সব সেটিংয়ের পরে প্রয়োগ হয় এবং প্রিভিউতে দেখা যায়।';

  @override
  String get filterStrengthLabel => 'তীব্রতা';

  @override
  String get filterStrengthHelp => 'ফিল্টার কতটা তীব্রভাবে প্রয়োগ হবে।';

  @override
  String get lutNoFile => 'কোনো ফাইল বেছে নেওয়া হয়নি।';

  @override
  String get lutChooseFile => 'ফাইল বেছে নিন';

  @override
  String get lutChangeFile => 'ফাইল বদলান';

  @override
  String get soundNone =>
      'এই ভিডিওতে কোনো শব্দ নেই, তাই পরিষ্কার করার কিছু নেই।';

  @override
  String get channelsLabel => 'চ্যানেল';

  @override
  String get channelsHelp =>
      'অন্যটি নীরব হলে, হাম বা কড়কড় করলে একটি চ্যানেল দুই দিকেই ব্যবহার করে, অথবা দুটোকে মিশিয়ে এক করে।';

  @override
  String get channelsAsRecorded => 'যেমন রেকর্ড করা';

  @override
  String get channelsLeft => 'শুধু বাঁ';

  @override
  String get channelsRight => 'শুধু ডান';

  @override
  String get channelsMix => 'দুটো মেশান';

  @override
  String get rumbleLabel => 'গুমগুম শব্দ';

  @override
  String get rumbleHelp => 'বাতাস, হাতে ধরা ও মোটরের গভীর গুমগুম শব্দ সরায়।';

  @override
  String get rumbleDetail => 'গুমগুম সরান';

  @override
  String get humLabel => 'বিদ্যুতের হাম';

  @override
  String get humHelp =>
      'বিদ্যুৎ গ্রিডের হাম ও তার ওভারটোন সরায়। স্বয়ংক্রিয় বিরতির সময় 50 Hz বা 60 Hz হাম শোনে।';

  @override
  String get hissLabel => 'হিস';

  @override
  String get hissHelp =>
      'টেপের একটানা হিস কমায়, যেমন তার সবচেয়ে নীরব অংশে শোনা যায়। বেশি মাত্রায় কণ্ঠ পাতলা শোনাতে পারে।';

  @override
  String get whistleLabel => 'লাইনের শিস';

  @override
  String get whistleHelp =>
      'ভিডিও ক্যামেরা বা টেলিভিশনের ছবির লাইন থেকে শব্দে ঢুকে পড়া উঁচু শিস সরায়।';

  @override
  String get whistleDetail => 'শিস সরান';

  @override
  String whistleDetailFrequency(String frequency) {
    return '$frequency Hz শিস সরান';
  }

  @override
  String get pausesLabel => 'বিরতি';

  @override
  String get pausesHelp => 'কথা ও শব্দের মাঝে থেকে যাওয়া নয়েজ কমায়।';

  @override
  String get pausesDetail => 'বিরতি শান্ত করুন';

  @override
  String get loudnessLabel => 'লাউডনেস';

  @override
  String get loudnessHelp =>
      'মেলান একটি নির্দিষ্ট গেইনে ভিডিওকে সাধারণ ভলিউমে আনে এবং নীরব ও জোরালো অংশের পার্থক্য বজায় রাখে। সমান করুন নীরব অংশ বাড়ায় এবং জোরালো অংশ কমায়ও।';

  @override
  String get soundMeasuring => 'শব্দের নয়েজ ও হাম মাপা হচ্ছে।';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'নয়েজ ফ্লোর $floor dB, কোনো হাম পাওয়া যায়নি।';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'নয়েজ ফ্লোর $floor dB, $frequency Hz হাম পাওয়া গেছে।';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'শব্দ মাপা যায়নি, তাই হিস কমানোর জন্য $floor dB নয়েজ ফ্লোর ধরে নেওয়া হয়েছে।';
  }

  @override
  String get presets => 'প্রিসেট';

  @override
  String get enhancement => 'উন্নতি';

  @override
  String get choosePreset => 'প্রিসেট বেছে নিন';

  @override
  String get presetSuggested => 'প্রস্তাবিত';

  @override
  String presetSuggestedFor(String reason) {
    return 'এই ভিডিওর জন্য প্রস্তাবিত। $reason';
  }

  @override
  String get adjustedByHand => 'হাতে সমন্বয় করা';

  @override
  String get withFilter => 'ফিল্টার সহ';

  @override
  String get backToPreset => 'প্রিসেটে ফিরুন';

  @override
  String get savePreset => 'প্রিসেট সংরক্ষণ';

  @override
  String get deletePreset => 'প্রিসেট মুছুন';

  @override
  String deletePresetQuestion(String name) {
    return 'প্রিসেট \"$name\" মুছবেন?';
  }

  @override
  String get cancel => 'বাতিল';

  @override
  String get delete => 'মুছুন';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String get overwrite => 'ওভাররাইট';

  @override
  String get presetName => 'নাম';

  @override
  String get presetBuiltInError => 'বিল্ট-ইন প্রিসেট ওভাররাইট করা যায় না।';

  @override
  String presetOverwrites(String name) {
    return 'আপনার প্রিসেট \"$name\" ওভাররাইট করবে।';
  }

  @override
  String get mediumFilm => '8 mm ফিল্ম';

  @override
  String get mediumFilm16 => '16 mm ফিল্ম';

  @override
  String get mediumVideo8 => 'Video8 ও Hi8';

  @override
  String get mediumDigitalCamera => 'পুরোনো ডিজিটাল ক্যামেরা';

  @override
  String get mediumRecent => 'ফোন বা নতুন ক্যামেরা';

  @override
  String get strengthGentle => 'মৃদু';

  @override
  String get strengthBalanced => 'মাঝারি';

  @override
  String get strengthStrong => 'জোরালো';

  @override
  String get denoiseFast => 'দ্রুত';

  @override
  String get denoiseBalanced => 'ভারসাম্যপূর্ণ';

  @override
  String get denoiseBest => 'সেরা';

  @override
  String get denoiseMotion => 'মোশন কম্পেনসেটেড';

  @override
  String get deinterlaceAutomatic => 'স্বয়ংক্রিয়';

  @override
  String get deinterlaceAlways => 'সবসময়';

  @override
  String get deinterlaceNever => 'কখনও না';

  @override
  String get edgesZoom => 'জুম ইন';

  @override
  String get edgesFill => 'পূরণ করুন';

  @override
  String get edgesBlack => 'কালো রাখুন';

  @override
  String get humOff => 'বন্ধ';

  @override
  String get humAutomatic => 'স্বয়ংক্রিয়';

  @override
  String get loudnessOff => 'বন্ধ';

  @override
  String get loudnessMatch => 'মেলান';

  @override
  String get loudnessEvenOut => 'সমান করুন';

  @override
  String get heightOriginal => 'মূল';

  @override
  String codecHardware(String codec) {
    return '$codec (হার্ডওয়্যার)';
  }

  @override
  String get speedFast => 'দ্রুত';

  @override
  String get speedBalanced => 'ভারসাম্যপূর্ণ';

  @override
  String get speedSmallest => 'সবচেয়ে ছোট ফাইল';

  @override
  String get lookGroupWarm => 'উষ্ণ';

  @override
  String get lookGroupCool => 'শীতল';

  @override
  String get lookGroupVintage => 'ভিনটেজ';

  @override
  String get lookGroupFilm => 'ফিল্ম';

  @override
  String get lookGroupBlackAndWhite => 'সাদাকালো';

  @override
  String get lookGroupCinematic => 'সিনেম্যাটিক';

  @override
  String get lookGroupVivid => 'উজ্জ্বল রং';

  @override
  String get lookGroupCustom => 'কাস্টম';

  @override
  String get lookNone => 'কোনোটি নয়';

  @override
  String get lookGoldenHour => 'Golden hour';

  @override
  String get lookSepia => 'সেপিয়া';

  @override
  String get lookSunset => 'সূর্যাস্ত';

  @override
  String get lookNordic => 'নর্ডিক';

  @override
  String get lookMoonlight => 'জ্যোৎস্না';

  @override
  String get lookArctic => 'আর্কটিক';

  @override
  String get lookFaded => 'ফিকে';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'সত্তরের দশক';

  @override
  String get lookInstant => 'ইনস্ট্যান্ট ছবি';

  @override
  String get lookSlideFilm => 'স্লাইড ফিল্ম';

  @override
  String get lookNegativeFilm => 'নেগেটিভ ফিল্ম';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'নিরপেক্ষ';

  @override
  String get lookHighContrast => 'হাই কনট্রাস্ট';

  @override
  String get lookSilvery => 'রুপালি';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'ঝাঁঝালো';

  @override
  String get lookCustom => 'আপনার নিজের LUT ফাইল';

  @override
  String get progressAnalyzing => 'ক্যামেরার নড়াচড়া বিশ্লেষণ';

  @override
  String get progressMeasuringColors => 'রং মাপা হচ্ছে';

  @override
  String get progressPreparing => 'ফ্রেম প্রস্তুত হচ্ছে';

  @override
  String get progressEnhancing => 'উন্নত করা হচ্ছে';

  @override
  String get progressPreview => 'প্রিভিউ রেন্ডার হচ্ছে';

  @override
  String get progressUpscaling => 'আপস্কেলিং';

  @override
  String get measuringMovie => 'ভিডিও মাপা হচ্ছে';

  @override
  String get renderingFirstPreview => 'প্রথম প্রিভিউ রেন্ডার হচ্ছে';

  @override
  String get loadingClip => 'ক্লিপ লোড হচ্ছে';

  @override
  String get renderingPreviewClip => 'প্রিভিউ ক্লিপ রেন্ডার হচ্ছে';

  @override
  String get play => 'চালান';

  @override
  String get pause => 'বিরতি';

  @override
  String get resume => 'আবার শুরু';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get original => 'মূল';

  @override
  String get enhanced => 'উন্নত';

  @override
  String playPreview(int seconds) {
    return '$seconds সেকেন্ডের প্রিভিউ চালান';
  }

  @override
  String get backToStillFrame => 'স্থির ফ্রেমে ফিরুন';

  @override
  String get exportingWholeMovie => 'পুরো ভিডিও রপ্তানি হচ্ছে';

  @override
  String exportingRange(String start, String end) {
    return '$start থেকে $end রপ্তানি';
  }

  @override
  String get startHere => 'এখান থেকে শুরু';

  @override
  String get endHere => 'এখানে শেষ';

  @override
  String get exportWholeMovie => 'পুরো ভিডিও রপ্তানি করুন';

  @override
  String get exportQueue => 'রপ্তানির সারি';

  @override
  String get exportQueueHelp =>
      'রপ্তানি ওপর থেকে একটি একটি করে চলে। ক্রম বদলাতে টেনে সরান।';

  @override
  String get clearFinished => 'সম্পূর্ণগুলো সরান';

  @override
  String queueFromInto(String source, String folder) {
    return '$source থেকে $folder-এ';
  }

  @override
  String get cancelAndRemove => 'বাতিল করে সরান';

  @override
  String get remove => 'সরান';

  @override
  String timeLeft(String time) {
    return '$time বাকি';
  }

  @override
  String get queueStarting => 'শুরু হচ্ছে';

  @override
  String queueWaiting(int place, String duration) {
    return 'অপেক্ষমাণ, সারিতে $place নম্বরে, $duration ভিডিও';
  }

  @override
  String get statusPaused => 'বিরতিতে';

  @override
  String get statusDone => 'সম্পূর্ণ';

  @override
  String get statusFailed => 'ব্যর্থ';

  @override
  String exportingFile(String file) {
    return '$file রপ্তানি হচ্ছে';
  }

  @override
  String exportingFileBackground(String file) {
    return '$file ব্যাকগ্রাউন্ডে রপ্তানি হচ্ছে';
  }

  @override
  String pausedFile(String file) {
    return '$file বিরতিতে';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file ব্যাকগ্রাউন্ডে বিরতিতে';
  }

  @override
  String get openAnotherMeanwhile => 'এর মধ্যে আপনি আরেকটি ভিডিও খুলতে পারেন';

  @override
  String framesPerSecond(String rate) {
    return 'প্রতি সেকেন্ডে $rate ফ্রেম';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সারিতে আরও $countটি',
      one: 'সারিতে আরও $countটি',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path সংরক্ষিত হয়েছে';
  }

  @override
  String get revealInFinder => 'Finder-এ দেখান';

  @override
  String get revealInExplorer => 'ফাইল এক্সপ্লোরারে দেখান';

  @override
  String get revealInFolder => 'ফোল্ডারে দেখান';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer-এর সংস্করণ $version উপলব্ধ।';
  }

  @override
  String get download => 'ডাউনলোড';

  @override
  String get fileTypeMovies => 'ভিডিও';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return '$file-এর রপ্তানি ব্যর্থ হয়েছে।';
  }

  @override
  String errorOpen(String file) {
    return '$file খোলা যায়নি।';
  }

  @override
  String errorLut(String file) {
    return '$file ফিল্টার হিসেবে ব্যবহার করা যায়নি।';
  }

  @override
  String get errorMeasure => 'বেছে নেওয়া অংশ মাপা যায়নি।';

  @override
  String get errorPreviewClip => 'প্রিভিউ ক্লিপ রেন্ডার করা যায়নি।';

  @override
  String get errorPreview => 'প্রিভিউ রেন্ডার করা যায়নি।';

  @override
  String get errorOverwriteOriginal =>
      'অন্য একটি নাম বেছে নিন। মূল ভিডিও কখনও ওভাররাইট করা হয় না।';

  @override
  String errorQueueCollision(String file) {
    return 'সারির অন্য একটি রপ্তানি আগে থেকেই $file-এ লিখছে। অন্য একটি নাম বেছে নিন।';
  }

  @override
  String get reasonDv => 'ফাইলে DV ভিডিও আছে।';

  @override
  String reasonSilentFilm(int rate) {
    return 'প্রতি সেকেন্ডে $rate ফ্রেমে নির্বাক, ফিল্ম স্ক্যানের মতো।';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'প্রতি সেকেন্ডে $rate ফ্রেমে চলে, সবাক ফিল্মের মতো।';
  }

  @override
  String get reasonHeadSwitching =>
      'নিচের সারিগুলো ভিডিও টেপের হেড সুইচিংয়ের মতো ছিঁড়ে যায়।';

  @override
  String reasonSlowCamera(int rate) {
    return 'প্রতি সেকেন্ডে $rate ফ্রেমে ছোট ছবি, পুরোনো ডিজিটাল ক্যামেরার মতো।';
  }

  @override
  String reasonCameraCodec(String codec) {
    return '$codec হিসেবে সংরক্ষিত ছোট ছবি, পুরোনো ডিজিটাল ক্যামেরার মতো।';
  }

  @override
  String get reasonTapeColorNoise =>
      'রংগুলোতে অ্যানালগ ভিডিও টেপের মতোই নয়েজ।';

  @override
  String get reasonDvd => 'ফাইলে MPEG-2 ভিডিও আছে, DVD-র মতো।';

  @override
  String reasonSharp(int height) {
    return '$height লাইনের তীক্ষ্ণ ছবি, টেপের কোনো চিহ্ন নেই।';
  }

  @override
  String get reasonStandardDefinition =>
      'স্ট্যান্ডার্ড ডেফিনিশন ছবি, যা সাধারণত VHS থেকে আসে।';

  @override
  String get reasonStandardDefinitionNoTape =>
      'টেপের চিহ্ন ছাড়া স্ট্যান্ডার্ড ডেফিনিশন ছবি, DV-র মতো।';

  @override
  String get durationUnderMinute => 'এক মিনিটের কম';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ঘণ্টা',
      one: '$count ঘণ্টা',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মিনিট',
      one: '$count মিনিট',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
