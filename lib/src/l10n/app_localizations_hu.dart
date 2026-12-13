// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get openMovie => 'Videó megnyitása';

  @override
  String get undoTooltip => 'Visszavonás';

  @override
  String get redoTooltip => 'Mégis';

  @override
  String get openAnotherMovie => 'Másik videó megnyitása';

  @override
  String get openAnotherMovieTooltip =>
      'Az exportálás tovább fut, amíg megnyit és beállít egy másik videót';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate képkocka másodpercenként';
  }

  @override
  String get addToExportQueue => 'Hozzáadás az exportálási sorhoz';

  @override
  String get exportEnhancedMovie => 'Javított videó exportálása';

  @override
  String get aboutTooltip => 'Az Open Video Enhancer névjegye';

  @override
  String get language => 'Nyelv';

  @override
  String get languageSystemDefault => 'Rendszer szerint';

  @override
  String exportFileName(String name) {
    return '$name javított';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Ingyenes és nyílt forráskódú, MIT licenc alatt. A mellékelt eszközök saját licencük alá tartoznak, ezek listája a „$viewLicenses” gomb alatt található.';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Készítette: $author';
  }

  @override
  String get aboutWebsite => 'Weboldal';

  @override
  String get aboutSourceCode => 'Forráskód';

  @override
  String get welcomeTitle => 'Húzzon ide egy videót';

  @override
  String get welcomeDescription =>
      'Bármilyen videót megtisztít, legyen az film- vagy VHS-digitalizálás vagy telefonos felvétel, és közben megőrzi az eredeti hordozó jellegét.';

  @override
  String get toolsTitle => 'Az ffmpeg szükséges';

  @override
  String get toolsBundledFailed =>
      'Az Open Video Enhancerrel érkező ffmpeg nem indult el ezen a számítógépen. Helyette telepíthet egy saját példányt.';

  @override
  String get toolsInstall =>
      'Az Open Video Enhancer az ffmpeg segítségével dolgozik, amely egy ingyenes és nyílt forráskódú videóeszköz. Telepítsen egy libvidstab-ot tartalmazó változatot, például az ffmpeg.org oldalról, majd válassza ki a mappát, amelyben van.';

  @override
  String get toolsInstallMacos =>
      'Az Open Video Enhancer az ffmpeg segítségével dolgozik, amely egy ingyenes és nyílt forráskódú videóeszköz. Telepítse a teljes változatot a Homebrew-val, ehhez futtassa ezt a Terminálban:';

  @override
  String get toolsPlainFormula =>
      'Az egyszerű ffmpeg csomag is működik, egyszerűbb stabilizálással.';

  @override
  String get toolsCheckAgain => 'Újraellenőrzés';

  @override
  String get toolsChooseFolder => 'Az ffmpeg mappájának kiválasztása';

  @override
  String get navEnhance => 'Javítás';

  @override
  String get navQueue => 'Sor';

  @override
  String get sectionCleanup => 'Tisztítás';

  @override
  String get sectionStabilize => 'Stabilizálás';

  @override
  String get sectionCharacter => 'Jelleg';

  @override
  String get sectionDetail => 'Részletek';

  @override
  String get sectionColor => 'Szín';

  @override
  String get sectionFrame => 'Keret';

  @override
  String get sectionSound => 'Hang';

  @override
  String get sectionExportFormat => 'Exportformátum';

  @override
  String get sectionFilter => 'Szűrő';

  @override
  String get noiseLabel => 'Zaj';

  @override
  String get noiseHelp => 'Eltávolítja a képkockáról képkockára változó zajt.';

  @override
  String get noiseMethodLabel => 'Zajszűrés módja';

  @override
  String get noiseMethodHelp =>
      'A Gyors minden képkockát az előzőhöz simít. A Kiegyensúlyozott csak a mozdulatlan pixeleket átlagolja. A Legjobb egy lassabb menetet is futtat, amely hasonló részeket keres az egyes képkockákon belül. A Mozgáskompenzált képkockáról képkockára követi a mozgást, így sokkal több szemcsét távolít el elkenődés nélkül.';

  @override
  String get motionUnavailableNote =>
      'A mozgáskompenzált zajszűréshez az alkalmazással érkező VapourSynth kell, amely macOS-en macOS 15-öt vagy újabbat igényel. Helyette a Legjobb módszert használja.';

  @override
  String get colorNoiseLabel => 'Színzaj';

  @override
  String get colorNoiseHelp =>
      'Elsimítja a színes pöttyöket és elkenődéseket, a fényerő részleteinek érintése nélkül.';

  @override
  String get compressionBlocksLabel => 'Tömörítési blokkok';

  @override
  String get compressionBlocksHelp =>
      'Lágyítja az alacsony bitrátájú digitalizálás után maradt blokkhatárokat.';

  @override
  String get dustLabel => 'Por és karcok';

  @override
  String get dustHelp =>
      'Kijavítja a csak egyetlen képkockán megjelenő pöttyöket. Gyorsan mozgó apró részleteket is eltávolíthat.';

  @override
  String get flickerLabel => 'Villódzás';

  @override
  String get flickerHelp =>
      'Kiegyenlíti a képkockáról képkockára ingadozó fényerőt.';

  @override
  String get flickerDetail => 'Fényerő kiegyenlítése';

  @override
  String get steadinessLabel => 'Stabilitás';

  @override
  String get steadinessHelp =>
      'Elsimítja a remegő kameramozgást, ami a zajszűrést is segíti.';

  @override
  String get movingEdgesLabel => 'Mozgó szélek';

  @override
  String get movingEdgesHelp =>
      'A Nagyítás elrejti a széleket, ahonnan a stabilizált kép elmozdul. A Kitöltés ott megismétli a képet, a Fekete marad pedig láthatóan hagyja őket.';

  @override
  String get deshakeNote =>
      'Egyszerűbb stabilizálás van használatban. A stabilabb, kétmenetes módszerhez használjon libvidstab-os ffmpeg-et, például a Homebrew ffmpeg-full csomagját.';

  @override
  String get keepTextureLabel => 'Textúra megtartása';

  @override
  String get keepTextureHelp =>
      'Az eredeti szemcse és zaj egy részét visszakeveri, hogy a kép ne legyen viaszos.';

  @override
  String get addGrainLabel => 'Szemcse hozzáadása';

  @override
  String get addGrainHelp => 'Finom, filmszerű szemcsét tesz a kész képre.';

  @override
  String get cadenceLabel => 'Eredeti kadencia';

  @override
  String get cadenceHelp =>
      'Elhagyja az ismétlődő képkockákat, hogy a mozgás a felvétel eredeti képkockasebességével fusson.';

  @override
  String get cadenceNone => 'Nincs ismétlődő képkocka';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: '$cycle képkockából egy ismétlődik',
      one: '$cycle képkockából egy ismétlődik',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Felvételi sebesség';

  @override
  String get recordedAtHelp =>
      'A képfrekvencia, amellyel a filmet felvették, 8 mm-nél gyakran 16 vagy 18. A nagyobb képfrekvenciával szkennelt film túl gyorsan fut; ez visszaállítja a képet és a hangot a felvétel sebességére.';

  @override
  String recordedAtRate(int rate) {
    return '$rate képkocka másodpercenként';
  }

  @override
  String get heightLabel => 'Magasság';

  @override
  String get heightHelp =>
      'Az exportált videó magassága. A szélesség a kép arányából adódik.';

  @override
  String get learnedUpscalingLabel => 'AI-felskálázás';

  @override
  String get learnedUpscalingHelp =>
      'Egy neurális hálózat a kép nagyítása közben újrarajzolja a finom részleteket, például a szemet, a hajat és az éleket, és ilyen arányban keveri a hagyományos nagyítással. Lassú: nagyjából a videó hosszának négyszeresét vagy még többet vesz igénybe. 50 körül a legjobb.';

  @override
  String get upscalingNoGpuNote =>
      'Az AI-felskálázás nem tudott futni ennek a számítógépnek a grafikus processzorán, ezért hagyományos nagyítás történik.';

  @override
  String get upscalingMissingNote =>
      'Az AI-felskálázáshoz az alkalmazással érkező Real-ESRGAN kell, ezért hagyományos nagyítás történik.';

  @override
  String get upscalingNoEnlargementNote =>
      'A választott magasság nem nagyítja a képet, így az AI-felskálázásnak nincs hatása. Válasszon nagyobb magasságot.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Időigény a teljes videóra: kb. $duration; $frames képkocka, másodpercenként kb. $rate képkockával.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Időigény a kijelölt részre: kb. $duration; $frames képkocka, másodpercenként kb. $rate képkockával.';
  }

  @override
  String get clarityLabel => 'Tisztaság';

  @override
  String get clarityHelp =>
      'Növeli a szomszédos területek közötti kontrasztot.';

  @override
  String get sharpenLabel => 'Élesítés';

  @override
  String get sharpenHelp => 'Átméretezés után élesíti a finom éleket.';

  @override
  String get restoreColorsLabel => 'Színek helyreállítása';

  @override
  String get restoreColorsHelp =>
      'Minden snittet megmér, eltávolítja a színeltolódást és helyreállítja a tónustartományt. Fakult vagy elszíneződött filmhez.';

  @override
  String get whiteBalanceLabel => 'Fehéregyensúly';

  @override
  String get whiteBalanceHelp =>
      'Jelenetről jelenetre a semleges felé húzza a színeltolódást.';

  @override
  String get levelsLabel => 'Szintek';

  @override
  String get levelsHelp => 'Újra széthúzza a fakó feketéket és fehéreket.';

  @override
  String get warmthLabel => 'Melegség';

  @override
  String get brightnessLabel => 'Fényerő';

  @override
  String get contrastLabel => 'Kontraszt';

  @override
  String get saturationLabel => 'Telítettség';

  @override
  String get midtonesLabel => 'Középtónusok';

  @override
  String get midtonesHelp => 'Emeli vagy csökkenti a fényerőtartomány közepét.';

  @override
  String get blackBordersLabel => 'Fekete keret';

  @override
  String get blackBordersHelp =>
      'Levágja a képet arra a területre, ahol a kép van.';

  @override
  String get blackBordersNone => 'Nincs keret';

  @override
  String blackBordersFound(int width, int height) {
    return 'A kép $width x $height';
  }

  @override
  String get rotateLabel => 'Forgatás';

  @override
  String get rotateHelp =>
      'Elforgatja a rossz irányban felvett vagy szkennelt képet. A fekete keret és a vágás az elforgatott képhez igazodik.';

  @override
  String get rotateNone => 'Nincs';

  @override
  String get rotateClockwise => '90° az óramutató irányában';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° az óramutatóval szemben';

  @override
  String get mirrorLabel => 'Tükrözés';

  @override
  String get mirrorHelp =>
      'Balról jobbra tükrözi a képet, a rossz oldaláról szkennelt filmhez.';

  @override
  String get mirrorDetail => 'Bal és jobb felcserélése';

  @override
  String get aspectLabel => 'Alak';

  @override
  String get aspectHelp =>
      'Az alak, amelyben az egész képkocka megjelenik. Változtassa meg, ha az emberek túl vékonynak vagy túl szélesnek látszanak, mint a 4:3-nak jelölt szélesvásznú DV-n és DVD-n.';

  @override
  String get asStored => 'Ahogy tárolva van';

  @override
  String get trimTopLabel => 'Vágás felül';

  @override
  String get trimBottomLabel => 'Vágás alul';

  @override
  String get trimBottomHelp =>
      'Elrejti a szalag alján villódzó sort vagy a következő filmkocka szélét.';

  @override
  String get trimLeftLabel => 'Vágás balról';

  @override
  String get trimRightLabel => 'Vágás jobbról';

  @override
  String get deinterlaceLabel => 'Deinterlace';

  @override
  String get deinterlaceHelp =>
      'A váltottsoros videó két félképét teljes képkockákká alakítja, ami megőrzi a videó folyamatos mozgását.';

  @override
  String get deinterlaceAutomaticOn => 'Automatikus (be)';

  @override
  String get deinterlaceAutomaticOff => 'Automatikus (ki)';

  @override
  String get formatLabel => 'Formátum';

  @override
  String get qualityLabel => 'Minőség';

  @override
  String get qualityHelp =>
      'A jobb minőség több szemcsét őriz meg, és nagyobb fájlokat készít.';

  @override
  String get encodingLabel => 'Kódolás';

  @override
  String get filterLabel => 'Szűrő';

  @override
  String get filterHelp =>
      'Egyedi hangulatot ad a kész képnek. Minden más beállítás után kerül rá, és az előnézetben is látszik.';

  @override
  String get filterStrengthLabel => 'Erősség';

  @override
  String get filterStrengthHelp => 'Milyen erősen hat a szűrő.';

  @override
  String get lutNoFile => 'Nincs kiválasztott fájl.';

  @override
  String get lutChooseFile => 'Fájl kiválasztása';

  @override
  String get lutChangeFile => 'Másik fájl';

  @override
  String get soundNone =>
      'Ennek a videónak nincs hangja, így nincs mit tisztítani.';

  @override
  String get channelsLabel => 'Csatornák';

  @override
  String get channelsHelp =>
      'Egy csatornát használ mindkét oldalon, ha a másik néma, brummog vagy recseg, vagy a kettőt egybekeveri.';

  @override
  String get channelsAsRecorded => 'Ahogy felvették';

  @override
  String get channelsLeft => 'Csak bal';

  @override
  String get channelsRight => 'Csak jobb';

  @override
  String get channelsMix => 'Mindkettő keverése';

  @override
  String get rumbleLabel => 'Dübörgés';

  @override
  String get rumbleHelp =>
      'Eltávolítja a szél, a kamera kezelése és a motorok mély dübörgését.';

  @override
  String get rumbleDetail => 'Dübörgés eltávolítása';

  @override
  String get humLabel => 'Hálózati brumm';

  @override
  String get humHelp =>
      'Eltávolítja az elektromos hálózat brummját és felharmonikusait. Az Automatikus a szünetekben 50 Hz-es vagy 60 Hz-es brummot keres.';

  @override
  String get hissLabel => 'Sistergés';

  @override
  String get hissHelp =>
      'Csökkenti a szalag állandó sistergését, ahogy az a legcsendesebb szakaszán hallható. Nagy értékeknél a hangok vékonynak hathatnak.';

  @override
  String get whistleLabel => 'Sorsípolás';

  @override
  String get whistleHelp =>
      'Eltávolítja azt a magas sípolást, amelyet a videokamera vagy a televízió képsorai juttatnak a hangba.';

  @override
  String get whistleDetail => 'Sípolás eltávolítása';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'A $frequency Hz-es sípolás eltávolítása';
  }

  @override
  String get pausesLabel => 'Szünetek';

  @override
  String get pausesHelp => 'Csökkenti a szavak és hangok között maradó zajt.';

  @override
  String get pausesDetail => 'Szünetek elcsendesítése';

  @override
  String get loudnessLabel => 'Hangerő';

  @override
  String get loudnessHelp =>
      'Az Igazítás egyetlen rögzített erősítéssel szokásos hangerőre hozza a videót, és megtartja a halk és hangos részek közötti különbséget. A Kiegyenlítés ezen felül felhangosítja a halk részeket, és lehalkítja a hangosakat.';

  @override
  String get soundMeasuring => 'A hang zajának és brummjának mérése.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Zajszint $floor dB, nincs brumm.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Zajszint $floor dB, $frequency Hz-es brumm.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'A hangot nem sikerült megmérni, ezért a sistergéscsökkentés $floor dB zajszinttel számol.';
  }

  @override
  String get presets => 'Előbeállítások';

  @override
  String get enhancement => 'Javítás mértéke';

  @override
  String get choosePreset => 'Előbeállítás kiválasztása';

  @override
  String get presetSuggested => 'Javasolt';

  @override
  String presetSuggestedFor(String reason) {
    return 'Ehhez a videóhoz javasolt. $reason';
  }

  @override
  String get adjustedByHand => 'Kézzel módosítva';

  @override
  String get withFilter => 'Szűrővel';

  @override
  String get backToPreset => 'Vissza az előbeállításhoz';

  @override
  String get savePreset => 'Előbeállítás mentése';

  @override
  String get deletePreset => 'Előbeállítás törlése';

  @override
  String deletePresetQuestion(String name) {
    return 'Törli ezt az előbeállítást: „$name”?';
  }

  @override
  String get cancel => 'Mégse';

  @override
  String get delete => 'Törlés';

  @override
  String get save => 'Mentés';

  @override
  String get overwrite => 'Felülírás';

  @override
  String get presetName => 'Név';

  @override
  String get presetBuiltInError =>
      'A beépített előbeállítások nem írhatók felül.';

  @override
  String presetOverwrites(String name) {
    return 'Felülírja ezt a saját előbeállítását: „$name”.';
  }

  @override
  String get mediumFilm => '8 mm-es film';

  @override
  String get mediumFilm16 => '16 mm-es film';

  @override
  String get mediumVideo8 => 'Video8 és Hi8';

  @override
  String get mediumDigitalCamera => 'Korai digitális fényképező';

  @override
  String get mediumRecent => 'Telefon vagy újabb kamera';

  @override
  String get strengthGentle => 'Kíméletes';

  @override
  String get strengthBalanced => 'Kiegyensúlyozott';

  @override
  String get strengthStrong => 'Erős';

  @override
  String get denoiseFast => 'Gyors';

  @override
  String get denoiseBalanced => 'Kiegyensúlyozott';

  @override
  String get denoiseBest => 'Legjobb';

  @override
  String get denoiseMotion => 'Mozgáskompenzált';

  @override
  String get deinterlaceAutomatic => 'Automatikus';

  @override
  String get deinterlaceAlways => 'Mindig';

  @override
  String get deinterlaceNever => 'Soha';

  @override
  String get edgesZoom => 'Nagyítás';

  @override
  String get edgesFill => 'Kitöltés';

  @override
  String get edgesBlack => 'Fekete marad';

  @override
  String get humOff => 'Ki';

  @override
  String get humAutomatic => 'Automatikus';

  @override
  String get loudnessOff => 'Ki';

  @override
  String get loudnessMatch => 'Igazítás';

  @override
  String get loudnessEvenOut => 'Kiegyenlítés';

  @override
  String get heightOriginal => 'Eredeti';

  @override
  String codecHardware(String codec) {
    return '$codec (hardveres)';
  }

  @override
  String get speedFast => 'Gyors';

  @override
  String get speedBalanced => 'Kiegyensúlyozott';

  @override
  String get speedSmallest => 'Legkisebb fájl';

  @override
  String get lookGroupWarm => 'Meleg';

  @override
  String get lookGroupCool => 'Hideg';

  @override
  String get lookGroupVintage => 'Retró';

  @override
  String get lookGroupFilm => 'Film';

  @override
  String get lookGroupBlackAndWhite => 'Fekete-fehér';

  @override
  String get lookGroupCinematic => 'Mozis';

  @override
  String get lookGroupVivid => 'Élénk';

  @override
  String get lookGroupCustom => 'Egyéni';

  @override
  String get lookNone => 'Nincs';

  @override
  String get lookGoldenHour => 'Aranyóra';

  @override
  String get lookSepia => 'Szépia';

  @override
  String get lookSunset => 'Naplemente';

  @override
  String get lookNordic => 'Északi';

  @override
  String get lookMoonlight => 'Holdfény';

  @override
  String get lookArctic => 'Sarkvidéki';

  @override
  String get lookFaded => 'Fakult';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Hetvenes évek';

  @override
  String get lookInstant => 'Instant fotó';

  @override
  String get lookSlideFilm => 'Diafilm';

  @override
  String get lookNegativeFilm => 'Negatív film';

  @override
  String get lookCrossProcessed => 'Cross-process';

  @override
  String get lookNeutral => 'Semleges';

  @override
  String get lookHighContrast => 'Erős kontraszt';

  @override
  String get lookSilvery => 'Ezüstös';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Ütős';

  @override
  String get lookCustom => 'Saját LUT-fájl';

  @override
  String get progressAnalyzing => 'Kameramozgás elemzése';

  @override
  String get progressMeasuringColors => 'Színek mérése';

  @override
  String get progressPreparing => 'Képkockák előkészítése';

  @override
  String get progressEnhancing => 'Javítás';

  @override
  String get progressPreview => 'Előnézet renderelése';

  @override
  String get progressUpscaling => 'Felskálázás';

  @override
  String get measuringMovie => 'Videó mérése';

  @override
  String get renderingFirstPreview => 'Első előnézet renderelése';

  @override
  String get loadingClip => 'Klip betöltése';

  @override
  String get renderingPreviewClip => 'Előnézeti klip renderelése';

  @override
  String get play => 'Lejátszás';

  @override
  String get pause => 'Szünet';

  @override
  String get resume => 'Folytatás';

  @override
  String get close => 'Bezárás';

  @override
  String get original => 'Eredeti';

  @override
  String get enhanced => 'Javított';

  @override
  String playPreview(int seconds) {
    return '$seconds másodperces előnézet lejátszása';
  }

  @override
  String get backToStillFrame => 'Vissza az állóképhez';

  @override
  String get exportingWholeMovie => 'Exportálás: a teljes videó';

  @override
  String exportingRange(String start, String end) {
    return 'Exportálás: $start–$end';
  }

  @override
  String get startHere => 'Kezdet itt';

  @override
  String get endHere => 'Vége itt';

  @override
  String get exportWholeMovie => 'A teljes videó exportálása';

  @override
  String get exportQueue => 'Exportálási sor';

  @override
  String get exportQueueHelp =>
      'Az exportálások egyenként futnak, felülről kezdve. Húzással módosíthatja a sorrendet.';

  @override
  String get clearFinished => 'Befejezettek törlése';

  @override
  String queueFromInto(String source, String folder) {
    return 'Forrás: $source, cél: $folder';
  }

  @override
  String get cancelAndRemove => 'Megszakítás és eltávolítás';

  @override
  String get remove => 'Eltávolítás';

  @override
  String timeLeft(String time) {
    return '$time van hátra';
  }

  @override
  String get queueStarting => 'Indítás';

  @override
  String queueWaiting(int place, String duration) {
    return 'Várakozik, $place. a sorban, $duration videó';
  }

  @override
  String get statusPaused => 'Szüneteltetve';

  @override
  String get statusDone => 'Kész';

  @override
  String get statusFailed => 'Sikertelen';

  @override
  String exportingFile(String file) {
    return '$file exportálása';
  }

  @override
  String exportingFileBackground(String file) {
    return '$file exportálása a háttérben';
  }

  @override
  String pausedFile(String file) {
    return '$file szüneteltetve';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file szüneteltetve a háttérben';
  }

  @override
  String get openAnotherMeanwhile => 'Közben megnyithat egy másik videót';

  @override
  String framesPerSecond(String rate) {
    return '$rate képkocka másodpercenként';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count a sorban',
      one: 'Még 1 a sorban',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Mentve: $path';
  }

  @override
  String get revealInFinder => 'Megjelenítés a Finderben';

  @override
  String get revealInExplorer => 'Megjelenítés a Fájlkezelőben';

  @override
  String get revealInFolder => 'Megjelenítés mappában';

  @override
  String updateAvailable(String version) {
    return 'Elérhető az Open Video Enhancer $version verziója.';
  }

  @override
  String get download => 'Letöltés';

  @override
  String get fileTypeMovies => 'Videók';

  @override
  String get fileTypeLuts => '3D LUT-ok';

  @override
  String errorExportFailed(String file) {
    return 'Nem sikerült exportálni: $file.';
  }

  @override
  String errorOpen(String file) {
    return 'Nem sikerült megnyitni: $file.';
  }

  @override
  String errorLut(String file) {
    return 'Nem használható szűrőként: $file.';
  }

  @override
  String get errorMeasure => 'Nem sikerült megmérni a kijelölt részt.';

  @override
  String get errorPreviewClip => 'Nem sikerült renderelni az előnézeti klipet.';

  @override
  String get errorPreview => 'Nem sikerült renderelni az előnézetet.';

  @override
  String get errorOverwriteOriginal =>
      'Válasszon másik nevet. Az eredeti videó soha nem íródik felül.';

  @override
  String errorQueueCollision(String file) {
    return 'A sorban egy másik exportálás már ebbe a fájlba ír: $file. Válasszon másik nevet.';
  }

  @override
  String get reasonDv => 'A fájl DV-videót tartalmaz.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Hang nélküli, másodpercenként $rate képkockás, mint egy filmszken.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Másodpercenként $rate képkockával fut, mint a hangosfilm.';
  }

  @override
  String get reasonHeadSwitching =>
      'Az alsó sorok szakadoznak, mint a videoszalag fejváltásánál.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Kis kép másodpercenként $rate képkockával, mint egy korai digitális fényképezőnél.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return '$codec formátumban tárolt kis kép, mint egy korai digitális fényképezőnél.';
  }

  @override
  String get reasonTapeColorNoise =>
      'A színek olyan zajosak, mint egy analóg videoszalagé.';

  @override
  String get reasonDvd => 'A fájl MPEG-2 videót tartalmaz, mint egy DVD.';

  @override
  String reasonSharp(int height) {
    return 'Éles, $height soros kép, szalagra utaló jelek nélkül.';
  }

  @override
  String get reasonStandardDefinition =>
      'Normál felbontású kép, amely leggyakrabban VHS-ről származik.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'Normál felbontású kép szalagra utaló jelek nélkül, mint a DV.';

  @override
  String get durationUnderMinute => 'kevesebb mint egy perc';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count óra',
      one: '1 óra',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perc',
      one: '1 perc',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
