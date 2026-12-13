// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get openMovie => 'Otevřít video';

  @override
  String get undoTooltip => 'Zpět';

  @override
  String get redoTooltip => 'Znovu';

  @override
  String get openAnotherMovie => 'Otevřít další video';

  @override
  String get openAnotherMovieTooltip =>
      'Export poběží dál, zatímco otevřete a nastavíte další video';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate snímků za sekundu';
  }

  @override
  String get addToExportQueue => 'Přidat do fronty exportu';

  @override
  String get exportEnhancedMovie => 'Exportovat vylepšené video';

  @override
  String get aboutTooltip => 'O aplikaci Open Video Enhancer';

  @override
  String get language => 'Jazyk';

  @override
  String get languageSystemDefault => 'Podle systému';

  @override
  String exportFileName(String name) {
    return '$name vylepšené';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Svobodný software s otevřeným zdrojovým kódem pod licencí MIT. Přibalené nástroje mají vlastní licence, uvedené v části „$viewLicenses“.';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Vytvořil $author';
  }

  @override
  String get aboutWebsite => 'Webové stránky';

  @override
  String get aboutSourceCode => 'Zdrojový kód';

  @override
  String get welcomeTitle => 'Přetáhněte sem video';

  @override
  String get welcomeDescription =>
      'Každé video, od převodu filmu nebo VHS po nahrávku z telefonu, se vyčistí, aniž by ztratilo vzhled původního média.';

  @override
  String get toolsTitle => 'Je potřeba ffmpeg';

  @override
  String get toolsBundledFailed =>
      'ffmpeg dodávaný s aplikací Open Video Enhancer se na tomto počítači nepodařilo spustit. Místo něj můžete nainstalovat vlastní kopii.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer pracuje pomocí ffmpeg, svobodného video nástroje s otevřeným zdrojovým kódem. Nainstalujte verzi, která obsahuje libvidstab, například z ffmpeg.org, a vyberte složku, ve které je.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer pracuje pomocí ffmpeg, svobodného video nástroje s otevřeným zdrojovým kódem. Nainstalujte plnou verzi pomocí Homebrew tak, že v aplikaci Terminál spustíte:';

  @override
  String get toolsPlainFormula =>
      'Funguje i základní balíček ffmpeg, s jednodušší stabilizací.';

  @override
  String get toolsCheckAgain => 'Zkontrolovat znovu';

  @override
  String get toolsChooseFolder => 'Vybrat složku s ffmpeg';

  @override
  String get navEnhance => 'Vylepšit';

  @override
  String get navQueue => 'Fronta';

  @override
  String get sectionCleanup => 'Čištění';

  @override
  String get sectionStabilize => 'Stabilizace';

  @override
  String get sectionCharacter => 'Charakter';

  @override
  String get sectionDetail => 'Detaily';

  @override
  String get sectionColor => 'Barvy';

  @override
  String get sectionFrame => 'Snímek';

  @override
  String get sectionSound => 'Zvuk';

  @override
  String get sectionExportFormat => 'Formát exportu';

  @override
  String get sectionFilter => 'Filtr';

  @override
  String get noiseLabel => 'Šum';

  @override
  String get noiseHelp => 'Odstraňuje šum, který se mění snímek od snímku.';

  @override
  String get noiseMethodLabel => 'Metoda odšumění';

  @override
  String get noiseMethodHelp =>
      'Rychlá vyhlazuje každý snímek směrem k předchozímu. Vyvážená průměruje jen pixely, které zůstávají na místě. Nejlepší přidává pomalejší průchod, který hledá podobná místa uvnitř každého snímku. S kompenzací pohybu sleduje pohyb ze snímku na snímek, takže odstraní mnohem více zrna bez rozmazání.';

  @override
  String get motionUnavailableNote =>
      'Odšumění s kompenzací pohybu potřebuje VapourSynth dodávaný s aplikací, který na macOS vyžaduje macOS 15 nebo novější. Místo něj se použije metoda Nejlepší.';

  @override
  String get colorNoiseLabel => 'Barevný šum';

  @override
  String get colorNoiseHelp =>
      'Vyhlazuje barevné tečky a rozmazání, aniž by se dotkl detailů jasu.';

  @override
  String get compressionBlocksLabel => 'Kompresní bloky';

  @override
  String get compressionBlocksHelp =>
      'Změkčuje hrany bloků, které zanechal převod s nízkým datovým tokem.';

  @override
  String get dustLabel => 'Prach a škrábance';

  @override
  String get dustHelp =>
      'Opravuje skvrnky, které se objeví jen na jediném snímku. Může odstranit i drobné detaily, které se rychle pohybují.';

  @override
  String get flickerLabel => 'Blikání';

  @override
  String get flickerHelp => 'Vyrovnává jas, který kolísá snímek od snímku.';

  @override
  String get flickerDetail => 'Vyrovnat jas';

  @override
  String get steadinessLabel => 'Stabilita';

  @override
  String get steadinessHelp =>
      'Vyhlazuje roztřesenou kameru, což pomáhá i odstranění šumu.';

  @override
  String get movingEdgesLabel => 'Pohyblivé okraje';

  @override
  String get movingEdgesHelp =>
      'Přiblížit skryje okraje, od kterých se stabilizovaný obraz vzdaluje. Doplnit tam opakuje obraz a Nechat černé je ukáže.';

  @override
  String get deshakeNote =>
      'Používá se jednodušší stabilizace. Pro stabilnější dvouprůchodovou metodu použijte ffmpeg s libvidstab, například ffmpeg-full z Homebrew.';

  @override
  String get keepTextureLabel => 'Zachovat texturu';

  @override
  String get keepTextureHelp =>
      'Přimíchá zpět část původního zrna a šumu, aby obraz nepůsobil voskově.';

  @override
  String get addGrainLabel => 'Přidat zrno';

  @override
  String get addGrainHelp => 'Položí na hotový obraz jemné zrno podobné filmu.';

  @override
  String get cadenceLabel => 'Původní kadence';

  @override
  String get cadenceHelp =>
      'Vypustí opakované snímky, aby pohyb běžel snímkovou frekvencí, ve které bylo video natočeno.';

  @override
  String get cadenceNone => 'Nenalezeny žádné opakované snímky';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Jeden z $cycle snímků se opakuje',
      one: 'Jeden z $cycle snímku se opakuje',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Natočeno při';

  @override
  String get recordedAtHelp =>
      'Snímková frekvence, při které byl film natočen, u 8 mm často 16 nebo 18. Film naskenovaný při vyšší frekvenci běží příliš rychle; tímto se obraz i zvuk vrátí na rychlost, při které byly nahrány.';

  @override
  String recordedAtRate(int rate) {
    return '$rate snímků za sekundu';
  }

  @override
  String get heightLabel => 'Výška';

  @override
  String get heightHelp =>
      'Výška exportovaného videa. Šířka vyplývá z poměru stran obrazu.';

  @override
  String get learnedUpscalingLabel => 'Zvětšení pomocí AI';

  @override
  String get learnedUpscalingHelp =>
      'Neuronová síť při zvětšování obrazu znovu vykreslí jemné detaily, jako jsou oči, vlasy a hrany, a v této míře se smíchá s běžným zvětšením. Je to pomalé, trvá to zhruba čtyřikrát déle, než video běží, nebo i déle. Nejlépe kolem 50.';

  @override
  String get upscalingNoGpuNote =>
      'Zvětšení pomocí AI se nepodařilo spustit na grafickém procesoru tohoto počítače, proto se použije běžné zvětšení.';

  @override
  String get upscalingMissingNote =>
      'Zvětšení pomocí AI potřebuje Real-ESRGAN dodávaný s aplikací, proto se použije běžné zvětšení.';

  @override
  String get upscalingNoEnlargementNote =>
      'Zvolená výška obraz nezvětšuje, takže zvětšení pomocí AI nic neudělá. Zvolte větší výšku.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Doba zpracování celého videa: asi $duration, $frames snímků rychlostí asi $rate snímků za sekundu.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Doba zpracování vybrané části: asi $duration, $frames snímků rychlostí asi $rate snímků za sekundu.';
  }

  @override
  String get clarityLabel => 'Zřetelnost';

  @override
  String get clarityHelp => 'Zvyšuje kontrast mezi sousedními oblastmi.';

  @override
  String get sharpenLabel => 'Doostření';

  @override
  String get sharpenHelp => 'Doostří jemné hrany po změně velikosti.';

  @override
  String get restoreColorsLabel => 'Obnovit barvy';

  @override
  String get restoreColorsHelp =>
      'Změří každý záběr, odstraní jeho barevný nádech a obnoví jeho tónový rozsah. Pro vybledlý nebo zabarvený film.';

  @override
  String get whiteBalanceLabel => 'Vyvážení bílé';

  @override
  String get whiteBalanceHelp =>
      'Posouvá barevný nádech k neutrální barvě, scénu po scéně.';

  @override
  String get levelsLabel => 'Úrovně';

  @override
  String get levelsHelp => 'Znovu roztáhne vybledlé černé a bílé.';

  @override
  String get warmthLabel => 'Teplota';

  @override
  String get brightnessLabel => 'Jas';

  @override
  String get contrastLabel => 'Kontrast';

  @override
  String get saturationLabel => 'Sytost';

  @override
  String get midtonesLabel => 'Střední tóny';

  @override
  String get midtonesHelp => 'Zvedá nebo snižuje střed rozsahu jasu.';

  @override
  String get blackBordersLabel => 'Černé okraje';

  @override
  String get blackBordersHelp => 'Ořízne na oblast, ve které je obraz.';

  @override
  String get blackBordersNone => 'Nenalezeny žádné okraje';

  @override
  String blackBordersFound(int width, int height) {
    return 'Obraz má $width x $height';
  }

  @override
  String get rotateLabel => 'Otočit';

  @override
  String get rotateHelp =>
      'Otočí obraz, který byl natočen nebo naskenován obráceně. Černé okraje a ořezy se řídí otočeným obrazem.';

  @override
  String get rotateNone => 'Žádné';

  @override
  String get rotateClockwise => '90° po směru hodin';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° proti směru hodin';

  @override
  String get mirrorLabel => 'Zrcadlit';

  @override
  String get mirrorHelp =>
      'Převrátí obraz zleva doprava, pro film naskenovaný z nesprávné strany.';

  @override
  String get mirrorDetail => 'Prohodit levou a pravou stranu';

  @override
  String get aspectLabel => 'Tvar';

  @override
  String get aspectHelp =>
      'Tvar, ve kterém se zobrazí celý snímek. Změňte ho, když lidé vypadají příliš úzcí nebo širocí, jako u širokoúhlého DV a DVD označeného jako 4:3.';

  @override
  String get asStored => 'Jak je uloženo';

  @override
  String get trimTopLabel => 'Oříznout nahoře';

  @override
  String get trimBottomLabel => 'Oříznout dole';

  @override
  String get trimBottomHelp =>
      'Skryje blikající řádek na spodku pásky nebo okraj dalšího filmového políčka.';

  @override
  String get trimLeftLabel => 'Oříznout vlevo';

  @override
  String get trimRightLabel => 'Oříznout vpravo';

  @override
  String get deinterlaceLabel => 'Odprokládání';

  @override
  String get deinterlaceHelp =>
      'Spojí dva půlsnímky prokládaného videa do celých snímků, což zachová plynulý pohyb videa.';

  @override
  String get deinterlaceAutomaticOn => 'Automaticky (zapnuto)';

  @override
  String get deinterlaceAutomaticOff => 'Automaticky (vypnuto)';

  @override
  String get formatLabel => 'Formát';

  @override
  String get qualityLabel => 'Kvalita';

  @override
  String get qualityHelp =>
      'Vyšší kvalita zachová víc zrna a vytváří větší soubory.';

  @override
  String get encodingLabel => 'Kódování';

  @override
  String get filterLabel => 'Filtr';

  @override
  String get filterHelp =>
      'Dodá hotovému obrazu určitý vzhled. Použije se po všech ostatních nastaveních a je vidět v náhledu.';

  @override
  String get filterStrengthLabel => 'Síla';

  @override
  String get filterStrengthHelp => 'Jak silně se filtr použije.';

  @override
  String get lutNoFile => 'Není vybrán žádný soubor.';

  @override
  String get lutChooseFile => 'Vybrat soubor';

  @override
  String get lutChangeFile => 'Změnit soubor';

  @override
  String get soundNone => 'Toto video nemá zvuk, takže není co čistit.';

  @override
  String get channelsLabel => 'Kanály';

  @override
  String get channelsHelp =>
      'Použije jeden kanál na obou stranách, když je druhý tichý, bručí nebo praská, nebo oba smíchá do jednoho.';

  @override
  String get channelsAsRecorded => 'Jak bylo nahráno';

  @override
  String get channelsLeft => 'Jen levý';

  @override
  String get channelsRight => 'Jen pravý';

  @override
  String get channelsMix => 'Smíchat oba';

  @override
  String get rumbleLabel => 'Dunění';

  @override
  String get rumbleHelp =>
      'Odstraňuje hluboké dunění od větru, manipulace s kamerou a motorů.';

  @override
  String get rumbleDetail => 'Odstranit dunění';

  @override
  String get humLabel => 'Síťový brum';

  @override
  String get humHelp =>
      'Odstraňuje brum elektrické sítě a jeho vyšší harmonické. Volba Automaticky hledá v pauzách brum 50 Hz nebo 60 Hz.';

  @override
  String get hissLabel => 'Syčení';

  @override
  String get hissHelp =>
      'Snižuje stálé syčení pásky podle toho, jak zní v jejím nejtišším úseku. Vysoké hodnoty mohou způsobit, že hlasy zní tence.';

  @override
  String get whistleLabel => 'Řádkový pískot';

  @override
  String get whistleHelp =>
      'Odstraňuje vysoký pískot, který do zvuku proniká z obrazových řádků videokamery nebo televize.';

  @override
  String get whistleDetail => 'Odstranit pískot';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Odstranit pískot $frequency Hz';
  }

  @override
  String get pausesLabel => 'Pauzy';

  @override
  String get pausesHelp => 'Snižuje šum, který zůstává mezi slovy a zvuky.';

  @override
  String get pausesDetail => 'Ztišit pauzy';

  @override
  String get loudnessLabel => 'Hlasitost';

  @override
  String get loudnessHelp =>
      'Sjednotit převede video na běžnou hlasitost jedním pevným zesílením a zachová rozdíl mezi tichými a hlasitými částmi. Vyrovnat navíc zesílí tiché části a ztlumí hlasité.';

  @override
  String get soundMeasuring => 'Měří se šum a brum ve zvuku.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Úroveň šumu $floor dB, brum nenalezen.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Úroveň šumu $floor dB, nalezen brum $frequency Hz.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Zvuk se nepodařilo změřit, takže potlačení syčení předpokládá úroveň šumu $floor dB.';
  }

  @override
  String get presets => 'Předvolby';

  @override
  String get enhancement => 'Vylepšení';

  @override
  String get choosePreset => 'Vyberte předvolbu';

  @override
  String get presetSuggested => 'Doporučeno';

  @override
  String presetSuggestedFor(String reason) {
    return 'Doporučeno pro toto video. $reason';
  }

  @override
  String get adjustedByHand => 'Upraveno ručně';

  @override
  String get withFilter => 'S filtrem';

  @override
  String get backToPreset => 'Zpět na předvolbu';

  @override
  String get savePreset => 'Uložit předvolbu';

  @override
  String get deletePreset => 'Smazat předvolbu';

  @override
  String deletePresetQuestion(String name) {
    return 'Smazat předvolbu „$name“?';
  }

  @override
  String get cancel => 'Zrušit';

  @override
  String get delete => 'Smazat';

  @override
  String get save => 'Uložit';

  @override
  String get overwrite => 'Přepsat';

  @override
  String get presetName => 'Název';

  @override
  String get presetBuiltInError => 'Vestavěné předvolby nelze přepsat.';

  @override
  String presetOverwrites(String name) {
    return 'Přepíše vaši předvolbu „$name“.';
  }

  @override
  String get mediumFilm => '8 mm film';

  @override
  String get mediumFilm16 => '16 mm film';

  @override
  String get mediumVideo8 => 'Video8 a Hi8';

  @override
  String get mediumDigitalCamera => 'Starý digitální fotoaparát';

  @override
  String get mediumRecent => 'Telefon nebo nový fotoaparát';

  @override
  String get strengthGentle => 'Jemné';

  @override
  String get strengthBalanced => 'Vyvážené';

  @override
  String get strengthStrong => 'Silné';

  @override
  String get denoiseFast => 'Rychlá';

  @override
  String get denoiseBalanced => 'Vyvážená';

  @override
  String get denoiseBest => 'Nejlepší';

  @override
  String get denoiseMotion => 'S kompenzací pohybu';

  @override
  String get deinterlaceAutomatic => 'Automaticky';

  @override
  String get deinterlaceAlways => 'Vždy';

  @override
  String get deinterlaceNever => 'Nikdy';

  @override
  String get edgesZoom => 'Přiblížit';

  @override
  String get edgesFill => 'Doplnit';

  @override
  String get edgesBlack => 'Nechat černé';

  @override
  String get humOff => 'Vypnuto';

  @override
  String get humAutomatic => 'Automaticky';

  @override
  String get loudnessOff => 'Vypnuto';

  @override
  String get loudnessMatch => 'Sjednotit';

  @override
  String get loudnessEvenOut => 'Vyrovnat';

  @override
  String get heightOriginal => 'Původní';

  @override
  String codecHardware(String codec) {
    return '$codec (hardwarově)';
  }

  @override
  String get speedFast => 'Rychlé';

  @override
  String get speedBalanced => 'Vyvážené';

  @override
  String get speedSmallest => 'Nejmenší soubor';

  @override
  String get lookGroupWarm => 'Teplé';

  @override
  String get lookGroupCool => 'Studené';

  @override
  String get lookGroupVintage => 'Retro';

  @override
  String get lookGroupFilm => 'Film';

  @override
  String get lookGroupBlackAndWhite => 'Černobílé';

  @override
  String get lookGroupCinematic => 'Kino';

  @override
  String get lookGroupVivid => 'Živé';

  @override
  String get lookGroupCustom => 'Vlastní';

  @override
  String get lookNone => 'Žádný';

  @override
  String get lookGoldenHour => 'Zlatá hodinka';

  @override
  String get lookSepia => 'Sépie';

  @override
  String get lookSunset => 'Západ slunce';

  @override
  String get lookNordic => 'Severský';

  @override
  String get lookMoonlight => 'Měsíční svit';

  @override
  String get lookArctic => 'Arktický';

  @override
  String get lookFaded => 'Vybledlý';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Sedmdesátky';

  @override
  String get lookInstant => 'Instantní fotka';

  @override
  String get lookSlideFilm => 'Diapozitiv';

  @override
  String get lookNegativeFilm => 'Negativ';

  @override
  String get lookCrossProcessed => 'Cross-processing';

  @override
  String get lookNeutral => 'Neutrální';

  @override
  String get lookHighContrast => 'Vysoký kontrast';

  @override
  String get lookSilvery => 'Stříbřitý';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Výrazný';

  @override
  String get lookCustom => 'Vlastní soubor LUT';

  @override
  String get progressAnalyzing => 'Analýza pohybu kamery';

  @override
  String get progressMeasuringColors => 'Měření barev';

  @override
  String get progressPreparing => 'Příprava snímků';

  @override
  String get progressEnhancing => 'Vylepšování';

  @override
  String get progressPreview => 'Vykreslování náhledu';

  @override
  String get progressUpscaling => 'Zvětšování';

  @override
  String get measuringMovie => 'Měření videa';

  @override
  String get renderingFirstPreview => 'Vykreslování prvního náhledu';

  @override
  String get loadingClip => 'Načítání klipu';

  @override
  String get renderingPreviewClip => 'Vykreslování ukázkového klipu';

  @override
  String get play => 'Přehrát';

  @override
  String get pause => 'Pozastavit';

  @override
  String get resume => 'Pokračovat';

  @override
  String get close => 'Zavřít';

  @override
  String get original => 'Originál';

  @override
  String get enhanced => 'Vylepšené';

  @override
  String playPreview(int seconds) {
    return 'Přehrát náhled ($seconds s)';
  }

  @override
  String get backToStillFrame => 'Zpět na statický snímek';

  @override
  String get exportingWholeMovie => 'Exportuje se celé video';

  @override
  String exportingRange(String start, String end) {
    return 'Exportuje se $start až $end';
  }

  @override
  String get startHere => 'Začít zde';

  @override
  String get endHere => 'Skončit zde';

  @override
  String get exportWholeMovie => 'Exportovat celé video';

  @override
  String get exportQueue => 'Fronta exportu';

  @override
  String get exportQueueHelp =>
      'Exporty běží jeden po druhém odshora. Přetažením změníte pořadí.';

  @override
  String get clearFinished => 'Vymazat dokončené';

  @override
  String queueFromInto(String source, String folder) {
    return 'Z $source do $folder';
  }

  @override
  String get cancelAndRemove => 'Zrušit a odebrat';

  @override
  String get remove => 'Odebrat';

  @override
  String timeLeft(String time) {
    return 'Zbývá $time';
  }

  @override
  String get queueStarting => 'Spouštění';

  @override
  String queueWaiting(int place, String duration) {
    return 'Čeká, $place. v pořadí, $duration videa';
  }

  @override
  String get statusPaused => 'Pozastaveno';

  @override
  String get statusDone => 'Hotovo';

  @override
  String get statusFailed => 'Selhalo';

  @override
  String exportingFile(String file) {
    return 'Exportuje se $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Exportuje se $file na pozadí';
  }

  @override
  String pausedFile(String file) {
    return 'Pozastaveno: $file';
  }

  @override
  String pausedFileBackground(String file) {
    return 'Pozastaveno na pozadí: $file';
  }

  @override
  String get openAnotherMeanwhile => 'Mezitím můžete otevřít další video';

  @override
  String framesPerSecond(String rate) {
    return '$rate snímků za sekundu';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ještě $count ve frontě',
      one: 'Ještě 1 ve frontě',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Uloženo: $path';
  }

  @override
  String get revealInFinder => 'Zobrazit ve Finderu';

  @override
  String get revealInExplorer => 'Zobrazit v Průzkumníkovi souborů';

  @override
  String get revealInFolder => 'Zobrazit ve složce';

  @override
  String updateAvailable(String version) {
    return 'Je k dispozici verze $version aplikace Open Video Enhancer.';
  }

  @override
  String get download => 'Stáhnout';

  @override
  String get fileTypeMovies => 'Videa';

  @override
  String get fileTypeLuts => 'Soubory 3D LUT';

  @override
  String errorExportFailed(String file) {
    return 'Export souboru $file se nezdařil.';
  }

  @override
  String errorOpen(String file) {
    return 'Soubor $file se nepodařilo otevřít.';
  }

  @override
  String errorLut(String file) {
    return 'Soubor $file nelze použít jako filtr.';
  }

  @override
  String get errorMeasure => 'Vybranou část se nepodařilo změřit.';

  @override
  String get errorPreviewClip => 'Ukázkový klip se nepodařilo vykreslit.';

  @override
  String get errorPreview => 'Náhled se nepodařilo vykreslit.';

  @override
  String get errorOverwriteOriginal =>
      'Zvolte jiný název. Původní video se nikdy nepřepisuje.';

  @override
  String errorQueueCollision(String file) {
    return 'Jiný export ve frontě už zapisuje do $file. Zvolte jiný název.';
  }

  @override
  String get reasonDv => 'Soubor obsahuje video DV.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Bez zvuku při $rate snímcích za sekundu, jako sken filmu.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Běží rychlostí $rate snímků za sekundu, jako zvukový film.';
  }

  @override
  String get reasonHeadSwitching =>
      'Spodní řádky se trhají jako při přepínání hlav videopásky.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Malý obraz při $rate snímcích za sekundu, jako u starého digitálního fotoaparátu.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Malý obraz uložený jako $codec, jako u starého digitálního fotoaparátu.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Barvy jsou zašuměné jako u analogové videopásky.';

  @override
  String get reasonDvd => 'Soubor obsahuje video MPEG-2, jako DVD.';

  @override
  String reasonSharp(int height) {
    return 'Ostrý obraz s $height řádky bez známek pásky.';
  }

  @override
  String get reasonStandardDefinition =>
      'Obraz ve standardním rozlišení, který nejčastěji pochází z VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Obraz ve standardním rozlišení bez známek pásky, jako DV.';

  @override
  String get durationUnderMinute => 'méně než minuta';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hodin',
      few: '$count hodiny',
      one: '1 hodina',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minut',
      few: '$count minuty',
      one: '1 minuta',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
