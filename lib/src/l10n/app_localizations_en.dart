// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get openMovie => 'Open movie';

  @override
  String get undoTooltip => 'Undo';

  @override
  String get redoTooltip => 'Redo';

  @override
  String get openAnotherMovie => 'Open another movie';

  @override
  String get openAnotherMovieTooltip =>
      'The export keeps running while you open and set up another movie';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height, $frameRate frames per second';
  }

  @override
  String get addToExportQueue => 'Add to export queue';

  @override
  String get exportEnhancedMovie => 'Export enhanced movie';

  @override
  String get aboutTooltip => 'About Open Video Enhancer';

  @override
  String get language => 'Language';

  @override
  String get languageSystemDefault => 'System default';

  @override
  String exportFileName(String name) {
    return '$name enhanced';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'Free and open source under the MIT license. The bundled tools keep their own licenses, listed under \"$viewLicenses\".';
  }

  @override
  String aboutMadeBy(String author) {
    return 'Made by $author';
  }

  @override
  String get aboutWebsite => 'Website';

  @override
  String get aboutSourceCode => 'Source code';

  @override
  String get welcomeTitle => 'Drop a movie here';

  @override
  String get welcomeDescription =>
      'Any video, from a film or VHS transfer to a phone recording, is cleaned up without losing the look of the medium.';

  @override
  String get toolsTitle => 'ffmpeg is needed';

  @override
  String get toolsBundledFailed =>
      'The ffmpeg that comes with Open Video Enhancer could not start on this computer. You can install your own copy instead.';

  @override
  String get toolsInstall =>
      'Open Video Enhancer does its work with ffmpeg, a free and open source video tool. Install a build that includes libvidstab, for example from ffmpeg.org, and choose the folder it is in.';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer does its work with ffmpeg, a free and open source video tool. Install the full version with Homebrew by running this in Terminal:';

  @override
  String get toolsPlainFormula =>
      'The plain ffmpeg formula works too, with a simpler stabilization.';

  @override
  String get toolsCheckAgain => 'Check again';

  @override
  String get toolsChooseFolder => 'Choose the folder with ffmpeg';

  @override
  String get navEnhance => 'Enhance';

  @override
  String get navQueue => 'Queue';

  @override
  String get sectionCleanup => 'Cleanup';

  @override
  String get sectionStabilize => 'Stabilize';

  @override
  String get sectionCharacter => 'Character';

  @override
  String get sectionDetail => 'Detail';

  @override
  String get sectionColor => 'Color';

  @override
  String get sectionFrame => 'Frame';

  @override
  String get sectionSound => 'Sound';

  @override
  String get sectionExportFormat => 'Export format';

  @override
  String get sectionFilter => 'Filter';

  @override
  String get noiseLabel => 'Noise';

  @override
  String get noiseHelp => 'Removes noise that changes from frame to frame.';

  @override
  String get noiseMethodLabel => 'Noise method';

  @override
  String get noiseMethodHelp =>
      'Fast smooths every frame toward the one before. Balanced only averages pixels that stay still. Best adds a slower pass that finds similar spots inside each frame. Motion compensated follows the movement from frame to frame, so it removes much more grain without smearing.';

  @override
  String get motionUnavailableNote =>
      'Motion compensated noise removal needs the VapourSynth that comes with the app, which on macOS needs macOS 15 or newer. Best is used in its place.';

  @override
  String get colorNoiseLabel => 'Color noise';

  @override
  String get colorNoiseHelp =>
      'Smooths colored speckles and smear without touching brightness detail.';

  @override
  String get compressionBlocksLabel => 'Compression blocks';

  @override
  String get compressionBlocksHelp =>
      'Softens the block edges left by a low bitrate transfer.';

  @override
  String get dustLabel => 'Dust and scratches';

  @override
  String get dustHelp =>
      'Repairs specks that appear on a single frame only. Can also remove small details that move quickly.';

  @override
  String get flickerLabel => 'Flicker';

  @override
  String get flickerHelp =>
      'Evens out brightness that pumps from frame to frame.';

  @override
  String get flickerDetail => 'Even out brightness';

  @override
  String get steadinessLabel => 'Steadiness';

  @override
  String get steadinessHelp =>
      'Smooths out a shaky camera, which also helps noise removal.';

  @override
  String get movingEdgesLabel => 'Moving edges';

  @override
  String get movingEdgesHelp =>
      'Zoom in hides the edges that the steadied picture moves away from. Fill in repeats the picture there and leave black shows them.';

  @override
  String get deshakeNote =>
      'Simpler stabilization is in use. Use an ffmpeg with libvidstab, such as ffmpeg-full from Homebrew, for the steadier two pass method.';

  @override
  String get keepTextureLabel => 'Keep texture';

  @override
  String get keepTextureHelp =>
      'Mixes part of the original grain and noise back in so that the picture does not turn waxy.';

  @override
  String get addGrainLabel => 'Add grain';

  @override
  String get addGrainHelp =>
      'Lays fine film-like grain over the finished picture.';

  @override
  String get cadenceLabel => 'Original cadence';

  @override
  String get cadenceHelp =>
      'Drops repeated frames so that motion runs at the frame rate the movie was recorded with.';

  @override
  String get cadenceNone => 'No repeated frames found';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: 'One in $cycle frames is a repeat',
      one: 'One in $cycle frame is a repeat',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => 'Recorded at';

  @override
  String get recordedAtHelp =>
      'The frame rate the film was shot at, often 16 or 18 for 8 mm. A film scanned at a higher frame rate plays too fast; this brings the picture and the sound back to the speed they were recorded at.';

  @override
  String recordedAtRate(int rate) {
    return '$rate frames per second';
  }

  @override
  String get heightLabel => 'Height';

  @override
  String get heightHelp =>
      'The height of the exported movie. The width follows from the shape of the picture.';

  @override
  String get learnedUpscalingLabel => 'Learned upscaling';

  @override
  String get learnedUpscalingHelp =>
      'A neural network redraws fine detail such as eyes, hair and edges while the picture is enlarged, mixed with the ordinary enlargement by this amount. It is slow, about four times as long as the movie plays or longer. Best around 50.';

  @override
  String get upscalingNoGpuNote =>
      'Learned upscaling could not run on the graphics processor of this computer, so the ordinary enlargement is used.';

  @override
  String get upscalingMissingNote =>
      'Learned upscaling needs the Real-ESRGAN that comes with the app, so the ordinary enlargement is used.';

  @override
  String get upscalingNoEnlargementNote =>
      'The chosen height does not enlarge the picture, so learned upscaling does nothing. Choose a larger height.';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return 'Takes about $duration for the whole movie, $frames frames at about $rate frames per second.';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return 'Takes about $duration for the selected part, $frames frames at about $rate frames per second.';
  }

  @override
  String get clarityLabel => 'Clarity';

  @override
  String get clarityHelp => 'Raises contrast between neighboring areas.';

  @override
  String get sharpenLabel => 'Sharpen';

  @override
  String get sharpenHelp => 'Sharpens fine edges after scaling.';

  @override
  String get restoreColorsLabel => 'Restore colors';

  @override
  String get restoreColorsHelp =>
      'Measures every shot and removes its color cast and restores its range of tones, for faded or tinted film.';

  @override
  String get whiteBalanceLabel => 'White balance';

  @override
  String get whiteBalanceHelp =>
      'Pulls a color cast toward neutral, scene by scene.';

  @override
  String get levelsLabel => 'Levels';

  @override
  String get levelsHelp => 'Stretches faded blacks and whites back out.';

  @override
  String get warmthLabel => 'Warmth';

  @override
  String get brightnessLabel => 'Brightness';

  @override
  String get contrastLabel => 'Contrast';

  @override
  String get saturationLabel => 'Saturation';

  @override
  String get midtonesLabel => 'Midtones';

  @override
  String get midtonesHelp =>
      'Lifts or lowers the middle of the brightness range.';

  @override
  String get blackBordersLabel => 'Black borders';

  @override
  String get blackBordersHelp => 'Crops to the area that holds the picture.';

  @override
  String get blackBordersNone => 'No borders found';

  @override
  String blackBordersFound(int width, int height) {
    return 'Picture is $width x $height';
  }

  @override
  String get rotateLabel => 'Rotate';

  @override
  String get rotateHelp =>
      'Turns a picture that was filmed or scanned the wrong way round. Black borders and trims follow the turned picture.';

  @override
  String get rotateNone => 'None';

  @override
  String get rotateClockwise => '90° clockwise';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '90° counterclockwise';

  @override
  String get mirrorLabel => 'Mirror';

  @override
  String get mirrorHelp =>
      'Flips the picture from left to right, for a film that was scanned from the wrong side.';

  @override
  String get mirrorDetail => 'Flip left and right';

  @override
  String get aspectLabel => 'Shape';

  @override
  String get aspectHelp =>
      'The shape the whole frame is shown in. Change it when people look too thin or too wide, as on widescreen DV and DVD that is marked as 4:3.';

  @override
  String get asStored => 'As stored';

  @override
  String get trimTopLabel => 'Trim top';

  @override
  String get trimBottomLabel => 'Trim bottom';

  @override
  String get trimBottomHelp =>
      'Hides the flickering line at the bottom of a tape or the edge of the next film frame.';

  @override
  String get trimLeftLabel => 'Trim left';

  @override
  String get trimRightLabel => 'Trim right';

  @override
  String get deinterlaceLabel => 'Deinterlace';

  @override
  String get deinterlaceHelp =>
      'Turns the two fields of interlaced video into whole frames, which keeps the fluid motion of video.';

  @override
  String get deinterlaceAutomaticOn => 'Automatic (on)';

  @override
  String get deinterlaceAutomaticOff => 'Automatic (off)';

  @override
  String get formatLabel => 'Format';

  @override
  String get qualityLabel => 'Quality';

  @override
  String get qualityHelp =>
      'Higher quality keeps more grain and makes larger files.';

  @override
  String get encodingLabel => 'Encoding';

  @override
  String get filterLabel => 'Filter';

  @override
  String get filterHelp =>
      'Gives the finished picture a look. It is applied after every other setting and shows in the preview.';

  @override
  String get filterStrengthLabel => 'Strength';

  @override
  String get filterStrengthHelp => 'How strongly the filter is applied.';

  @override
  String get lutNoFile => 'No file chosen.';

  @override
  String get lutChooseFile => 'Choose file';

  @override
  String get lutChangeFile => 'Change file';

  @override
  String get soundNone =>
      'This movie has no sound, so there is nothing to clean.';

  @override
  String get channelsLabel => 'Channels';

  @override
  String get channelsHelp =>
      'Uses one channel on both sides when the other is silent, hums or crackles, or mixes both into one.';

  @override
  String get channelsAsRecorded => 'As recorded';

  @override
  String get channelsLeft => 'Left only';

  @override
  String get channelsRight => 'Right only';

  @override
  String get channelsMix => 'Mix both';

  @override
  String get rumbleLabel => 'Rumble';

  @override
  String get rumbleHelp =>
      'Removes deep rumble from wind, handling and motors.';

  @override
  String get rumbleDetail => 'Remove rumble';

  @override
  String get humLabel => 'Mains hum';

  @override
  String get humHelp =>
      'Removes the hum of the power grid and its overtones. Automatic listens for 50 Hz or 60 Hz hum in the pauses.';

  @override
  String get hissLabel => 'Hiss';

  @override
  String get hissHelp =>
      'Reduces the steady hiss of the tape, as heard in its quietest stretch. High amounts can make voices sound thin.';

  @override
  String get whistleLabel => 'Line whistle';

  @override
  String get whistleHelp =>
      'Removes the high whistle that the picture lines of a video camera or television leak into the sound.';

  @override
  String get whistleDetail => 'Remove the whistle';

  @override
  String whistleDetailFrequency(String frequency) {
    return 'Remove the $frequency Hz whistle';
  }

  @override
  String get pausesLabel => 'Pauses';

  @override
  String get pausesHelp =>
      'Lowers the noise that remains between words and sounds.';

  @override
  String get pausesDetail => 'Quiet the pauses';

  @override
  String get loudnessLabel => 'Loudness';

  @override
  String get loudnessHelp =>
      'Match brings the movie to a common volume with one fixed gain and keeps the difference between quiet and loud parts. Even out also lifts quiet parts and lowers loud ones.';

  @override
  String get soundMeasuring => 'Measuring the noise and hum of the sound.';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'Noise floor $floor dB, no hum found.';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'Noise floor $floor dB, $frequency Hz hum found.';
  }

  @override
  String soundNotMeasured(int floor) {
    return 'The sound could not be measured, so hiss reduction assumes a noise floor of $floor dB.';
  }

  @override
  String get presets => 'Presets';

  @override
  String get enhancement => 'Enhancement';

  @override
  String get choosePreset => 'Choose a preset';

  @override
  String get presetSuggested => 'Suggested';

  @override
  String presetSuggestedFor(String reason) {
    return 'Suggested for this movie. $reason';
  }

  @override
  String get adjustedByHand => 'Adjusted by hand';

  @override
  String get withFilter => 'With a filter';

  @override
  String get backToPreset => 'Back to preset';

  @override
  String get savePreset => 'Save preset';

  @override
  String get deletePreset => 'Delete preset';

  @override
  String deletePresetQuestion(String name) {
    return 'Delete the preset \"$name\"?';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get overwrite => 'Overwrite';

  @override
  String get presetName => 'Name';

  @override
  String get presetBuiltInError => 'Built-in presets can not be overwritten.';

  @override
  String presetOverwrites(String name) {
    return 'Overwrites your preset \"$name\".';
  }

  @override
  String get mediumFilm => '8 mm film';

  @override
  String get mediumFilm16 => '16 mm film';

  @override
  String get mediumVideo8 => 'Video8 and Hi8';

  @override
  String get mediumDigitalCamera => 'Early digital camera';

  @override
  String get mediumRecent => 'Phone or recent camera';

  @override
  String get strengthGentle => 'Gentle';

  @override
  String get strengthBalanced => 'Balanced';

  @override
  String get strengthStrong => 'Strong';

  @override
  String get denoiseFast => 'Fast';

  @override
  String get denoiseBalanced => 'Balanced';

  @override
  String get denoiseBest => 'Best';

  @override
  String get denoiseMotion => 'Motion compensated';

  @override
  String get deinterlaceAutomatic => 'Automatic';

  @override
  String get deinterlaceAlways => 'Always';

  @override
  String get deinterlaceNever => 'Never';

  @override
  String get edgesZoom => 'Zoom in';

  @override
  String get edgesFill => 'Fill in';

  @override
  String get edgesBlack => 'Leave black';

  @override
  String get humOff => 'Off';

  @override
  String get humAutomatic => 'Automatic';

  @override
  String get loudnessOff => 'Off';

  @override
  String get loudnessMatch => 'Match';

  @override
  String get loudnessEvenOut => 'Even out';

  @override
  String get heightOriginal => 'Original';

  @override
  String codecHardware(String codec) {
    return '$codec (hardware)';
  }

  @override
  String get speedFast => 'Fast';

  @override
  String get speedBalanced => 'Balanced';

  @override
  String get speedSmallest => 'Smallest file';

  @override
  String get lookGroupWarm => 'Warm';

  @override
  String get lookGroupCool => 'Cool';

  @override
  String get lookGroupVintage => 'Vintage';

  @override
  String get lookGroupFilm => 'Film';

  @override
  String get lookGroupBlackAndWhite => 'Black and white';

  @override
  String get lookGroupCinematic => 'Cinematic';

  @override
  String get lookGroupVivid => 'Vivid';

  @override
  String get lookGroupCustom => 'Custom';

  @override
  String get lookNone => 'None';

  @override
  String get lookGoldenHour => 'Golden hour';

  @override
  String get lookSepia => 'Sepia';

  @override
  String get lookSunset => 'Sunset';

  @override
  String get lookNordic => 'Nordic';

  @override
  String get lookMoonlight => 'Moonlight';

  @override
  String get lookArctic => 'Arctic';

  @override
  String get lookFaded => 'Faded';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => 'Seventies';

  @override
  String get lookInstant => 'Instant photo';

  @override
  String get lookSlideFilm => 'Slide film';

  @override
  String get lookNegativeFilm => 'Negative film';

  @override
  String get lookCrossProcessed => 'Cross-processed';

  @override
  String get lookNeutral => 'Neutral';

  @override
  String get lookHighContrast => 'High contrast';

  @override
  String get lookSilvery => 'Silvery';

  @override
  String get lookNoir => 'Noir';

  @override
  String get lookTealOrange => 'Teal and orange';

  @override
  String get lookBleachBypass => 'Bleach bypass';

  @override
  String get lookPunchy => 'Punchy';

  @override
  String get lookCustom => 'Your own LUT file';

  @override
  String get progressAnalyzing => 'Analyzing camera motion';

  @override
  String get progressMeasuringColors => 'Measuring the colors';

  @override
  String get progressPreparing => 'Preparing the frames';

  @override
  String get progressEnhancing => 'Enhancing';

  @override
  String get progressPreview => 'Rendering the preview';

  @override
  String get progressUpscaling => 'Upscaling';

  @override
  String get measuringMovie => 'Measuring the movie';

  @override
  String get renderingFirstPreview => 'Rendering the first preview';

  @override
  String get loadingClip => 'Loading the clip';

  @override
  String get renderingPreviewClip => 'Rendering the preview clip';

  @override
  String get play => 'Play';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get close => 'Close';

  @override
  String get original => 'Original';

  @override
  String get enhanced => 'Enhanced';

  @override
  String playPreview(int seconds) {
    return 'Play $seconds second preview';
  }

  @override
  String get backToStillFrame => 'Back to still frame';

  @override
  String get exportingWholeMovie => 'Exporting the whole movie';

  @override
  String exportingRange(String start, String end) {
    return 'Exporting $start to $end';
  }

  @override
  String get startHere => 'Start here';

  @override
  String get endHere => 'End here';

  @override
  String get exportWholeMovie => 'Export the whole movie';

  @override
  String get exportQueue => 'Export queue';

  @override
  String get exportQueueHelp =>
      'Exports run one at a time from the top. Drag them to change the order.';

  @override
  String get clearFinished => 'Clear finished';

  @override
  String queueFromInto(String source, String folder) {
    return 'From $source into $folder';
  }

  @override
  String get cancelAndRemove => 'Cancel and remove';

  @override
  String get remove => 'Remove';

  @override
  String timeLeft(String time) {
    return '$time left';
  }

  @override
  String get queueStarting => 'Starting';

  @override
  String queueWaiting(int place, String duration) {
    return 'Waiting, number $place in line, $duration of movie';
  }

  @override
  String get statusPaused => 'Paused';

  @override
  String get statusDone => 'Done';

  @override
  String get statusFailed => 'Failed';

  @override
  String exportingFile(String file) {
    return 'Exporting $file';
  }

  @override
  String exportingFileBackground(String file) {
    return 'Exporting $file in the background';
  }

  @override
  String pausedFile(String file) {
    return 'Paused $file';
  }

  @override
  String pausedFileBackground(String file) {
    return 'Paused $file in the background';
  }

  @override
  String get openAnotherMeanwhile => 'You can open another movie meanwhile';

  @override
  String framesPerSecond(String rate) {
    return '$rate frames per second';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more in the queue',
      one: '1 more in the queue',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return 'Saved $path';
  }

  @override
  String get revealInFinder => 'Show in Finder';

  @override
  String get revealInExplorer => 'Show in Explorer';

  @override
  String get revealInFolder => 'Show in folder';

  @override
  String updateAvailable(String version) {
    return 'Version $version of Open Video Enhancer is available.';
  }

  @override
  String get download => 'Download';

  @override
  String get fileTypeMovies => 'Movies';

  @override
  String get fileTypeLuts => '3D LUTs';

  @override
  String errorExportFailed(String file) {
    return 'The export of $file failed.';
  }

  @override
  String errorOpen(String file) {
    return 'Could not open $file.';
  }

  @override
  String errorLut(String file) {
    return 'Could not use $file as a filter.';
  }

  @override
  String get errorMeasure => 'Could not measure the selected part.';

  @override
  String get errorPreviewClip => 'Could not render the preview clip.';

  @override
  String get errorPreview => 'Could not render the preview.';

  @override
  String get errorOverwriteOriginal =>
      'Choose another name. The original movie is never overwritten.';

  @override
  String errorQueueCollision(String file) {
    return 'Another export in the queue already writes to $file. Choose another name.';
  }

  @override
  String get reasonDv => 'The file holds DV video.';

  @override
  String reasonSilentFilm(int rate) {
    return 'Silent at $rate frames per second, like a film scan.';
  }

  @override
  String reasonSoundFilm(int rate) {
    return 'Runs at $rate frames per second, like sound film.';
  }

  @override
  String get reasonHeadSwitching =>
      'The bottom rows tear like the head switching of a video tape.';

  @override
  String reasonSlowCamera(int rate) {
    return 'A small picture at $rate frames per second, like an early digital camera.';
  }

  @override
  String reasonCameraCodec(String codec) {
    return 'A small picture stored as $codec, like an early digital camera.';
  }

  @override
  String get reasonTapeColorNoise =>
      'The colors are as noisy as those of an analog video tape.';

  @override
  String get reasonDvd => 'The file holds MPEG-2 video, like a DVD.';

  @override
  String reasonSharp(int height) {
    return 'A sharp picture of $height lines without signs of tape.';
  }

  @override
  String get reasonStandardDefinition =>
      'A standard definition picture, which most often comes from VHS.';

  @override
  String get reasonStandardDefinitionNoTape =>
      'A standard definition picture without signs of tape, like DV.';

  @override
  String get durationUnderMinute => 'under a minute';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
