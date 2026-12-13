// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get openMovie => 'Avaa video';

  @override
  String get undoTooltip => 'Kumoa';

  @override
  String get redoTooltip => 'Tee uudelleen';

  @override
  String get openAnotherMovie => 'Avaa toinen video';

  @override
  String get openAnotherMovieTooltip =>
      'Vienti jatkuu, kun avaat ja säädät toista videota';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate kuvaa sekunnissa';
  }

  @override
  String get addToExportQueue => 'Lisää vientijonoon';

  @override
  String get exportEnhancedMovie => 'Vie paranneltu video';

  @override
  String get aboutTooltip => 'Tietoja sovelluksesta Open Video Enhancer';

  @override
  String get language => 'Kieli';

  @override
  String get languageSystemDefault => 'Järjestelmän oletus';

  @override
  String exportFileName(String name) {
    return '$name paranneltu';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Ilmainen ja avointa lähdekoodia MIT-lisenssillä. Mukana tulevilla työkaluilla on omat lisenssinsä, jotka löytyvät kohdasta ”$viewLicenses”.';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Tekijä: $author';
  }

  @override
  String get aboutWebsite => 'Verkkosivusto';

  @override
  String get aboutSourceCode => 'Lähdekoodi';

  @override
  String get welcomeTitle => 'Pudota video tähän';

  @override
  String get welcomeDescription =>
      'Mikä tahansa video, filmi- tai VHS-siirrosta puhelimella kuvattuun, siistitään niin, ettei tallennusvälineen omaleimainen ilme katoa.';

  @override
  String get toolsTitle => 'ffmpeg tarvitaan';

  @override
  String get toolsBundledFailed =>
      'Open Video Enhancerin mukana tuleva ffmpeg ei käynnistynyt tällä tietokoneella. Voit asentaa sen sijaan oman kopion.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer tekee työnsä ffmpegillä, joka on ilmainen avoimen lähdekoodin videotyökalu. Asenna versio, jossa on libvidstab, esimerkiksi osoitteesta ffmpeg.org, ja valitse kansio, jossa se on.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer tekee työnsä ffmpegillä, joka on ilmainen avoimen lähdekoodin videotyökalu. Asenna täysi versio Homebrew’lla suorittamalla tämä Päätteessä:';

  @override
  String get toolsPlainFormula =>
      'Myös tavallinen ffmpeg-formula toimii, mutta vakautus on silloin yksinkertaisempi.';

  @override
  String get toolsCheckAgain => 'Tarkista uudelleen';

  @override
  String get toolsChooseFolder => 'Valitse ffmpegin kansio';

  @override
  String get navEnhance => 'Paranna';

  @override
  String get navQueue => 'Jono';

  @override
  String get sectionCleanup => 'Puhdistus';

  @override
  String get sectionStabilize => 'Vakautus';

  @override
  String get sectionCharacter => 'Luonne';

  @override
  String get sectionDetail => 'Yksityiskohdat';

  @override
  String get sectionColor => 'Väri';

  @override
  String get sectionFrame => 'Kuva-ala';

  @override
  String get sectionSound => 'Ääni';

  @override
  String get sectionExportFormat => 'Vientimuoto';

  @override
  String get sectionFilter => 'Suodin';

  @override
  String get noiseLabel => 'Kohina';

  @override
  String get noiseHelp => 'Poistaa kohinan, joka vaihtelee kuvasta toiseen.';

  @override
  String get noiseMethodLabel => 'Menetelmä';

  @override
  String get noiseMethodHelp =>
      'Nopea tasoittaa jokaista kuvaa edellisen suuntaan. Tasapainoinen laskee keskiarvon vain paikallaan pysyvistä pikseleistä. Paras lisää hitaamman vaiheen, joka etsii samankaltaisia kohtia kunkin kuvan sisältä. Liikekompensoitu seuraa liikettä kuvasta toiseen, joten se poistaa paljon enemmän rakeisuutta ilman suttaantumista.';

  @override
  String get motionUnavailableNote =>
      'Liikekompensoitu kohinanpoisto tarvitsee sovelluksen mukana tulevan VapourSynthin, joka vaatii macOS:ssä version macOS 15 tai uudemman. Sen sijaan käytetään menetelmää Paras.';

  @override
  String get colorNoiseLabel => 'Värikohina';

  @override
  String get colorNoiseHelp =>
      'Tasoittaa värillisiä täpliä ja suttua koskematta kirkkauden yksityiskohtiin.';

  @override
  String get compressionBlocksLabel => 'Pakkauslohkot';

  @override
  String get compressionBlocksHelp =>
      'Pehmentää lohkojen reunoja, jotka jäävät pienellä bittinopeudella tehdystä siirrosta.';

  @override
  String get dustLabel => 'Pöly ja naarmut';

  @override
  String get dustHelp =>
      'Korjaa täplät, jotka näkyvät vain yhdessä kuvassa. Voi poistaa myös pieniä, nopeasti liikkuvia yksityiskohtia.';

  @override
  String get flickerLabel => 'Välkyntä';

  @override
  String get flickerHelp =>
      'Tasoittaa kirkkautta, joka sykkii kuvasta toiseen.';

  @override
  String get flickerDetail => 'Tasoita kirkkaus';

  @override
  String get steadinessLabel => 'Vakaus';

  @override
  String get steadinessHelp =>
      'Tasoittaa kameran tärinää, mikä auttaa myös kohinanpoistoa.';

  @override
  String get movingEdgesLabel => 'Liikkuvat reunat';

  @override
  String get movingEdgesHelp =>
      'Lähennä piilottaa reunat, joista vakautettu kuva siirtyy pois. Täytä toistaa kuvaa niissä kohdissa, ja Jätä mustaksi näyttää ne.';

  @override
  String get deshakeNote =>
      'Käytössä on yksinkertaisempi vakautus. Vakaampi kaksivaiheinen menetelmä vaatii ffmpegin, jossa on libvidstab, kuten Homebrew’n ffmpeg-full.';

  @override
  String get keepTextureLabel => 'Säilytä tekstuuri';

  @override
  String get keepTextureHelp =>
      'Sekoittaa osan alkuperäisestä rakeisuudesta ja kohinasta takaisin, jotta kuva ei muutu vahamaiseksi.';

  @override
  String get addGrainLabel => 'Lisää rakeita';

  @override
  String get addGrainHelp =>
      'Lisää valmiin kuvan päälle hienoa, filmimäistä rakeisuutta.';

  @override
  String get cadenceLabel => 'Alkuperäinen tahti';

  @override
  String get cadenceHelp =>
      'Poistaa toistuvat kuvat, jotta liike etenee sillä kuvataajuudella, jolla video on kuvattu.';

  @override
  String get cadenceNone => 'Toistuvia kuvia ei löytynyt';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'Joka $cycle. kuva on toisto',
      one: 'Joka $cycle. kuva on toisto',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Kuvausnopeus';

  @override
  String get recordedAtHelp =>
      'Kuvanopeus, jolla filmi kuvattiin, 8 mm:llä usein 16 tai 18. Suuremmalla kuvanopeudella skannattu filmi toistuu liian nopeasti; tämä palauttaa kuvan ja äänen siihen nopeuteen, jolla ne tallennettiin.';

  @override
  String recordedAtRate(int rate) {
    return '$rate kuvaa sekunnissa';
  }

  @override
  String get heightLabel => 'Korkeus';

  @override
  String get heightHelp =>
      'Viedyn videon korkeus. Leveys määräytyy kuvan muodon mukaan.';

  @override
  String get learnedUpscalingLabel => 'Tekoälyskaalaus';

  @override
  String get learnedUpscalingHelp =>
      'Neuroverkko piirtää uudelleen hienoja yksityiskohtia, kuten silmiä, hiuksia ja reunoja, kun kuvaa suurennetaan, ja tulos sekoitetaan tavalliseen suurennukseen tämän verran. Se on hidas, ja kestää noin neljä kertaa videon pituuden tai kauemmin. Paras noin arvolla 50.';

  @override
  String get upscalingNoGpuNote =>
      'Tekoälyskaalaus ei toiminut tämän tietokoneen näytönohjaimella, joten käytetään tavallista suurennusta.';

  @override
  String get upscalingMissingNote =>
      'Tekoälyskaalaus tarvitsee sovelluksen mukana tulevan Real-ESRGANin, joten käytetään tavallista suurennusta.';

  @override
  String get upscalingNoEnlargementNote =>
      'Valittu korkeus ei suurenna kuvaa, joten tekoälyskaalaus ei tee mitään. Valitse suurempi korkeus.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Koko video vie noin $duration: $frames kuvaa, noin $rate kuvaa sekunnissa.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Valittu osa vie noin $duration: $frames kuvaa, noin $rate kuvaa sekunnissa.';
  }

  @override
  String get clarityLabel => 'Selkeys';

  @override
  String get clarityHelp => 'Lisää kontrastia vierekkäisten alueiden välillä.';

  @override
  String get sharpenLabel => 'Terävöitys';

  @override
  String get sharpenHelp => 'Terävöittää hienoja reunoja skaalauksen jälkeen.';

  @override
  String get restoreColorsLabel => 'Palauta värit';

  @override
  String get restoreColorsHelp =>
      'Mittaa jokaisen otoksen, poistaa sen värivirheen ja palauttaa sen sävyalan. Haalistuneelle tai sävyttyneelle filmille.';

  @override
  String get whiteBalanceLabel => 'Valkotasapaino';

  @override
  String get whiteBalanceHelp =>
      'Korjaa värivirheen kohti neutraalia kohtaus kerrallaan.';

  @override
  String get levelsLabel => 'Tasot';

  @override
  String get levelsHelp =>
      'Venyttää haalistuneet mustat ja valkoiset takaisin.';

  @override
  String get warmthLabel => 'Lämpimyys';

  @override
  String get brightnessLabel => 'Kirkkaus';

  @override
  String get contrastLabel => 'Kontrasti';

  @override
  String get saturationLabel => 'Kylläisyys';

  @override
  String get midtonesLabel => 'Keskisävyt';

  @override
  String get midtonesHelp => 'Nostaa tai laskee kirkkausalueen keskikohtaa.';

  @override
  String get blackBordersLabel => 'Mustat reunat';

  @override
  String get blackBordersHelp => 'Rajaa kuvan siihen alueeseen, jossa kuva on.';

  @override
  String get blackBordersNone => 'Reunoja ei löytynyt';

  @override
  String blackBordersFound(int width, int height) {
    return 'Kuva on $width x $height';
  }

  @override
  String get rotateLabel => 'Kierrä';

  @override
  String get rotateHelp =>
      'Kääntää kuvan, joka on kuvattu tai skannattu väärin päin. Mustat reunat ja rajaukset seuraavat käännettyä kuvaa.';

  @override
  String get rotateNone => 'Ei mitään';

  @override
  String get rotateClockwise => '90° myötäpäivään';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° vastapäivään';

  @override
  String get mirrorLabel => 'Peilaa';

  @override
  String get mirrorHelp =>
      'Kääntää kuvan vasemmalta oikealle, väärältä puolelta skannatulle filmille.';

  @override
  String get mirrorDetail => 'Vaihda vasen ja oikea';

  @override
  String get aspectLabel => 'Muoto';

  @override
  String get aspectHelp =>
      'Muoto, jossa koko kuva näytetään. Vaihda se, kun ihmiset näyttävät liian kapeilta tai leveiltä, kuten 4:3-merkityssä laajakuva-DV:ssä ja -DVD:ssä.';

  @override
  String get asStored => 'Kuten tallennettu';

  @override
  String get trimTopLabel => 'Rajaa ylhäältä';

  @override
  String get trimBottomLabel => 'Rajaa alhaalta';

  @override
  String get trimBottomHelp =>
      'Piilottaa nauhan alareunan välkkyvän rivin tai seuraavan filmiruudun reunan.';

  @override
  String get trimLeftLabel => 'Rajaa vasemmalta';

  @override
  String get trimRightLabel => 'Rajaa oikealta';

  @override
  String get deinterlaceLabel => 'Lomituksen poisto';

  @override
  String get deinterlaceHelp =>
      'Muuttaa lomitetun videon kaksi kenttää kokonaisiksi kuviksi, mikä säilyttää videon sujuvan liikkeen.';

  @override
  String get deinterlaceAutomaticOn => 'Automaattinen (päällä)';

  @override
  String get deinterlaceAutomaticOff => 'Automaattinen (pois)';

  @override
  String get formatLabel => 'Muoto';

  @override
  String get qualityLabel => 'Laatu';

  @override
  String get qualityHelp =>
      'Korkeampi laatu säilyttää enemmän rakeisuutta ja tekee suurempia tiedostoja.';

  @override
  String get encodingLabel => 'Koodaus';

  @override
  String get filterLabel => 'Suodin';

  @override
  String get filterHelp =>
      'Antaa valmiille kuvalle ilmeen. Suodin lisätään kaikkien muiden asetusten jälkeen, ja se näkyy esikatselussa.';

  @override
  String get filterStrengthLabel => 'Voimakkuus';

  @override
  String get filterStrengthHelp => 'Kuinka voimakkaasti suodinta käytetään.';

  @override
  String get lutNoFile => 'Tiedostoa ei ole valittu.';

  @override
  String get lutChooseFile => 'Valitse tiedosto';

  @override
  String get lutChangeFile => 'Vaihda tiedosto';

  @override
  String get soundNone =>
      'Tässä videossa ei ole ääntä, joten puhdistettavaa ei ole.';

  @override
  String get channelsLabel => 'Kanavat';

  @override
  String get channelsHelp =>
      'Käyttää yhtä kanavaa molemmilla puolilla, kun toinen on hiljaa, hurisee tai rätisee, tai sekoittaa molemmat yhdeksi.';

  @override
  String get channelsAsRecorded => 'Kuten tallennettu';

  @override
  String get channelsLeft => 'Vain vasen';

  @override
  String get channelsRight => 'Vain oikea';

  @override
  String get channelsMix => 'Sekoita molemmat';

  @override
  String get rumbleLabel => 'Jyrinä';

  @override
  String get rumbleHelp =>
      'Poistaa tuulen, käsittelyn ja moottorien aiheuttaman matalan jyrinän.';

  @override
  String get rumbleDetail => 'Poista jyrinä';

  @override
  String get humLabel => 'Verkkohurina';

  @override
  String get humHelp =>
      'Poistaa sähköverkon hurinan ja sen ylä-äänekset. Automaattinen kuuntelee taukojen aikana 50 Hz:n tai 60 Hz:n hurinaa.';

  @override
  String get hissLabel => 'Suhina';

  @override
  String get hissHelp =>
      'Vähentää nauhan tasaista suhinaa sen hiljaisimman kohdan perusteella. Suuret arvot voivat ohentaa puheääniä.';

  @override
  String get whistleLabel => 'Juovavinkuna';

  @override
  String get whistleHelp =>
      'Poistaa korkean vinkunan, jonka videokameran tai television kuvajuovat vuotavat ääneen.';

  @override
  String get whistleDetail => 'Poista vinkuna';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Poista $frequency Hz:n vinkuna';
  }

  @override
  String get pausesLabel => 'Tauot';

  @override
  String get pausesHelp => 'Vaimentaa sanojen ja äänten väliin jäävää kohinaa.';

  @override
  String get pausesDetail => 'Hiljennä tauot';

  @override
  String get loudnessLabel => 'Äänekkyys';

  @override
  String get loudnessHelp =>
      'Vakioi tuo videon yleiselle äänenvoimakkuudelle yhdellä kiinteällä vahvistuksella ja säilyttää hiljaisten ja kovien kohtien eron. Tasoita myös nostaa hiljaisia kohtia ja laskee kovia.';

  @override
  String get soundMeasuring => 'Mitataan äänen kohinaa ja hurinaa.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Kohinataso $floor dB, hurinaa ei löytynyt.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Kohinataso $floor dB, löytyi $frequency Hz:n hurina.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'Ääntä ei voitu mitata, joten suhinan vaimennus olettaa kohinatasoksi $floor dB.';
  }

  @override
  String get presets => 'Esiasetukset';

  @override
  String get enhancement => 'Parannus';

  @override
  String get choosePreset => 'Valitse esiasetus';

  @override
  String get presetSuggested => 'Ehdotettu';

  @override
  String presetSuggestedFor(String reason) {
    return 'Ehdotettu tälle videolle. $reason';
  }

  @override
  String get adjustedByHand => 'Säädetty käsin';

  @override
  String get withFilter => 'Suotimella';

  @override
  String get backToPreset => 'Takaisin esiasetukseen';

  @override
  String get savePreset => 'Tallenna esiasetus';

  @override
  String get deletePreset => 'Poista esiasetus';

  @override
  String deletePresetQuestion(String name) {
    return 'Poistetaanko esiasetus ”$name”?';
  }

  @override
  String get cancel => 'Peruuta';

  @override
  String get delete => 'Poista';

  @override
  String get save => 'Tallenna';

  @override
  String get overwrite => 'Korvaa';

  @override
  String get presetName => 'Nimi';

  @override
  String get presetBuiltInError =>
      'Sisäänrakennettuja esiasetuksia ei voi korvata.';

  @override
  String presetOverwrites(String name) {
    return 'Korvaa oman esiasetuksesi ”$name”.';
  }

  @override
  String get mediumFilm => '8 mm:n filmi';

  @override
  String get mediumFilm16 => '16 mm:n filmi';

  @override
  String get mediumVideo8 => 'Video8 ja Hi8';

  @override
  String get mediumDigitalCamera => 'Varhainen digikamera';

  @override
  String get mediumRecent => 'Puhelin tai uusi kamera';

  @override
  String get strengthGentle => 'Kevyt';

  @override
  String get strengthBalanced => 'Tasapainoinen';

  @override
  String get strengthStrong => 'Voimakas';

  @override
  String get denoiseFast => 'Nopea';

  @override
  String get denoiseBalanced => 'Tasapainoinen';

  @override
  String get denoiseBest => 'Paras';

  @override
  String get denoiseMotion => 'Liikekompensoitu';

  @override
  String get deinterlaceAutomatic => 'Automaattinen';

  @override
  String get deinterlaceAlways => 'Aina';

  @override
  String get deinterlaceNever => 'Ei koskaan';

  @override
  String get edgesZoom => 'Lähennä';

  @override
  String get edgesFill => 'Täytä';

  @override
  String get edgesBlack => 'Jätä mustaksi';

  @override
  String get humOff => 'Pois';

  @override
  String get humAutomatic => 'Automaattinen';

  @override
  String get loudnessOff => 'Pois';

  @override
  String get loudnessMatch => 'Vakioi';

  @override
  String get loudnessEvenOut => 'Tasoita';

  @override
  String get heightOriginal => 'Alkuperäinen';

  @override
  String codecHardware(String codec) {
    return '$codec (laitteisto)';
  }

  @override
  String get speedFast => 'Nopea';

  @override
  String get speedBalanced => 'Tasapainoinen';

  @override
  String get speedSmallest => 'Pienin tiedosto';

  @override
  String get lookGroupWarm => 'Lämmin';

  @override
  String get lookGroupCool => 'Viileä';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Filmi';

  @override
  String get lookGroupBlackAndWhite => 'Mustavalkoinen';

  @override
  String get lookGroupCinematic => 'Elokuvallinen';

  @override
  String get lookGroupVivid => 'Eloisa';

  @override
  String get lookGroupCustom => 'Oma';

  @override
  String get lookNone => 'Ei mitään';

  @override
  String get lookGoldenHour => 'Kultainen tunti';

  @override
  String get lookSepia => 'Seepia';

  @override
  String get lookSunset => 'Auringonlasku';

  @override
  String get lookNordic => 'Pohjoinen';

  @override
  String get lookMoonlight => 'Kuunvalo';

  @override
  String get lookArctic => 'Arktinen';

  @override
  String get lookFaded => 'Haalistunut';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => '70-luku';

  @override
  String get lookInstant => 'Pikakuva';

  @override
  String get lookSlideFilm => 'Diafilmi';

  @override
  String get lookNegativeFilm => 'Negatiivifilmi';

  @override
  String get lookCrossProcessed => 'Cross-process';

  @override
  String get lookNeutral => 'Neutraali';

  @override
  String get lookHighContrast => 'Suuri kontrasti';

  @override
  String get lookSilvery => 'Hopeinen';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Iskevä';

  @override
  String get lookCustom => 'Oma LUT-tiedosto';

  @override
  String get progressAnalyzing => 'Analysoidaan kameran liikettä';

  @override
  String get progressMeasuringColors => 'Mitataan värejä';

  @override
  String get progressPreparing => 'Valmistellaan kuvia';

  @override
  String get progressEnhancing => 'Parannetaan';

  @override
  String get progressPreview => 'Muodostetaan esikatselua';

  @override
  String get progressUpscaling => 'Skaalataan';

  @override
  String get measuringMovie => 'Mitataan videota';

  @override
  String get renderingFirstPreview => 'Muodostetaan ensimmäistä esikatselua';

  @override
  String get loadingClip => 'Ladataan leikettä';

  @override
  String get renderingPreviewClip => 'Muodostetaan esikatseluleikettä';

  @override
  String get play => 'Toista';

  @override
  String get pause => 'Tauko';

  @override
  String get resume => 'Jatka';

  @override
  String get close => 'Sulje';

  @override
  String get original => 'Alkuperäinen';

  @override
  String get enhanced => 'Paranneltu';

  @override
  String playPreview(int seconds) {
    return 'Toista $seconds sekunnin esikatselu';
  }

  @override
  String get backToStillFrame => 'Takaisin pysäytyskuvaan';

  @override
  String get exportingWholeMovie => 'Viedään koko video';

  @override
  String exportingRange(String start, String end) {
    return 'Viedään $start–$end';
  }

  @override
  String get startHere => 'Aloita tästä';

  @override
  String get endHere => 'Lopeta tähän';

  @override
  String get exportWholeMovie => 'Vie koko video';

  @override
  String get exportQueue => 'Vientijono';

  @override
  String get exportQueueHelp =>
      'Viennit suoritetaan yksi kerrallaan ylhäältä alkaen. Muuta järjestystä vetämällä.';

  @override
  String get clearFinished => 'Poista valmiit';

  @override
  String queueFromInto(String source, String folder) {
    return '$source kansioon $folder';
  }

  @override
  String get cancelAndRemove => 'Peruuta ja poista';

  @override
  String get remove => 'Poista';

  @override
  String timeLeft(String time) {
    return '$time jäljellä';
  }

  @override
  String get queueStarting => 'Aloitetaan';

  @override
  String queueWaiting(int place, String duration) {
    return 'Odottaa, jonossa $place., videota $duration';
  }

  @override
  String get statusPaused => 'Keskeytetty';

  @override
  String get statusDone => 'Valmis';

  @override
  String get statusFailed => 'Epäonnistui';

  @override
  String exportingFile(String file) {
    return 'Viedään $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Viedään $file taustalla';
  }

  @override
  String pausedFile(String file) {
    return '$file keskeytetty';
  }

  @override
  String pausedFileBackground(String file) {
    return '$file keskeytetty taustalla';
  }

  @override
  String get openAnotherMeanwhile => 'Voit sillä välin avata toisen videon';

  @override
  String framesPerSecond(String rate) {
    return '$rate kuvaa sekunnissa';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jonossa vielä $count',
      one: 'Jonossa vielä 1',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Tallennettu $path';
  }

  @override
  String get revealInFinder => 'Näytä Finderissa';

  @override
  String get revealInExplorer => 'Näytä Resurssienhallinnassa';

  @override
  String get revealInFolder => 'Näytä kansiossa';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancerin versio $version on saatavilla.';
  }

  @override
  String get download => 'Lataa';

  @override
  String get fileTypeMovies => 'Videot';

  @override
  String get fileTypeLuts => '3D LUT -tiedostot';

  @override
  String errorExportFailed(String file) {
    return 'Tiedoston $file vienti epäonnistui.';
  }

  @override
  String errorOpen(String file) {
    return 'Tiedostoa $file ei voitu avata.';
  }

  @override
  String errorLut(String file) {
    return 'Tiedostoa $file ei voitu käyttää suotimena.';
  }

  @override
  String get errorMeasure => 'Valittua osaa ei voitu mitata.';

  @override
  String get errorPreviewClip => 'Esikatseluleikettä ei voitu muodostaa.';

  @override
  String get errorPreview => 'Esikatselua ei voitu muodostaa.';

  @override
  String get errorOverwriteOriginal =>
      'Valitse toinen nimi. Alkuperäistä videota ei koskaan korvata.';

  @override
  String errorQueueCollision(String file) {
    return 'Toinen jonossa oleva vienti kirjoittaa jo tiedostoon $file. Valitse toinen nimi.';
  }

  @override
  String get reasonDv => 'Tiedostossa on DV-videota.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Äänetön, $rate kuvaa sekunnissa, kuin filmiskannaus.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return '$rate kuvaa sekunnissa, kuin äänifilmi.';
  }

  @override
  String get reasonHeadSwitching =>
      'Alimmat rivit repeilevät kuin videonauhan päänvaihdossa.';

  @override
  String reasonSlowCamera(int rate) {
    return 'Pieni kuva, $rate kuvaa sekunnissa, kuin varhaisesta digikamerasta.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'Pieni kuva tallennettuna muodossa $codec, kuin varhaisesta digikamerasta.';
  }

  @override
  String get reasonTapeColorNoise =>
      'Värit ovat yhtä kohinaisia kuin analogisella videonauhalla.';

  @override
  String get reasonDvd => 'Tiedostossa on MPEG-2-videota, kuten DVD:llä.';

  @override
  String reasonSharp(int height) {
    return 'Terävä $height juovan kuva ilman merkkejä nauhasta.';
  }

  @override
  String get reasonStandardDefinition =>
      'SD-tarkkuuden kuva, joka on useimmiten peräisin VHS:ltä.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'SD-tarkkuuden kuva ilman merkkejä nauhasta, kuin DV.';

  @override
  String get durationUnderMinute => 'alle minuutti';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuntia',
      one: '1 tunti',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuuttia',
      one: '1 minuutti',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
