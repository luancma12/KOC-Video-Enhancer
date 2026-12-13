import 'dart:io';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/app_controller.dart';
import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_command_builder.dart';
import 'package:open_video_enhancer/src/engine/looks.dart';
import 'package:open_video_enhancer/src/engine/preset_suggestion.dart';
import 'package:open_video_enhancer/src/l10n/app_localizations.dart';

export 'package:open_video_enhancer/src/l10n/app_localizations.dart';

extension AppLocalizationsContext on BuildContext {
  /// The texts of the window in the chosen language.
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// The languages the window is translated into, each named in itself, in
/// the order the language setting lists them. A key is a language code with
/// the script after an underscore where the script matters, as in
/// `zh_Hant`.
const appLanguages = {
  'ar': 'العربية',
  'bn': 'বাংলা',
  'ca': 'Català',
  'cs': 'Čeština',
  'da': 'Dansk',
  'de': 'Deutsch',
  'el': 'Ελληνικά',
  'en': 'English',
  'es': 'Español',
  'fa': 'فارسی',
  'fi': 'Suomi',
  'fr': 'Français',
  'ha': 'Hausa',
  'he': 'עברית',
  'hi': 'हिन्दी',
  'hu': 'Magyar',
  'id': 'Bahasa Indonesia',
  'it': 'Italiano',
  'ja': '日本語',
  'ko': '한국어',
  'mr': 'मराठी',
  'ms': 'Bahasa Melayu',
  'nb': 'Norsk bokmål',
  'nl': 'Nederlands',
  'pl': 'Polski',
  'pt': 'Português',
  'ro': 'Română',
  'ru': 'Русский',
  'sv': 'Svenska',
  'te': 'తెలుగు',
  'th': 'ไทย',
  'tr': 'Türkçe',
  'uk': 'Українська',
  'ur': 'اردو',
  'vi': 'Tiếng Việt',
  'zh': '简体中文',
  'zh_Hant': '繁體中文',
};

/// The locale of the language that is called [code] in [appLanguages].
Locale appLocale(String code) => switch (code.split('_')) {
  [final language, final script] => Locale.fromSubtags(
    languageCode: language,
    scriptCode: script,
  ),
  _ => Locale(code),
};

/// The language of [appLanguages] that fits [locale], null when there is
/// none. Norwegian Nynorsk is shown in Bokmål, and Chinese in the
/// traditional script where that is the script or the region writes it.
String? appLanguageOf(Locale locale) {
  final language = switch (locale.languageCode) {
    'no' || 'nn' => 'nb',
    'iw' => 'he',
    final code => code,
  };
  if (language == 'zh' &&
      (locale.scriptCode == 'Hant' ||
          (locale.scriptCode == null &&
              const {'TW', 'HK', 'MO'}.contains(locale.countryCode)))) {
    return 'zh_Hant';
  }
  return appLanguages.containsKey(language) ? language : null;
}

/// The localizations of the application and of Flutter itself. Flutter is
/// not translated into every language of the application, Hausa for one,
/// and falls back to English for those.
final appLocalizationsDelegates = <LocalizationsDelegate<Object?>>[
  AppLocalizations.delegate,
  for (final delegate in GlobalMaterialLocalizations.delegates)
    _FallbackDelegate(delegate),
];

/// Picks the translation for the system languages in [preferred]: the first
/// one the application is translated into, else English.
Locale resolveAppLocale(List<Locale>? preferred) {
  for (final locale in preferred ?? const <Locale>[]) {
    if (appLanguageOf(locale) case final language?) {
      return appLocale(language);
    }
  }
  return const Locale('en');
}

class _FallbackDelegate extends LocalizationsDelegate<Object?> {
  const _FallbackDelegate(this._delegate);

  final LocalizationsDelegate<Object?> _delegate;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<Object?> load(Locale locale) => _delegate.load(
    _delegate.isSupported(locale) ? locale : const Locale('en'),
  );

  @override
  bool shouldReload(_FallbackDelegate old) => false;

  @override
  Type get type => _delegate.type;
}

/// The locale that numbers are formatted in, English where `intl` has no
/// number formats for the language.
String _numberLocale(AppLocalizations l10n) => Intl.verifiedLocale(
  l10n.localeName,
  NumberFormat.localeExists,
  onFailure: (_) => 'en',
)!;

/// Formats [value] with at most [maxDigits] decimals and without trailing
/// zeros, for example `25` or `29.97`.
String formatNumber(AppLocalizations l10n, num value, {int maxDigits = 0}) {
  final pattern = maxDigits == 0 ? '#,##0' : '#,##0.${'#' * maxDigits}';
  return NumberFormat(pattern, _numberLocale(l10n)).format(value);
}

/// Formats [value] with exactly [digits] decimals, such as `6.0`.
String formatFixed(AppLocalizations l10n, num value, int digits) =>
    NumberFormat.decimalPatternDigits(
      locale: _numberLocale(l10n),
      decimalDigits: digits,
    ).format(value);

/// Formats a frame rate without trailing zeros, for example `25` or `29.97`.
String formatFrameRate(AppLocalizations l10n, double frameRate) =>
    formatNumber(l10n, frameRate, maxDigits: 2);

/// Formats [fraction] as a percentage with one decimal, such as `12.5 %`.
String formatPercent(AppLocalizations l10n, double fraction) =>
    NumberFormat.decimalPercentPattern(
      locale: _numberLocale(l10n),
      decimalDigits: 1,
    ).format(fraction);

/// Describes [duration] in words, rounded to whole minutes, for example
/// `3 hours 10 minutes` or `under a minute`.
String describeDuration(AppLocalizations l10n, Duration duration) {
  final minutes = (duration.inSeconds / 60).round();
  if (minutes < 1) {
    return l10n.durationUnderMinute;
  }
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  if (hours == 0) {
    return l10n.durationMinutes(rest);
  }
  if (rest == 0) {
    return l10n.durationHours(hours);
  }
  return l10n.durationHoursMinutes(
    l10n.durationHours(hours),
    l10n.durationMinutes(rest),
  );
}

/// The label of the action that shows a file in the file manager.
String revealLabel(AppLocalizations l10n, {String? operatingSystem}) =>
    switch (operatingSystem ?? Platform.operatingSystem) {
      'macos' => l10n.revealInFinder,
      'windows' => l10n.revealInExplorer,
      _ => l10n.revealInFolder,
    };

/// The step of an export or a preview that [label] names, translated. The
/// steps are named in English by [FfmpegCommandBuilder].
String? progressLabel(AppLocalizations l10n, String? label) => switch (label) {
  null => null,
  FfmpegCommandBuilder.analyzingLabel => l10n.progressAnalyzing,
  FfmpegCommandBuilder.measuringColorsLabel => l10n.progressMeasuringColors,
  FfmpegCommandBuilder.preparingLabel => l10n.progressPreparing,
  FfmpegCommandBuilder.enhancingLabel => l10n.progressEnhancing,
  FfmpegCommandBuilder.previewLabel => l10n.progressPreview,
  FfmpegCommandBuilder.upscalingLabel => l10n.progressUpscaling,
  _ => label,
};

/// [error] translated, followed by what the tools said, which stays in
/// English.
String describeError(AppLocalizations l10n, AppError error) {
  final file = error.file;
  final summary = switch (error.kind) {
    AppErrorKind.exportFailed => l10n.errorExportFailed(file),
    AppErrorKind.open => l10n.errorOpen(file),
    AppErrorKind.lut => l10n.errorLut(file),
    AppErrorKind.measure => l10n.errorMeasure,
    AppErrorKind.previewClip => l10n.errorPreviewClip,
    AppErrorKind.preview => l10n.errorPreview,
    AppErrorKind.overwriteOriginal => l10n.errorOverwriteOriginal,
    AppErrorKind.queueCollision => l10n.errorQueueCollision(file),
  };
  return [summary, ?error.detail].join('\n');
}

/// Why [suggestion] fits the movie, in one sentence.
String suggestionReason(AppLocalizations l10n, PresetSuggestion suggestion) =>
    switch (suggestion.sign) {
      .dvVideo => l10n.reasonDv,
      .silentFilm => l10n.reasonSilentFilm(suggestion.frameRate),
      .soundFilm => l10n.reasonSoundFilm(suggestion.frameRate),
      .headSwitching => l10n.reasonHeadSwitching,
      .slowCamera => l10n.reasonSlowCamera(suggestion.frameRate),
      .cameraCodec => l10n.reasonCameraCodec(suggestion.codec),
      .tapeColorNoise => l10n.reasonTapeColorNoise,
      .mpeg2 => l10n.reasonDvd,
      .sharp => l10n.reasonSharp(suggestion.height),
      .standardDefinition => l10n.reasonStandardDefinition,
      .standardDefinitionWithoutTape => l10n.reasonStandardDefinitionNoTape,
    };

extension MediumLabel on Medium {
  String localized(AppLocalizations l10n) => switch (this) {
    .film => l10n.mediumFilm,
    .film16 => l10n.mediumFilm16,
    .video8 => l10n.mediumVideo8,
    .digitalCamera => l10n.mediumDigitalCamera,
    .recent => l10n.mediumRecent,
    .vhs || .dv || .dvd => label,
  };
}

extension StrengthLabel on Strength {
  String localized(AppLocalizations l10n) => switch (this) {
    .gentle => l10n.strengthGentle,
    .balanced => l10n.strengthBalanced,
    .strong => l10n.strengthStrong,
  };
}

extension DenoiseQualityLabel on DenoiseQuality {
  String localized(AppLocalizations l10n) => switch (this) {
    .fast => l10n.denoiseFast,
    .balanced => l10n.denoiseBalanced,
    .best => l10n.denoiseBest,
    .motion => l10n.denoiseMotion,
  };
}

extension DeinterlaceModeLabel on DeinterlaceMode {
  String localized(AppLocalizations l10n) => switch (this) {
    .auto => l10n.deinterlaceAutomatic,
    .on => l10n.deinterlaceAlways,
    .off => l10n.deinterlaceNever,
  };
}

extension RotationLabel on Rotation {
  String localized(AppLocalizations l10n) => switch (this) {
    .none => l10n.rotateNone,
    .clockwise => l10n.rotateClockwise,
    .upsideDown => l10n.rotateUpsideDown,
    .counterclockwise => l10n.rotateCounterclockwise,
  };
}

extension DisplayAspectLabel on DisplayAspect {
  String localized(AppLocalizations l10n) =>
      this == .original ? l10n.asStored : label;
}

extension FilmSpeedLabel on FilmSpeed {
  String localized(AppLocalizations l10n) => switch (framesPerSecond) {
    final rate? => l10n.recordedAtRate(rate),
    null => l10n.asStored,
  };
}

extension SoundChannelsLabel on SoundChannels {
  String localized(AppLocalizations l10n) => switch (this) {
    .asRecorded => l10n.channelsAsRecorded,
    .left => l10n.channelsLeft,
    .right => l10n.channelsRight,
    .mix => l10n.channelsMix,
  };
}

extension StabilizeEdgesLabel on StabilizeEdges {
  String localized(AppLocalizations l10n) => switch (this) {
    .zoom => l10n.edgesZoom,
    .fill => l10n.edgesFill,
    .black => l10n.edgesBlack,
  };
}

extension MainsHumLabel on MainsHum {
  String localized(AppLocalizations l10n) => switch (this) {
    .off => l10n.humOff,
    .automatic => l10n.humAutomatic,
    .hz50 || .hz60 => label,
  };
}

extension LoudnessLabel on Loudness {
  String localized(AppLocalizations l10n) => switch (this) {
    .off => l10n.loudnessOff,
    .match => l10n.loudnessMatch,
    .evenOut => l10n.loudnessEvenOut,
  };
}

extension OutputHeightLabel on OutputHeight {
  String localized(AppLocalizations l10n) =>
      this == .original ? l10n.heightOriginal : label;
}

extension VideoCodecLabel on VideoCodec {
  String localized(AppLocalizations l10n) => switch (this) {
    .h264Hardware => l10n.codecHardware(VideoCodec.h264.label),
    .hevcHardware => l10n.codecHardware(VideoCodec.hevc.label),
    .h264 || .hevc || .proRes => label,
  };
}

extension EncodeSpeedLabel on EncodeSpeed {
  String localized(AppLocalizations l10n) => switch (this) {
    .fast => l10n.speedFast,
    .balanced => l10n.speedBalanced,
    .slow => l10n.speedSmallest,
  };
}

extension LookGroupLabel on LookGroup {
  String localized(AppLocalizations l10n) => switch (this) {
    .warm => l10n.lookGroupWarm,
    .cool => l10n.lookGroupCool,
    .vintage => l10n.lookGroupVintage,
    .film => l10n.lookGroupFilm,
    .blackAndWhite => l10n.lookGroupBlackAndWhite,
    .cinematic => l10n.lookGroupCinematic,
    .vivid => l10n.lookGroupVivid,
    .custom => l10n.lookGroupCustom,
  };
}

extension LookLabel on Look {
  String localized(AppLocalizations l10n) => switch (this) {
    .none => l10n.lookNone,
    .goldenHour => l10n.lookGoldenHour,
    .sepia => l10n.lookSepia,
    .sunset => l10n.lookSunset,
    .nordic => l10n.lookNordic,
    .moonlight => l10n.lookMoonlight,
    .arctic => l10n.lookArctic,
    .faded => l10n.lookFaded,
    .super8 => l10n.lookSuper8,
    .seventies => l10n.lookSeventies,
    .instant => l10n.lookInstant,
    .slideFilm => l10n.lookSlideFilm,
    .negativeFilm => l10n.lookNegativeFilm,
    .crossProcessed => l10n.lookCrossProcessed,
    .neutralBlackAndWhite => l10n.lookNeutral,
    .highContrastBlackAndWhite => l10n.lookHighContrast,
    .silvery => l10n.lookSilvery,
    .noir => l10n.lookNoir,
    .tealAndOrange => l10n.lookTealOrange,
    .bleachBypass => l10n.lookBleachBypass,
    .punchy => l10n.lookPunchy,
    .custom => l10n.lookCustom,
  };
}

/// Used by tests to read the English texts without a widget tree.
@visibleForTesting
AppLocalizations get englishLocalizations =>
    lookupAppLocalizations(const Locale('en'));
