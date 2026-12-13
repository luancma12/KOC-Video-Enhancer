import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/app_controller.dart';
import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/hardware_encoder.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_command_builder.dart';
import 'package:open_video_enhancer/src/engine/looks.dart';
import 'package:open_video_enhancer/src/engine/sound_cleanup.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';
import 'package:open_video_enhancer/src/ui/setting_controls.dart';
import 'package:path/path.dart' as p;

/// The column with every enhancement setting.
class SettingsPanel extends StatelessWidget {
  const SettingsPanel({
    required this.controller,
    required this.onPickLut,
    super.key,
  });

  final AppController controller;

  /// Asks for the `.cube` file of the custom filter, null when none was
  /// chosen.
  final Future<String?> Function() onPickLut;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = controller.settings;
    final analysis = controller.analysis;
    final update = controller.updateSettings;
    final crop = analysis?.crop;
    final cycle = analysis?.duplicateCycle;
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 6),
      children: [
        PresetSelector(controller: controller),
        SettingsSection(
          title: l10n.sectionCleanup,
          icon: Icons.auto_fix_high,
          children: [
            AmountSetting(
              label: l10n.noiseLabel,
              help: l10n.noiseHelp,
              value: settings.denoise.toDouble(),
              onChanged: (v) => update(settings.copyWith(denoise: v.round())),
            ),
            ChoiceSetting(
              label: l10n.noiseMethodLabel,
              help: l10n.noiseMethodHelp,
              value: settings.denoiseQuality,
              values: DenoiseQuality.values,
              labelOf: (quality) => quality.localized(l10n),
              isAvailable: (quality) =>
                  quality != .motion ||
                  (controller.motionCompensation ?? false),
              onChanged: (v) => update(settings.copyWith(denoiseQuality: v)),
            ),
            if (controller.hasTools && controller.motionCompensation == false)
              SettingNote(l10n.motionUnavailableNote),
            AmountSetting(
              label: l10n.colorNoiseLabel,
              help: l10n.colorNoiseHelp,
              value: settings.chromaDenoise.toDouble(),
              onChanged: (v) =>
                  update(settings.copyWith(chromaDenoise: v.round())),
            ),
            AmountSetting(
              label: l10n.compressionBlocksLabel,
              help: l10n.compressionBlocksHelp,
              value: settings.deblock.toDouble(),
              onChanged: (v) => update(settings.copyWith(deblock: v.round())),
            ),
            AmountSetting(
              label: l10n.dustLabel,
              help: l10n.dustHelp,
              value: settings.dustRemoval.toDouble(),
              onChanged: (v) =>
                  update(settings.copyWith(dustRemoval: v.round())),
            ),
            ToggleSetting(
              label: l10n.flickerLabel,
              help: l10n.flickerHelp,
              detail: l10n.flickerDetail,
              value: settings.deflicker,
              onChanged: (v) => update(settings.copyWith(deflicker: v)),
            ),
          ],
        ),
        SettingsSection(
          title: l10n.sectionStabilize,
          icon: Icons.videocam_outlined,
          children: [
            AmountSetting(
              label: l10n.steadinessLabel,
              help: l10n.steadinessHelp,
              value: settings.stabilize.toDouble(),
              onChanged: (v) => update(settings.copyWith(stabilize: v.round())),
            ),
            ChoiceSetting(
              label: l10n.movingEdgesLabel,
              help: l10n.movingEdgesHelp,
              value: settings.stabilizeEdges,
              values: StabilizeEdges.values,
              labelOf: (edges) => edges.localized(l10n),
              enabled: settings.stabilize > 0,
              onChanged: (v) => update(settings.copyWith(stabilizeEdges: v)),
            ),
            if (controller.hasTools &&
                controller.stabilizer == Stabilizer.deshake)
              SettingNote(l10n.deshakeNote),
          ],
        ),
        SettingsSection(
          title: l10n.sectionCharacter,
          icon: Icons.movie_filter_outlined,
          children: [
            AmountSetting(
              label: l10n.keepTextureLabel,
              help: l10n.keepTextureHelp,
              value: settings.keepTexture.toDouble(),
              onChanged: (v) =>
                  update(settings.copyWith(keepTexture: v.round())),
            ),
            AmountSetting(
              label: l10n.addGrainLabel,
              help: l10n.addGrainHelp,
              value: settings.grain.toDouble(),
              onChanged: (v) => update(settings.copyWith(grain: v.round())),
            ),
            ToggleSetting(
              label: l10n.cadenceLabel,
              help: l10n.cadenceHelp,
              detail: cycle == null
                  ? l10n.cadenceNone
                  : l10n.cadenceFound(cycle),
              value: settings.removeDuplicateFrames,
              onChanged: (v) =>
                  update(settings.copyWith(removeDuplicateFrames: v)),
            ),
            ChoiceSetting(
              label: l10n.recordedAtLabel,
              help: l10n.recordedAtHelp,
              value: settings.recordedAt,
              values: FilmSpeed.values,
              labelOf: (speed) => speed.localized(l10n),
              onChanged: (v) => update(settings.copyWith(recordedAt: v)),
            ),
          ],
        ),
        SettingsSection(
          title: l10n.sectionDetail,
          icon: Icons.center_focus_strong_outlined,
          children: [
            ChoiceSetting(
              label: l10n.heightLabel,
              help: l10n.heightHelp,
              value: settings.outputHeight,
              values: OutputHeight.values,
              labelOf: (height) => height.localized(l10n),
              onChanged: (v) => update(settings.copyWith(outputHeight: v)),
            ),
            AmountSetting(
              label: l10n.learnedUpscalingLabel,
              help: l10n.learnedUpscalingHelp,
              value: settings.learnedUpscale.toDouble(),
              enabled: controller.learnedUpscaling ?? false,
              onChanged: (v) =>
                  update(settings.copyWith(learnedUpscale: v.round())),
            ),
            LearnedUpscaleNotes(controller: controller),
            AmountSetting(
              label: l10n.clarityLabel,
              help: l10n.clarityHelp,
              value: settings.clarity.toDouble(),
              onChanged: (v) => update(settings.copyWith(clarity: v.round())),
            ),
            AmountSetting(
              label: l10n.sharpenLabel,
              help: l10n.sharpenHelp,
              value: settings.sharpen.toDouble(),
              onChanged: (v) => update(settings.copyWith(sharpen: v.round())),
            ),
          ],
        ),
        SettingsSection(
          title: l10n.sectionColor,
          icon: Icons.palette_outlined,
          initiallyExpanded: false,
          children: [
            AmountSetting(
              label: l10n.restoreColorsLabel,
              help: l10n.restoreColorsHelp,
              value: settings.restoreColors.toDouble(),
              onChanged: (v) =>
                  update(settings.copyWith(restoreColors: v.round())),
            ),
            AmountSetting(
              label: l10n.whiteBalanceLabel,
              help: l10n.whiteBalanceHelp,
              value: settings.autoWhiteBalance.toDouble(),
              onChanged: (v) =>
                  update(settings.copyWith(autoWhiteBalance: v.round())),
            ),
            AmountSetting(
              label: l10n.levelsLabel,
              help: l10n.levelsHelp,
              value: settings.autoLevels.toDouble(),
              onChanged: (v) =>
                  update(settings.copyWith(autoLevels: v.round())),
            ),
            AmountSetting(
              label: l10n.warmthLabel,
              min: -100,
              value: settings.warmth.toDouble(),
              onChanged: (v) => update(settings.copyWith(warmth: v.round())),
            ),
            AmountSetting(
              label: l10n.brightnessLabel,
              min: -100,
              value: settings.brightness.toDouble(),
              onChanged: (v) =>
                  update(settings.copyWith(brightness: v.round())),
            ),
            AmountSetting(
              label: l10n.contrastLabel,
              min: -100,
              value: settings.contrast.toDouble(),
              onChanged: (v) => update(settings.copyWith(contrast: v.round())),
            ),
            AmountSetting(
              label: l10n.saturationLabel,
              min: -100,
              value: settings.saturation.toDouble(),
              onChanged: (v) =>
                  update(settings.copyWith(saturation: v.round())),
            ),
            AmountSetting(
              label: l10n.midtonesLabel,
              help: l10n.midtonesHelp,
              min: -100,
              value: settings.midtones.toDouble(),
              onChanged: (v) => update(settings.copyWith(midtones: v.round())),
            ),
          ],
        ),
        SettingsSection(
          title: l10n.sectionFrame,
          icon: Icons.crop,
          initiallyExpanded: false,
          children: [
            ChoiceSetting(
              label: l10n.rotateLabel,
              help: l10n.rotateHelp,
              value: settings.rotation,
              values: Rotation.values,
              labelOf: (rotation) => rotation.localized(l10n),
              onChanged: (v) => update(settings.copyWith(rotation: v)),
            ),
            ToggleSetting(
              label: l10n.mirrorLabel,
              help: l10n.mirrorHelp,
              detail: l10n.mirrorDetail,
              value: settings.mirror,
              onChanged: (v) => update(settings.copyWith(mirror: v)),
            ),
            ChoiceSetting(
              label: l10n.aspectLabel,
              help: l10n.aspectHelp,
              value: settings.displayAspect,
              values: DisplayAspect.values,
              labelOf: (aspect) => aspect.localized(l10n),
              onChanged: (v) => update(settings.copyWith(displayAspect: v)),
            ),
            ToggleSetting(
              label: l10n.blackBordersLabel,
              help: l10n.blackBordersHelp,
              detail: crop == null
                  ? l10n.blackBordersNone
                  : l10n.blackBordersFound(crop.width, crop.height),
              value: settings.autoCrop,
              onChanged: (v) => update(settings.copyWith(autoCrop: v)),
            ),
            AmountSetting(
              label: l10n.trimTopLabel,
              max: 15,
              divisions: 30,
              fractionDigits: 1,
              unit: ' %',
              value: settings.trimTop,
              onChanged: (v) => update(settings.copyWith(trimTop: v)),
            ),
            AmountSetting(
              label: l10n.trimBottomLabel,
              help: l10n.trimBottomHelp,
              max: 15,
              divisions: 30,
              fractionDigits: 1,
              unit: ' %',
              value: settings.trimBottom,
              onChanged: (v) => update(settings.copyWith(trimBottom: v)),
            ),
            AmountSetting(
              label: l10n.trimLeftLabel,
              max: 15,
              divisions: 30,
              fractionDigits: 1,
              unit: ' %',
              value: settings.trimLeft,
              onChanged: (v) => update(settings.copyWith(trimLeft: v)),
            ),
            AmountSetting(
              label: l10n.trimRightLabel,
              max: 15,
              divisions: 30,
              fractionDigits: 1,
              unit: ' %',
              value: settings.trimRight,
              onChanged: (v) => update(settings.copyWith(trimRight: v)),
            ),
            ChoiceSetting(
              label: l10n.deinterlaceLabel,
              help: l10n.deinterlaceHelp,
              value: settings.deinterlace,
              values: DeinterlaceMode.values,
              labelOf: (mode) => mode == DeinterlaceMode.auto
                  ? analysis?.interlaced ?? false
                        ? l10n.deinterlaceAutomaticOn
                        : l10n.deinterlaceAutomaticOff
                  : mode.localized(l10n),
              onChanged: (v) => update(settings.copyWith(deinterlace: v)),
            ),
          ],
        ),
        SoundSection(controller: controller),
        SettingsSection(
          title: l10n.sectionExportFormat,
          icon: Icons.save_alt,
          initiallyExpanded: false,
          children: [
            ChoiceSetting(
              label: l10n.formatLabel,
              value: settings.codec,
              // A hardware codec is offered once an encoder for it is
              // found on this computer, or when it is chosen already, in
              // which case the movie is encoded in software.
              values: [
                for (final codec in VideoCodec.values)
                  if (!HardwareEncoder.encodes(codec) ||
                      codec == settings.codec ||
                      (controller.hardwareEncoders?.containsKey(codec) ??
                          false))
                    codec,
              ],
              labelOf: (codec) => codec.localized(l10n),
              onChanged: (v) => update(settings.copyWith(codec: v)),
            ),
            AmountSetting(
              label: l10n.qualityLabel,
              help: l10n.qualityHelp,
              value: settings.quality.toDouble(),
              onChanged: (v) => update(settings.copyWith(quality: v.round())),
            ),
            ChoiceSetting(
              label: l10n.encodingLabel,
              value: settings.speed,
              values: EncodeSpeed.values,
              labelOf: (speed) => speed.localized(l10n),
              onChanged: (v) => update(settings.copyWith(speed: v)),
            ),
          ],
        ),
        LookSection(controller: controller, onPickLut: onPickLut),
      ],
    );
  }
}

/// The filter that gives the finished picture a look, and how strongly it
/// is applied.
class LookSection extends StatelessWidget {
  const LookSection({
    required this.controller,
    required this.onPickLut,
    super.key,
  });

  final AppController controller;
  final Future<String?> Function() onPickLut;

  Future<void> _pickLut() async {
    final path = await onPickLut();
    if (path != null) {
      await controller.useCustomLut(path);
    }
  }

  /// Applies [look], and asks for a file first when the custom filter has
  /// none or the one chosen last is gone.
  void _select(Look look) {
    final file = controller.settings.customLut;
    if (look == Look.custom && (file.isEmpty || !File(file).existsSync())) {
      _pickLut();
    } else {
      controller.selectLook(look);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = controller.settings;
    final look = settings.look;
    final file = settings.customLut;
    return SettingsSection(
      title: l10n.filterLabel,
      icon: Icons.photo_filter_outlined,
      children: [
        LookSetting(value: look, onChanged: _select),
        AmountSetting(
          label: l10n.filterStrengthLabel,
          help: l10n.filterStrengthHelp,
          unit: ' %',
          value: settings.lookStrength.toDouble(),
          enabled: look != Look.none,
          onChanged: (v) => controller.updateSettings(
            settings.copyWith(lookStrength: v.round()),
          ),
        ),
        if (look == Look.custom)
          Row(
            children: [
              Expanded(
                child: SettingNote(
                  file.isEmpty ? l10n.lutNoFile : p.basename(file),
                ),
              ),
              TextButton(
                onPressed: _pickLut,
                child: Text(
                  file.isEmpty ? l10n.lutChooseFile : l10n.lutChangeFile,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

/// The list of filters, grouped under headings, with None first.
class LookSetting extends StatelessWidget {
  const LookSetting({required this.value, required this.onChanged, super.key});

  final Look value;
  final ValueChanged<Look> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final heading = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.primary,
    );
    final entries = <(Object, Widget, Widget)>[
      for (final group in [null, ...LookGroup.values]) ...[
        if (group != null)
          (
            group,
            Text(group.localized(l10n), style: heading),
            const SizedBox.shrink(),
          ),
        for (final look in Look.values)
          if (look.group == group)
            (
              look,
              Padding(
                padding: EdgeInsetsDirectional.only(
                  start: group == null ? 0 : 12,
                ),
                child: Text(
                  look.localized(l10n),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(look.localized(l10n), overflow: TextOverflow.ellipsis),
            ),
      ],
    ];
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 40),
      child: Row(
        children: [
          SizedBox(
            width: 128,
            child: Tooltip(
              message: l10n.filterHelp,
              waitDuration: const Duration(milliseconds: 400),
              child: Text(l10n.filterLabel, style: theme.textTheme.bodyMedium),
            ),
          ),
          Expanded(
            child: DropdownButton<Object>(
              value: value,
              isDense: true,
              isExpanded: true,
              alignment: AlignmentDirectional.centerEnd,
              underline: const SizedBox.shrink(),
              style: theme.textTheme.bodyMedium,
              selectedItemBuilder: (context) => [
                for (final (_, _, selected) in entries)
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: selected,
                  ),
              ],
              items: [
                for (final (choice, child, _) in entries)
                  DropdownMenuItem(
                    value: choice,
                    enabled: choice is Look,
                    child: child,
                  ),
              ],
              onChanged: (choice) {
                if (choice is Look) {
                  onChanged(choice);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// What learned upscaling can do for the current movie and settings.
class LearnedUpscaleNotes extends StatelessWidget {
  const LearnedUpscaleNotes({required this.controller, super.key});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final builder = controller.builder;
    final amount = controller.settings.learnedUpscale;
    final available = controller.learnedUpscaling ?? false;
    final notes = [
      if (controller.hasTools && controller.learnedUpscaling == false)
        controller.hasUpscaler
            ? l10n.upscalingNoGpuNote
            : l10n.upscalingMissingNote,
      if (available && amount > 0 && builder != null)
        if (!builder.enlarges)
          l10n.upscalingNoEnlargementNote
        else
          (controller.range.isEmpty
              ? l10n.upscalingEstimateWhole
              : l10n.upscalingEstimatePart)(
            describeDuration(l10n, builder.learnedUpscaleEstimate),
            formatNumber(l10n, builder.outputFrames),
            _rate(l10n, builder.learnedUpscaleFramesPerSecond),
          ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [for (final note in notes) SettingNote(note)],
    );
  }
}

String _rate(AppLocalizations l10n, double framesPerSecond) =>
    formatFixed(l10n, framesPerSecond, framesPerSecond < 10 ? 1 : 0);

/// The settings that clean the sound, with what was measured in it.
class SoundSection extends StatelessWidget {
  const SoundSection({required this.controller, super.key});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = controller.settings;
    final update = controller.updateSettings;
    final analysis = controller.analysis;
    final sound = analysis?.sound;
    final hum = sound?.humFrequency;
    final whistle = controller.builder?.soundCleanup.whistleFrequency;
    return SettingsSection(
      title: l10n.sectionSound,
      icon: Icons.graphic_eq,
      initiallyExpanded: false,
      children: [
        if (analysis != null && !analysis.info.hasAudio)
          SettingNote(l10n.soundNone)
        else ...[
          ChoiceSetting(
            label: l10n.channelsLabel,
            help: l10n.channelsHelp,
            value: settings.channels,
            values: SoundChannels.values,
            labelOf: (channels) => channels.localized(l10n),
            // A sound with one channel has nothing to choose from.
            enabled: (analysis?.info.audioChannels ?? 2) >= 2,
            onChanged: (v) => update(settings.copyWith(channels: v)),
          ),
          ToggleSetting(
            label: l10n.rumbleLabel,
            help: l10n.rumbleHelp,
            detail: l10n.rumbleDetail,
            value: settings.removeRumble,
            onChanged: (v) => update(settings.copyWith(removeRumble: v)),
          ),
          ChoiceSetting(
            label: l10n.humLabel,
            help: l10n.humHelp,
            value: settings.mainsHum,
            values: MainsHum.values,
            labelOf: (choice) => choice.localized(l10n),
            onChanged: (v) => update(settings.copyWith(mainsHum: v)),
          ),
          AmountSetting(
            label: l10n.hissLabel,
            help: l10n.hissHelp,
            value: settings.hissReduction.toDouble(),
            onChanged: (v) =>
                update(settings.copyWith(hissReduction: v.round())),
          ),
          ToggleSetting(
            label: l10n.whistleLabel,
            help: l10n.whistleHelp,
            detail: whistle == null
                ? l10n.whistleDetail
                : l10n.whistleDetailFrequency('$whistle'),
            value: settings.removeLineWhistle,
            onChanged: (v) => update(settings.copyWith(removeLineWhistle: v)),
          ),
          ToggleSetting(
            label: l10n.pausesLabel,
            help: l10n.pausesHelp,
            detail: l10n.pausesDetail,
            value: settings.quietPauses,
            onChanged: (v) => update(settings.copyWith(quietPauses: v)),
          ),
          ChoiceSetting(
            label: l10n.loudnessLabel,
            help: l10n.loudnessHelp,
            value: settings.loudness,
            values: Loudness.values,
            labelOf: (loudness) => loudness.localized(l10n),
            onChanged: (v) => update(settings.copyWith(loudness: v)),
          ),
          if (analysis != null)
            SettingNote(switch ((controller.isMeasuringSound, sound)) {
              (true, _) => l10n.soundMeasuring,
              (false, final sound?) =>
                hum == null
                    ? l10n.soundMeasuredNoHum(sound.noiseFloor.round())
                    : l10n.soundMeasuredHum(sound.noiseFloor.round(), hum),
              (false, null) => l10n.soundNotMeasured(
                SoundCleanup.assumedNoiseFloor.round(),
              ),
            }),
        ],
      ],
    );
  }
}

/// Picks a built-in or saved preset, how strongly a built-in preset is
/// applied, and saves the settings as a preset of the user.
class PresetSelector extends StatelessWidget {
  const PresetSelector({required this.controller, super.key});

  final AppController controller;

  Future<void> _save(BuildContext context) async {
    final name = await showDialog<String>(
      context: context,
      builder: (context) => SavePresetDialog(controller: controller),
    );
    if (name != null) {
      controller.savePreset(name);
    }
  }

  Future<void> _delete(BuildContext context, SavedPreset preset) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deletePreset),
        content: Text(l10n.deletePresetQuestion(preset.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      controller.deleteSavedPreset(preset);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final medium = controller.medium;
    final saved = controller.savedPreset;
    final hasPreset = medium != null || saved != null;
    final suggestion = controller.suggestion;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(l10n.presets, style: theme.textTheme.labelLarge),
              ),
              IconButton(
                tooltip: l10n.undoTooltip,
                // As low as the title, so that the panel does not grow.
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 32,
                  height: 24,
                ),
                iconSize: 18,
                onPressed: controller.canUndo ? controller.undo : null,
                icon: const Icon(Icons.undo),
              ),
              IconButton(
                tooltip: l10n.redoTooltip,
                // As low as the title, so that the panel does not grow.
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 32,
                  height: 24,
                ),
                iconSize: 18,
                onPressed: controller.canRedo ? controller.redo : null,
                icon: const Icon(Icons.redo),
              ),
            ],
          ),
          Row(
            spacing: 4,
            children: [
              Expanded(
                child: InputDecorator(
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<Object>(
                      value: saved ?? medium,
                      isExpanded: true,
                      hint: Text(l10n.choosePreset),
                      items: [
                        for (final medium in Medium.values)
                          DropdownMenuItem(
                            value: medium,
                            child: BuiltInPresetLabel(
                              medium: medium,
                              isSuggested: medium == suggestion?.medium,
                            ),
                          ),
                        for (final preset in controller.savedPresets)
                          DropdownMenuItem(
                            value: preset,
                            child: SavedPresetLabel(name: preset.name),
                          ),
                      ],
                      onChanged: (choice) => switch (choice) {
                        final Medium medium => controller.selectPreset(
                          medium,
                          controller.strength,
                        ),
                        final SavedPreset preset =>
                          controller.selectSavedPreset(preset),
                        _ => null,
                      },
                    ),
                  ),
                ),
              ),
              if (saved != null)
                IconButton(
                  tooltip: l10n.deletePreset,
                  onPressed: () => _delete(context, saved),
                  icon: const Icon(Icons.delete_outline),
                ),
            ],
          ),
          if (suggestion != null && medium == suggestion.medium)
            Text(
              l10n.presetSuggestedFor(suggestionReason(l10n, suggestion)),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          if (saved == null) ...[
            Text(l10n.enhancement, style: theme.textTheme.labelLarge),
            SegmentedButton<Strength>(
              showSelectedIcon: false,
              segments: [
                for (final strength in Strength.values)
                  ButtonSegment(
                    value: strength,
                    label: Text(strength.localized(l10n)),
                  ),
              ],
              selected: {controller.strength},
              onSelectionChanged: medium == null
                  ? null
                  : (selection) =>
                        controller.selectPreset(medium, selection.single),
            ),
          ],
          if (controller.canSavePreset)
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  controller.isCustomized
                      ? l10n.adjustedByHand
                      : l10n.withFilter,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                OverflowBar(
                  alignment: MainAxisAlignment.end,
                  overflowAlignment: OverflowBarAlignment.end,
                  children: [
                    if (hasPreset && controller.isCustomized)
                      TextButton(
                        onPressed: controller.revertToPreset,
                        child: Text(l10n.backToPreset),
                      ),
                    TextButton(
                      onPressed: () => _save(context),
                      child: Text(l10n.savePreset),
                    ),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// The name of a built-in preset in the list of presets, marked when it
/// is the one suggested for the open movie.
class BuiltInPresetLabel extends StatelessWidget {
  const BuiltInPresetLabel({
    required this.medium,
    required this.isSuggested,
    super.key,
  });

  final Medium medium;
  final bool isSuggested;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Row(
      spacing: 8,
      children: [
        Flexible(
          child: Text(
            medium.localized(context.l10n),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (isSuggested)
          Text(
            l10n.presetSuggested,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
      ],
    );
  }
}

/// The name of a saved preset in the list of presets, marked as one of the
/// user.
class SavedPresetLabel extends StatelessWidget {
  const SavedPresetLabel({required this.name, super.key});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        Flexible(child: Text(name, overflow: TextOverflow.ellipsis)),
        Icon(
          Icons.person_outline,
          size: 16,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ],
    );
  }
}

/// Asks for the name to save the current settings under, and warns before a
/// saved preset is overwritten. Built-in presets can not be overwritten.
class SavePresetDialog extends StatefulWidget {
  const SavePresetDialog({required this.controller, super.key});

  final AppController controller;

  @override
  State<SavePresetDialog> createState() => _SavePresetDialogState();
}

class _SavePresetDialogState extends State<SavePresetDialog> {
  late final _name = TextEditingController(
    text: widget.controller.savedPreset?.name ?? '',
  );

  @override
  void initState() {
    super.initState();
    _name.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit() {
    if (_canSave) {
      Navigator.pop(context, _name.text.trim());
    }
  }

  bool get _isBuiltIn => AppController.isBuiltInPresetName(_name.text);

  bool get _canSave => _name.text.trim().isNotEmpty && !_isBuiltIn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final existing = widget.controller.savedPresetNamed(_name.text);
    return AlertDialog(
      title: Text(l10n.savePreset),
      content: SizedBox(
        width: 320,
        child: TextField(
          controller: _name,
          autofocus: true,
          decoration: InputDecoration(
            labelText: l10n.presetName,
            errorText: _isBuiltIn ? l10n.presetBuiltInError : null,
            helperText: existing == null
                ? null
                : l10n.presetOverwrites(existing.name),
          ),
          onSubmitted: (_) => _submit(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _canSave ? _submit : null,
          child: Text(existing == null ? l10n.save : l10n.overwrite),
        ),
      ],
    );
  }
}
