import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ha.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fi'),
    Locale('fr'),
    Locale('ha'),
    Locale('he'),
    Locale('hi'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('mr'),
    Locale('ms'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sv'),
    Locale('te'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @openMovie.
  ///
  /// In en, this message translates to:
  /// **'Open movie'**
  String get openMovie;

  /// Undoes the last change of the settings.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undoTooltip;

  /// Makes the last undone change of the settings again.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get redoTooltip;

  /// No description provided for @openAnotherMovie.
  ///
  /// In en, this message translates to:
  /// **'Open another movie'**
  String get openAnotherMovie;

  /// No description provided for @openAnotherMovieTooltip.
  ///
  /// In en, this message translates to:
  /// **'The export keeps running while you open and set up another movie'**
  String get openAnotherMovieTooltip;

  /// The size and frame rate of a movie in the top bar, for example 720 x 576, 25 frames per second.
  ///
  /// In en, this message translates to:
  /// **'{width} x {height}, {frameRate} frames per second'**
  String movieGeometry(int width, int height, String frameRate);

  /// No description provided for @addToExportQueue.
  ///
  /// In en, this message translates to:
  /// **'Add to export queue'**
  String get addToExportQueue;

  /// No description provided for @exportEnhancedMovie.
  ///
  /// In en, this message translates to:
  /// **'Export enhanced movie'**
  String get exportEnhancedMovie;

  /// Open Video Enhancer is the name of the application and is never translated.
  ///
  /// In en, this message translates to:
  /// **'About Open Video Enhancer'**
  String get aboutTooltip;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// The choice that follows the language of the operating system.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystemDefault;

  /// The suggested file name of an exported movie, without the extension. {name} is the name of the original file.
  ///
  /// In en, this message translates to:
  /// **'{name} enhanced'**
  String exportFileName(String name);

  /// {viewLicenses} is the label of the button that lists the licenses, as Flutter translates it.
  ///
  /// In en, this message translates to:
  /// **'Free and open source under the MIT license. The bundled tools keep their own licenses, listed under \"{viewLicenses}\".'**
  String aboutLegalese(String viewLicenses);

  /// No description provided for @aboutMadeBy.
  ///
  /// In en, this message translates to:
  /// **'Made by {author}'**
  String aboutMadeBy(String author);

  /// No description provided for @aboutWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get aboutWebsite;

  /// No description provided for @aboutSourceCode.
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get aboutSourceCode;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Drop a movie here'**
  String get welcomeTitle;

  /// No description provided for @welcomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Any video, from a film or VHS transfer to a phone recording, is cleaned up without losing the look of the medium.'**
  String get welcomeDescription;

  /// No description provided for @toolsTitle.
  ///
  /// In en, this message translates to:
  /// **'ffmpeg is needed'**
  String get toolsTitle;

  /// No description provided for @toolsBundledFailed.
  ///
  /// In en, this message translates to:
  /// **'The ffmpeg that comes with Open Video Enhancer could not start on this computer. You can install your own copy instead.'**
  String get toolsBundledFailed;

  /// No description provided for @toolsInstall.
  ///
  /// In en, this message translates to:
  /// **'Open Video Enhancer does its work with ffmpeg, a free and open source video tool. Install a build that includes libvidstab, for example from ffmpeg.org, and choose the folder it is in.'**
  String get toolsInstall;

  /// Terminal is the macOS app of that name.
  ///
  /// In en, this message translates to:
  /// **'Open Video Enhancer does its work with ffmpeg, a free and open source video tool. Install the full version with Homebrew by running this in Terminal:'**
  String get toolsInstallMacos;

  /// A formula is a package of the Homebrew package manager.
  ///
  /// In en, this message translates to:
  /// **'The plain ffmpeg formula works too, with a simpler stabilization.'**
  String get toolsPlainFormula;

  /// No description provided for @toolsCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get toolsCheckAgain;

  /// No description provided for @toolsChooseFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose the folder with ffmpeg'**
  String get toolsChooseFolder;

  /// The navigation entry that shows the open movie and its settings.
  ///
  /// In en, this message translates to:
  /// **'Enhance'**
  String get navEnhance;

  /// The navigation entry that shows the export queue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get navQueue;

  /// No description provided for @sectionCleanup.
  ///
  /// In en, this message translates to:
  /// **'Cleanup'**
  String get sectionCleanup;

  /// No description provided for @sectionStabilize.
  ///
  /// In en, this message translates to:
  /// **'Stabilize'**
  String get sectionStabilize;

  /// The settings that keep the character of the original medium, such as its grain and frame rate.
  ///
  /// In en, this message translates to:
  /// **'Character'**
  String get sectionCharacter;

  /// No description provided for @sectionDetail.
  ///
  /// In en, this message translates to:
  /// **'Detail'**
  String get sectionDetail;

  /// No description provided for @sectionColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get sectionColor;

  /// The settings about the borders and edges of the picture: cropping, trimming and deinterlacing.
  ///
  /// In en, this message translates to:
  /// **'Frame'**
  String get sectionFrame;

  /// No description provided for @sectionSound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get sectionSound;

  /// No description provided for @sectionExportFormat.
  ///
  /// In en, this message translates to:
  /// **'Export format'**
  String get sectionExportFormat;

  /// A filter that gives the picture a look, such as sepia or a film stock, as in photo apps.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get sectionFilter;

  /// No description provided for @noiseLabel.
  ///
  /// In en, this message translates to:
  /// **'Noise'**
  String get noiseLabel;

  /// No description provided for @noiseHelp.
  ///
  /// In en, this message translates to:
  /// **'Removes noise that changes from frame to frame.'**
  String get noiseHelp;

  /// No description provided for @noiseMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Noise method'**
  String get noiseMethodLabel;

  /// Fast, Balanced, Best and Motion compensated are the choices denoiseFast, denoiseBalanced, denoiseBest and denoiseMotion and must be spelled as they are.
  ///
  /// In en, this message translates to:
  /// **'Fast smooths every frame toward the one before. Balanced only averages pixels that stay still. Best adds a slower pass that finds similar spots inside each frame. Motion compensated follows the movement from frame to frame, so it removes much more grain without smearing.'**
  String get noiseMethodHelp;

  /// No description provided for @motionUnavailableNote.
  ///
  /// In en, this message translates to:
  /// **'Motion compensated noise removal needs the VapourSynth that comes with the app, which on macOS needs macOS 15 or newer. Best is used in its place.'**
  String get motionUnavailableNote;

  /// No description provided for @colorNoiseLabel.
  ///
  /// In en, this message translates to:
  /// **'Color noise'**
  String get colorNoiseLabel;

  /// No description provided for @colorNoiseHelp.
  ///
  /// In en, this message translates to:
  /// **'Smooths colored speckles and smear without touching brightness detail.'**
  String get colorNoiseHelp;

  /// No description provided for @compressionBlocksLabel.
  ///
  /// In en, this message translates to:
  /// **'Compression blocks'**
  String get compressionBlocksLabel;

  /// No description provided for @compressionBlocksHelp.
  ///
  /// In en, this message translates to:
  /// **'Softens the block edges left by a low bitrate transfer.'**
  String get compressionBlocksHelp;

  /// No description provided for @dustLabel.
  ///
  /// In en, this message translates to:
  /// **'Dust and scratches'**
  String get dustLabel;

  /// No description provided for @dustHelp.
  ///
  /// In en, this message translates to:
  /// **'Repairs specks that appear on a single frame only. Can also remove small details that move quickly.'**
  String get dustHelp;

  /// No description provided for @flickerLabel.
  ///
  /// In en, this message translates to:
  /// **'Flicker'**
  String get flickerLabel;

  /// No description provided for @flickerHelp.
  ///
  /// In en, this message translates to:
  /// **'Evens out brightness that pumps from frame to frame.'**
  String get flickerHelp;

  /// No description provided for @flickerDetail.
  ///
  /// In en, this message translates to:
  /// **'Even out brightness'**
  String get flickerDetail;

  /// No description provided for @steadinessLabel.
  ///
  /// In en, this message translates to:
  /// **'Steadiness'**
  String get steadinessLabel;

  /// No description provided for @steadinessHelp.
  ///
  /// In en, this message translates to:
  /// **'Smooths out a shaky camera, which also helps noise removal.'**
  String get steadinessHelp;

  /// No description provided for @movingEdgesLabel.
  ///
  /// In en, this message translates to:
  /// **'Moving edges'**
  String get movingEdgesLabel;

  /// Zoom in, Fill in and Leave black are the choices edgesZoom, edgesFill and edgesBlack.
  ///
  /// In en, this message translates to:
  /// **'Zoom in hides the edges that the steadied picture moves away from. Fill in repeats the picture there and leave black shows them.'**
  String get movingEdgesHelp;

  /// No description provided for @deshakeNote.
  ///
  /// In en, this message translates to:
  /// **'Simpler stabilization is in use. Use an ffmpeg with libvidstab, such as ffmpeg-full from Homebrew, for the steadier two pass method.'**
  String get deshakeNote;

  /// No description provided for @keepTextureLabel.
  ///
  /// In en, this message translates to:
  /// **'Keep texture'**
  String get keepTextureLabel;

  /// No description provided for @keepTextureHelp.
  ///
  /// In en, this message translates to:
  /// **'Mixes part of the original grain and noise back in so that the picture does not turn waxy.'**
  String get keepTextureHelp;

  /// No description provided for @addGrainLabel.
  ///
  /// In en, this message translates to:
  /// **'Add grain'**
  String get addGrainLabel;

  /// No description provided for @addGrainHelp.
  ///
  /// In en, this message translates to:
  /// **'Lays fine film-like grain over the finished picture.'**
  String get addGrainHelp;

  /// No description provided for @cadenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Original cadence'**
  String get cadenceLabel;

  /// No description provided for @cadenceHelp.
  ///
  /// In en, this message translates to:
  /// **'Drops repeated frames so that motion runs at the frame rate the movie was recorded with.'**
  String get cadenceHelp;

  /// No description provided for @cadenceNone.
  ///
  /// In en, this message translates to:
  /// **'No repeated frames found'**
  String get cadenceNone;

  /// How often a frame repeats the one before, for example one in 5 frames.
  ///
  /// In en, this message translates to:
  /// **'{cycle, plural, one{One in {cycle} frame is a repeat} other{One in {cycle} frames is a repeat}}'**
  String cadenceFound(int cycle);

  /// No description provided for @recordedAtLabel.
  ///
  /// In en, this message translates to:
  /// **'Recorded at'**
  String get recordedAtLabel;

  /// No description provided for @recordedAtHelp.
  ///
  /// In en, this message translates to:
  /// **'The frame rate the film was shot at, often 16 or 18 for 8 mm. A film scanned at a higher frame rate plays too fast; this brings the picture and the sound back to the speed they were recorded at.'**
  String get recordedAtHelp;

  /// A frame rate that a film was shot at, for example 18 frames per second.
  ///
  /// In en, this message translates to:
  /// **'{rate} frames per second'**
  String recordedAtRate(int rate);

  /// No description provided for @heightLabel.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get heightLabel;

  /// No description provided for @heightHelp.
  ///
  /// In en, this message translates to:
  /// **'The height of the exported movie. The width follows from the shape of the picture.'**
  String get heightHelp;

  /// No description provided for @learnedUpscalingLabel.
  ///
  /// In en, this message translates to:
  /// **'Learned upscaling'**
  String get learnedUpscalingLabel;

  /// No description provided for @learnedUpscalingHelp.
  ///
  /// In en, this message translates to:
  /// **'A neural network redraws fine detail such as eyes, hair and edges while the picture is enlarged, mixed with the ordinary enlargement by this amount. It is slow, about four times as long as the movie plays or longer. Best around 50.'**
  String get learnedUpscalingHelp;

  /// No description provided for @upscalingNoGpuNote.
  ///
  /// In en, this message translates to:
  /// **'Learned upscaling could not run on the graphics processor of this computer, so the ordinary enlargement is used.'**
  String get upscalingNoGpuNote;

  /// No description provided for @upscalingMissingNote.
  ///
  /// In en, this message translates to:
  /// **'Learned upscaling needs the Real-ESRGAN that comes with the app, so the ordinary enlargement is used.'**
  String get upscalingMissingNote;

  /// No description provided for @upscalingNoEnlargementNote.
  ///
  /// In en, this message translates to:
  /// **'The chosen height does not enlarge the picture, so learned upscaling does nothing. Choose a larger height.'**
  String get upscalingNoEnlargementNote;

  /// No description provided for @upscalingEstimateWhole.
  ///
  /// In en, this message translates to:
  /// **'Takes about {duration} for the whole movie, {frames} frames at about {rate} frames per second.'**
  String upscalingEstimateWhole(String duration, String frames, String rate);

  /// No description provided for @upscalingEstimatePart.
  ///
  /// In en, this message translates to:
  /// **'Takes about {duration} for the selected part, {frames} frames at about {rate} frames per second.'**
  String upscalingEstimatePart(String duration, String frames, String rate);

  /// No description provided for @clarityLabel.
  ///
  /// In en, this message translates to:
  /// **'Clarity'**
  String get clarityLabel;

  /// No description provided for @clarityHelp.
  ///
  /// In en, this message translates to:
  /// **'Raises contrast between neighboring areas.'**
  String get clarityHelp;

  /// No description provided for @sharpenLabel.
  ///
  /// In en, this message translates to:
  /// **'Sharpen'**
  String get sharpenLabel;

  /// No description provided for @sharpenHelp.
  ///
  /// In en, this message translates to:
  /// **'Sharpens fine edges after scaling.'**
  String get sharpenHelp;

  /// No description provided for @restoreColorsLabel.
  ///
  /// In en, this message translates to:
  /// **'Restore colors'**
  String get restoreColorsLabel;

  /// No description provided for @restoreColorsHelp.
  ///
  /// In en, this message translates to:
  /// **'Measures every shot and removes its color cast and restores its range of tones, for faded or tinted film.'**
  String get restoreColorsHelp;

  /// No description provided for @whiteBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'White balance'**
  String get whiteBalanceLabel;

  /// No description provided for @whiteBalanceHelp.
  ///
  /// In en, this message translates to:
  /// **'Pulls a color cast toward neutral, scene by scene.'**
  String get whiteBalanceHelp;

  /// No description provided for @levelsLabel.
  ///
  /// In en, this message translates to:
  /// **'Levels'**
  String get levelsLabel;

  /// No description provided for @levelsHelp.
  ///
  /// In en, this message translates to:
  /// **'Stretches faded blacks and whites back out.'**
  String get levelsHelp;

  /// No description provided for @warmthLabel.
  ///
  /// In en, this message translates to:
  /// **'Warmth'**
  String get warmthLabel;

  /// No description provided for @brightnessLabel.
  ///
  /// In en, this message translates to:
  /// **'Brightness'**
  String get brightnessLabel;

  /// No description provided for @contrastLabel.
  ///
  /// In en, this message translates to:
  /// **'Contrast'**
  String get contrastLabel;

  /// No description provided for @saturationLabel.
  ///
  /// In en, this message translates to:
  /// **'Saturation'**
  String get saturationLabel;

  /// No description provided for @midtonesLabel.
  ///
  /// In en, this message translates to:
  /// **'Midtones'**
  String get midtonesLabel;

  /// No description provided for @midtonesHelp.
  ///
  /// In en, this message translates to:
  /// **'Lifts or lowers the middle of the brightness range.'**
  String get midtonesHelp;

  /// No description provided for @blackBordersLabel.
  ///
  /// In en, this message translates to:
  /// **'Black borders'**
  String get blackBordersLabel;

  /// No description provided for @blackBordersHelp.
  ///
  /// In en, this message translates to:
  /// **'Crops to the area that holds the picture.'**
  String get blackBordersHelp;

  /// No description provided for @blackBordersNone.
  ///
  /// In en, this message translates to:
  /// **'No borders found'**
  String get blackBordersNone;

  /// No description provided for @blackBordersFound.
  ///
  /// In en, this message translates to:
  /// **'Picture is {width} x {height}'**
  String blackBordersFound(int width, int height);

  /// No description provided for @rotateLabel.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get rotateLabel;

  /// No description provided for @rotateHelp.
  ///
  /// In en, this message translates to:
  /// **'Turns a picture that was filmed or scanned the wrong way round. Black borders and trims follow the turned picture.'**
  String get rotateHelp;

  /// No description provided for @rotateNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get rotateNone;

  /// No description provided for @rotateClockwise.
  ///
  /// In en, this message translates to:
  /// **'90° clockwise'**
  String get rotateClockwise;

  /// No description provided for @rotateUpsideDown.
  ///
  /// In en, this message translates to:
  /// **'180°'**
  String get rotateUpsideDown;

  /// No description provided for @rotateCounterclockwise.
  ///
  /// In en, this message translates to:
  /// **'90° counterclockwise'**
  String get rotateCounterclockwise;

  /// No description provided for @mirrorLabel.
  ///
  /// In en, this message translates to:
  /// **'Mirror'**
  String get mirrorLabel;

  /// No description provided for @mirrorHelp.
  ///
  /// In en, this message translates to:
  /// **'Flips the picture from left to right, for a film that was scanned from the wrong side.'**
  String get mirrorHelp;

  /// No description provided for @mirrorDetail.
  ///
  /// In en, this message translates to:
  /// **'Flip left and right'**
  String get mirrorDetail;

  /// No description provided for @aspectLabel.
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get aspectLabel;

  /// The shape of the picture as width to height, with the choices As stored, 4:3 and 16:9.
  ///
  /// In en, this message translates to:
  /// **'The shape the whole frame is shown in. Change it when people look too thin or too wide, as on widescreen DV and DVD that is marked as 4:3.'**
  String get aspectHelp;

  /// Keeps the shape or the frame rate the movie is stored with.
  ///
  /// In en, this message translates to:
  /// **'As stored'**
  String get asStored;

  /// No description provided for @trimTopLabel.
  ///
  /// In en, this message translates to:
  /// **'Trim top'**
  String get trimTopLabel;

  /// No description provided for @trimBottomLabel.
  ///
  /// In en, this message translates to:
  /// **'Trim bottom'**
  String get trimBottomLabel;

  /// No description provided for @trimBottomHelp.
  ///
  /// In en, this message translates to:
  /// **'Hides the flickering line at the bottom of a tape or the edge of the next film frame.'**
  String get trimBottomHelp;

  /// No description provided for @trimLeftLabel.
  ///
  /// In en, this message translates to:
  /// **'Trim left'**
  String get trimLeftLabel;

  /// No description provided for @trimRightLabel.
  ///
  /// In en, this message translates to:
  /// **'Trim right'**
  String get trimRightLabel;

  /// No description provided for @deinterlaceLabel.
  ///
  /// In en, this message translates to:
  /// **'Deinterlace'**
  String get deinterlaceLabel;

  /// No description provided for @deinterlaceHelp.
  ///
  /// In en, this message translates to:
  /// **'Turns the two fields of interlaced video into whole frames, which keeps the fluid motion of video.'**
  String get deinterlaceHelp;

  /// No description provided for @deinterlaceAutomaticOn.
  ///
  /// In en, this message translates to:
  /// **'Automatic (on)'**
  String get deinterlaceAutomaticOn;

  /// No description provided for @deinterlaceAutomaticOff.
  ///
  /// In en, this message translates to:
  /// **'Automatic (off)'**
  String get deinterlaceAutomaticOff;

  /// The video format of the exported file, such as H.264 or ProRes.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get formatLabel;

  /// No description provided for @qualityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get qualityLabel;

  /// No description provided for @qualityHelp.
  ///
  /// In en, this message translates to:
  /// **'Higher quality keeps more grain and makes larger files.'**
  String get qualityHelp;

  /// How much time the encoder spends to make the file smaller.
  ///
  /// In en, this message translates to:
  /// **'Encoding'**
  String get encodingLabel;

  /// No description provided for @filterLabel.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filterLabel;

  /// No description provided for @filterHelp.
  ///
  /// In en, this message translates to:
  /// **'Gives the finished picture a look. It is applied after every other setting and shows in the preview.'**
  String get filterHelp;

  /// No description provided for @filterStrengthLabel.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get filterStrengthLabel;

  /// No description provided for @filterStrengthHelp.
  ///
  /// In en, this message translates to:
  /// **'How strongly the filter is applied.'**
  String get filterStrengthHelp;

  /// No description provided for @lutNoFile.
  ///
  /// In en, this message translates to:
  /// **'No file chosen.'**
  String get lutNoFile;

  /// No description provided for @lutChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get lutChooseFile;

  /// No description provided for @lutChangeFile.
  ///
  /// In en, this message translates to:
  /// **'Change file'**
  String get lutChangeFile;

  /// No description provided for @soundNone.
  ///
  /// In en, this message translates to:
  /// **'This movie has no sound, so there is nothing to clean.'**
  String get soundNone;

  /// No description provided for @channelsLabel.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get channelsLabel;

  /// No description provided for @channelsHelp.
  ///
  /// In en, this message translates to:
  /// **'Uses one channel on both sides when the other is silent, hums or crackles, or mixes both into one.'**
  String get channelsHelp;

  /// No description provided for @channelsAsRecorded.
  ///
  /// In en, this message translates to:
  /// **'As recorded'**
  String get channelsAsRecorded;

  /// No description provided for @channelsLeft.
  ///
  /// In en, this message translates to:
  /// **'Left only'**
  String get channelsLeft;

  /// No description provided for @channelsRight.
  ///
  /// In en, this message translates to:
  /// **'Right only'**
  String get channelsRight;

  /// No description provided for @channelsMix.
  ///
  /// In en, this message translates to:
  /// **'Mix both'**
  String get channelsMix;

  /// No description provided for @rumbleLabel.
  ///
  /// In en, this message translates to:
  /// **'Rumble'**
  String get rumbleLabel;

  /// No description provided for @rumbleHelp.
  ///
  /// In en, this message translates to:
  /// **'Removes deep rumble from wind, handling and motors.'**
  String get rumbleHelp;

  /// No description provided for @rumbleDetail.
  ///
  /// In en, this message translates to:
  /// **'Remove rumble'**
  String get rumbleDetail;

  /// No description provided for @humLabel.
  ///
  /// In en, this message translates to:
  /// **'Mains hum'**
  String get humLabel;

  /// Automatic is the choice humAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Removes the hum of the power grid and its overtones. Automatic listens for 50 Hz or 60 Hz hum in the pauses.'**
  String get humHelp;

  /// No description provided for @hissLabel.
  ///
  /// In en, this message translates to:
  /// **'Hiss'**
  String get hissLabel;

  /// No description provided for @hissHelp.
  ///
  /// In en, this message translates to:
  /// **'Reduces the steady hiss of the tape, as heard in its quietest stretch. High amounts can make voices sound thin.'**
  String get hissHelp;

  /// No description provided for @whistleLabel.
  ///
  /// In en, this message translates to:
  /// **'Line whistle'**
  String get whistleLabel;

  /// No description provided for @whistleHelp.
  ///
  /// In en, this message translates to:
  /// **'Removes the high whistle that the picture lines of a video camera or television leak into the sound.'**
  String get whistleHelp;

  /// No description provided for @whistleDetail.
  ///
  /// In en, this message translates to:
  /// **'Remove the whistle'**
  String get whistleDetail;

  /// No description provided for @whistleDetailFrequency.
  ///
  /// In en, this message translates to:
  /// **'Remove the {frequency} Hz whistle'**
  String whistleDetailFrequency(String frequency);

  /// No description provided for @pausesLabel.
  ///
  /// In en, this message translates to:
  /// **'Pauses'**
  String get pausesLabel;

  /// No description provided for @pausesHelp.
  ///
  /// In en, this message translates to:
  /// **'Lowers the noise that remains between words and sounds.'**
  String get pausesHelp;

  /// No description provided for @pausesDetail.
  ///
  /// In en, this message translates to:
  /// **'Quiet the pauses'**
  String get pausesDetail;

  /// No description provided for @loudnessLabel.
  ///
  /// In en, this message translates to:
  /// **'Loudness'**
  String get loudnessLabel;

  /// Match and Even out are the choices loudnessMatch and loudnessEvenOut.
  ///
  /// In en, this message translates to:
  /// **'Match brings the movie to a common volume with one fixed gain and keeps the difference between quiet and loud parts. Even out also lifts quiet parts and lowers loud ones.'**
  String get loudnessHelp;

  /// No description provided for @soundMeasuring.
  ///
  /// In en, this message translates to:
  /// **'Measuring the noise and hum of the sound.'**
  String get soundMeasuring;

  /// No description provided for @soundMeasuredNoHum.
  ///
  /// In en, this message translates to:
  /// **'Noise floor {floor} dB, no hum found.'**
  String soundMeasuredNoHum(int floor);

  /// No description provided for @soundMeasuredHum.
  ///
  /// In en, this message translates to:
  /// **'Noise floor {floor} dB, {frequency} Hz hum found.'**
  String soundMeasuredHum(int floor, int frequency);

  /// No description provided for @soundNotMeasured.
  ///
  /// In en, this message translates to:
  /// **'The sound could not be measured, so hiss reduction assumes a noise floor of {floor} dB.'**
  String soundNotMeasured(int floor);

  /// No description provided for @presets.
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get presets;

  /// The heading above the choice of how strongly a preset enhances: gentle, balanced or strong.
  ///
  /// In en, this message translates to:
  /// **'Enhancement'**
  String get enhancement;

  /// No description provided for @choosePreset.
  ///
  /// In en, this message translates to:
  /// **'Choose a preset'**
  String get choosePreset;

  /// No description provided for @presetSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get presetSuggested;

  /// No description provided for @presetSuggestedFor.
  ///
  /// In en, this message translates to:
  /// **'Suggested for this movie. {reason}'**
  String presetSuggestedFor(String reason);

  /// No description provided for @adjustedByHand.
  ///
  /// In en, this message translates to:
  /// **'Adjusted by hand'**
  String get adjustedByHand;

  /// No description provided for @withFilter.
  ///
  /// In en, this message translates to:
  /// **'With a filter'**
  String get withFilter;

  /// No description provided for @backToPreset.
  ///
  /// In en, this message translates to:
  /// **'Back to preset'**
  String get backToPreset;

  /// No description provided for @savePreset.
  ///
  /// In en, this message translates to:
  /// **'Save preset'**
  String get savePreset;

  /// No description provided for @deletePreset.
  ///
  /// In en, this message translates to:
  /// **'Delete preset'**
  String get deletePreset;

  /// No description provided for @deletePresetQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete the preset \"{name}\"?'**
  String deletePresetQuestion(String name);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @overwrite.
  ///
  /// In en, this message translates to:
  /// **'Overwrite'**
  String get overwrite;

  /// No description provided for @presetName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get presetName;

  /// No description provided for @presetBuiltInError.
  ///
  /// In en, this message translates to:
  /// **'Built-in presets can not be overwritten.'**
  String get presetBuiltInError;

  /// No description provided for @presetOverwrites.
  ///
  /// In en, this message translates to:
  /// **'Overwrites your preset \"{name}\".'**
  String presetOverwrites(String name);

  /// No description provided for @mediumFilm.
  ///
  /// In en, this message translates to:
  /// **'8 mm film'**
  String get mediumFilm;

  /// No description provided for @mediumFilm16.
  ///
  /// In en, this message translates to:
  /// **'16 mm film'**
  String get mediumFilm16;

  /// No description provided for @mediumVideo8.
  ///
  /// In en, this message translates to:
  /// **'Video8 and Hi8'**
  String get mediumVideo8;

  /// No description provided for @mediumDigitalCamera.
  ///
  /// In en, this message translates to:
  /// **'Early digital camera'**
  String get mediumDigitalCamera;

  /// No description provided for @mediumRecent.
  ///
  /// In en, this message translates to:
  /// **'Phone or recent camera'**
  String get mediumRecent;

  /// No description provided for @strengthGentle.
  ///
  /// In en, this message translates to:
  /// **'Gentle'**
  String get strengthGentle;

  /// No description provided for @strengthBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get strengthBalanced;

  /// No description provided for @strengthStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get strengthStrong;

  /// No description provided for @denoiseFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get denoiseFast;

  /// No description provided for @denoiseBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get denoiseBalanced;

  /// No description provided for @denoiseBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get denoiseBest;

  /// No description provided for @denoiseMotion.
  ///
  /// In en, this message translates to:
  /// **'Motion compensated'**
  String get denoiseMotion;

  /// No description provided for @deinterlaceAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get deinterlaceAutomatic;

  /// No description provided for @deinterlaceAlways.
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get deinterlaceAlways;

  /// No description provided for @deinterlaceNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get deinterlaceNever;

  /// No description provided for @edgesZoom.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get edgesZoom;

  /// No description provided for @edgesFill.
  ///
  /// In en, this message translates to:
  /// **'Fill in'**
  String get edgesFill;

  /// No description provided for @edgesBlack.
  ///
  /// In en, this message translates to:
  /// **'Leave black'**
  String get edgesBlack;

  /// No description provided for @humOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get humOff;

  /// No description provided for @humAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get humAutomatic;

  /// No description provided for @loudnessOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get loudnessOff;

  /// No description provided for @loudnessMatch.
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get loudnessMatch;

  /// No description provided for @loudnessEvenOut.
  ///
  /// In en, this message translates to:
  /// **'Even out'**
  String get loudnessEvenOut;

  /// Keeps the height of the original movie.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get heightOriginal;

  /// A video format encoded by the graphics processor, for example H.264 (hardware).
  ///
  /// In en, this message translates to:
  /// **'{codec} (hardware)'**
  String codecHardware(String codec);

  /// No description provided for @speedFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get speedFast;

  /// No description provided for @speedBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get speedBalanced;

  /// No description provided for @speedSmallest.
  ///
  /// In en, this message translates to:
  /// **'Smallest file'**
  String get speedSmallest;

  /// No description provided for @lookGroupWarm.
  ///
  /// In en, this message translates to:
  /// **'Warm'**
  String get lookGroupWarm;

  /// No description provided for @lookGroupCool.
  ///
  /// In en, this message translates to:
  /// **'Cool'**
  String get lookGroupCool;

  /// No description provided for @lookGroupVintage.
  ///
  /// In en, this message translates to:
  /// **'Vintage'**
  String get lookGroupVintage;

  /// No description provided for @lookGroupFilm.
  ///
  /// In en, this message translates to:
  /// **'Film'**
  String get lookGroupFilm;

  /// No description provided for @lookGroupBlackAndWhite.
  ///
  /// In en, this message translates to:
  /// **'Black and white'**
  String get lookGroupBlackAndWhite;

  /// No description provided for @lookGroupCinematic.
  ///
  /// In en, this message translates to:
  /// **'Cinematic'**
  String get lookGroupCinematic;

  /// No description provided for @lookGroupVivid.
  ///
  /// In en, this message translates to:
  /// **'Vivid'**
  String get lookGroupVivid;

  /// No description provided for @lookGroupCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get lookGroupCustom;

  /// No description provided for @lookNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get lookNone;

  /// No description provided for @lookGoldenHour.
  ///
  /// In en, this message translates to:
  /// **'Golden hour'**
  String get lookGoldenHour;

  /// No description provided for @lookSepia.
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get lookSepia;

  /// No description provided for @lookSunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get lookSunset;

  /// No description provided for @lookNordic.
  ///
  /// In en, this message translates to:
  /// **'Nordic'**
  String get lookNordic;

  /// No description provided for @lookMoonlight.
  ///
  /// In en, this message translates to:
  /// **'Moonlight'**
  String get lookMoonlight;

  /// No description provided for @lookArctic.
  ///
  /// In en, this message translates to:
  /// **'Arctic'**
  String get lookArctic;

  /// No description provided for @lookFaded.
  ///
  /// In en, this message translates to:
  /// **'Faded'**
  String get lookFaded;

  /// No description provided for @lookSuper8.
  ///
  /// In en, this message translates to:
  /// **'Super 8'**
  String get lookSuper8;

  /// No description provided for @lookSeventies.
  ///
  /// In en, this message translates to:
  /// **'Seventies'**
  String get lookSeventies;

  /// No description provided for @lookInstant.
  ///
  /// In en, this message translates to:
  /// **'Instant photo'**
  String get lookInstant;

  /// No description provided for @lookSlideFilm.
  ///
  /// In en, this message translates to:
  /// **'Slide film'**
  String get lookSlideFilm;

  /// No description provided for @lookNegativeFilm.
  ///
  /// In en, this message translates to:
  /// **'Negative film'**
  String get lookNegativeFilm;

  /// No description provided for @lookCrossProcessed.
  ///
  /// In en, this message translates to:
  /// **'Cross-processed'**
  String get lookCrossProcessed;

  /// A plain black and white filter.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get lookNeutral;

  /// A black and white filter with high contrast.
  ///
  /// In en, this message translates to:
  /// **'High contrast'**
  String get lookHighContrast;

  /// No description provided for @lookSilvery.
  ///
  /// In en, this message translates to:
  /// **'Silvery'**
  String get lookSilvery;

  /// No description provided for @lookNoir.
  ///
  /// In en, this message translates to:
  /// **'Noir'**
  String get lookNoir;

  /// No description provided for @lookTealOrange.
  ///
  /// In en, this message translates to:
  /// **'Teal and orange'**
  String get lookTealOrange;

  /// No description provided for @lookBleachBypass.
  ///
  /// In en, this message translates to:
  /// **'Bleach bypass'**
  String get lookBleachBypass;

  /// No description provided for @lookPunchy.
  ///
  /// In en, this message translates to:
  /// **'Punchy'**
  String get lookPunchy;

  /// No description provided for @lookCustom.
  ///
  /// In en, this message translates to:
  /// **'Your own LUT file'**
  String get lookCustom;

  /// No description provided for @progressAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing camera motion'**
  String get progressAnalyzing;

  /// No description provided for @progressMeasuringColors.
  ///
  /// In en, this message translates to:
  /// **'Measuring the colors'**
  String get progressMeasuringColors;

  /// No description provided for @progressPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing the frames'**
  String get progressPreparing;

  /// No description provided for @progressEnhancing.
  ///
  /// In en, this message translates to:
  /// **'Enhancing'**
  String get progressEnhancing;

  /// No description provided for @progressPreview.
  ///
  /// In en, this message translates to:
  /// **'Rendering the preview'**
  String get progressPreview;

  /// No description provided for @progressUpscaling.
  ///
  /// In en, this message translates to:
  /// **'Upscaling'**
  String get progressUpscaling;

  /// No description provided for @measuringMovie.
  ///
  /// In en, this message translates to:
  /// **'Measuring the movie'**
  String get measuringMovie;

  /// No description provided for @renderingFirstPreview.
  ///
  /// In en, this message translates to:
  /// **'Rendering the first preview'**
  String get renderingFirstPreview;

  /// No description provided for @loadingClip.
  ///
  /// In en, this message translates to:
  /// **'Loading the clip'**
  String get loadingClip;

  /// No description provided for @renderingPreviewClip.
  ///
  /// In en, this message translates to:
  /// **'Rendering the preview clip'**
  String get renderingPreviewClip;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Label on the original half of the before and after comparison.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get original;

  /// Label on the enhanced half of the before and after comparison.
  ///
  /// In en, this message translates to:
  /// **'Enhanced'**
  String get enhanced;

  /// No description provided for @playPreview.
  ///
  /// In en, this message translates to:
  /// **'Play {seconds} second preview'**
  String playPreview(int seconds);

  /// No description provided for @backToStillFrame.
  ///
  /// In en, this message translates to:
  /// **'Back to still frame'**
  String get backToStillFrame;

  /// No description provided for @exportingWholeMovie.
  ///
  /// In en, this message translates to:
  /// **'Exporting the whole movie'**
  String get exportingWholeMovie;

  /// The part of the movie that is exported, from one time to another, such as 1:05 to 2:30.
  ///
  /// In en, this message translates to:
  /// **'Exporting {start} to {end}'**
  String exportingRange(String start, String end);

  /// No description provided for @startHere.
  ///
  /// In en, this message translates to:
  /// **'Start here'**
  String get startHere;

  /// No description provided for @endHere.
  ///
  /// In en, this message translates to:
  /// **'End here'**
  String get endHere;

  /// No description provided for @exportWholeMovie.
  ///
  /// In en, this message translates to:
  /// **'Export the whole movie'**
  String get exportWholeMovie;

  /// No description provided for @exportQueue.
  ///
  /// In en, this message translates to:
  /// **'Export queue'**
  String get exportQueue;

  /// No description provided for @exportQueueHelp.
  ///
  /// In en, this message translates to:
  /// **'Exports run one at a time from the top. Drag them to change the order.'**
  String get exportQueueHelp;

  /// No description provided for @clearFinished.
  ///
  /// In en, this message translates to:
  /// **'Clear finished'**
  String get clearFinished;

  /// Where an export in the queue comes from and the folder it is written to.
  ///
  /// In en, this message translates to:
  /// **'From {source} into {folder}'**
  String queueFromInto(String source, String folder);

  /// No description provided for @cancelAndRemove.
  ///
  /// In en, this message translates to:
  /// **'Cancel and remove'**
  String get cancelAndRemove;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @timeLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} left'**
  String timeLeft(String time);

  /// No description provided for @queueStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting'**
  String get queueStarting;

  /// No description provided for @queueWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting, number {place} in line, {duration} of movie'**
  String queueWaiting(int place, String duration);

  /// No description provided for @statusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get statusPaused;

  /// No description provided for @statusDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get statusDone;

  /// No description provided for @statusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get statusFailed;

  /// No description provided for @exportingFile.
  ///
  /// In en, this message translates to:
  /// **'Exporting {file}'**
  String exportingFile(String file);

  /// No description provided for @exportingFileBackground.
  ///
  /// In en, this message translates to:
  /// **'Exporting {file} in the background'**
  String exportingFileBackground(String file);

  /// No description provided for @pausedFile.
  ///
  /// In en, this message translates to:
  /// **'Paused {file}'**
  String pausedFile(String file);

  /// No description provided for @pausedFileBackground.
  ///
  /// In en, this message translates to:
  /// **'Paused {file} in the background'**
  String pausedFileBackground(String file);

  /// No description provided for @openAnotherMeanwhile.
  ///
  /// In en, this message translates to:
  /// **'You can open another movie meanwhile'**
  String get openAnotherMeanwhile;

  /// No description provided for @framesPerSecond.
  ///
  /// In en, this message translates to:
  /// **'{rate} frames per second'**
  String framesPerSecond(String rate);

  /// No description provided for @moreInQueue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 more in the queue} other{{count} more in the queue}}'**
  String moreInQueue(int count);

  /// No description provided for @savedFile.
  ///
  /// In en, this message translates to:
  /// **'Saved {path}'**
  String savedFile(String path);

  /// Finder is the file manager of macOS. Use the wording macOS uses in this language.
  ///
  /// In en, this message translates to:
  /// **'Show in Finder'**
  String get revealInFinder;

  /// Explorer is the file manager of Windows. Use the name Windows gives it in this language.
  ///
  /// In en, this message translates to:
  /// **'Show in Explorer'**
  String get revealInExplorer;

  /// No description provided for @revealInFolder.
  ///
  /// In en, this message translates to:
  /// **'Show in folder'**
  String get revealInFolder;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Version {version} of Open Video Enhancer is available.'**
  String updateAvailable(String version);

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @fileTypeMovies.
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get fileTypeMovies;

  /// No description provided for @fileTypeLuts.
  ///
  /// In en, this message translates to:
  /// **'3D LUTs'**
  String get fileTypeLuts;

  /// No description provided for @errorExportFailed.
  ///
  /// In en, this message translates to:
  /// **'The export of {file} failed.'**
  String errorExportFailed(String file);

  /// No description provided for @errorOpen.
  ///
  /// In en, this message translates to:
  /// **'Could not open {file}.'**
  String errorOpen(String file);

  /// No description provided for @errorLut.
  ///
  /// In en, this message translates to:
  /// **'Could not use {file} as a filter.'**
  String errorLut(String file);

  /// No description provided for @errorMeasure.
  ///
  /// In en, this message translates to:
  /// **'Could not measure the selected part.'**
  String get errorMeasure;

  /// No description provided for @errorPreviewClip.
  ///
  /// In en, this message translates to:
  /// **'Could not render the preview clip.'**
  String get errorPreviewClip;

  /// No description provided for @errorPreview.
  ///
  /// In en, this message translates to:
  /// **'Could not render the preview.'**
  String get errorPreview;

  /// No description provided for @errorOverwriteOriginal.
  ///
  /// In en, this message translates to:
  /// **'Choose another name. The original movie is never overwritten.'**
  String get errorOverwriteOriginal;

  /// No description provided for @errorQueueCollision.
  ///
  /// In en, this message translates to:
  /// **'Another export in the queue already writes to {file}. Choose another name.'**
  String errorQueueCollision(String file);

  /// No description provided for @reasonDv.
  ///
  /// In en, this message translates to:
  /// **'The file holds DV video.'**
  String get reasonDv;

  /// No description provided for @reasonSilentFilm.
  ///
  /// In en, this message translates to:
  /// **'Silent at {rate} frames per second, like a film scan.'**
  String reasonSilentFilm(int rate);

  /// No description provided for @reasonSoundFilm.
  ///
  /// In en, this message translates to:
  /// **'Runs at {rate} frames per second, like sound film.'**
  String reasonSoundFilm(int rate);

  /// No description provided for @reasonHeadSwitching.
  ///
  /// In en, this message translates to:
  /// **'The bottom rows tear like the head switching of a video tape.'**
  String get reasonHeadSwitching;

  /// No description provided for @reasonSlowCamera.
  ///
  /// In en, this message translates to:
  /// **'A small picture at {rate} frames per second, like an early digital camera.'**
  String reasonSlowCamera(int rate);

  /// No description provided for @reasonCameraCodec.
  ///
  /// In en, this message translates to:
  /// **'A small picture stored as {codec}, like an early digital camera.'**
  String reasonCameraCodec(String codec);

  /// No description provided for @reasonTapeColorNoise.
  ///
  /// In en, this message translates to:
  /// **'The colors are as noisy as those of an analog video tape.'**
  String get reasonTapeColorNoise;

  /// No description provided for @reasonDvd.
  ///
  /// In en, this message translates to:
  /// **'The file holds MPEG-2 video, like a DVD.'**
  String get reasonDvd;

  /// No description provided for @reasonSharp.
  ///
  /// In en, this message translates to:
  /// **'A sharp picture of {height} lines without signs of tape.'**
  String reasonSharp(int height);

  /// No description provided for @reasonStandardDefinition.
  ///
  /// In en, this message translates to:
  /// **'A standard definition picture, which most often comes from VHS.'**
  String get reasonStandardDefinition;

  /// No description provided for @reasonStandardDefinitionNoTape.
  ///
  /// In en, this message translates to:
  /// **'A standard definition picture without signs of tape, like DV.'**
  String get reasonStandardDefinitionNoTape;

  /// No description provided for @durationUnderMinute.
  ///
  /// In en, this message translates to:
  /// **'under a minute'**
  String get durationUnderMinute;

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 hour} other{{count} hours}}'**
  String durationHours(int count);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 minute} other{{count} minutes}}'**
  String durationMinutes(int count);

  /// Joins an amount of hours and of minutes, such as 3 hours 10 minutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} {minutes}'**
  String durationHoursMinutes(String hours, String minutes);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'ca',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'fa',
    'fi',
    'fr',
    'ha',
    'he',
    'hi',
    'hu',
    'id',
    'it',
    'ja',
    'ko',
    'mr',
    'ms',
    'nb',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sv',
    'te',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'ha':
      return AppLocalizationsHa();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
