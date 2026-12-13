<p align="center">
  <img src="media/icon.png" width="128" alt="Open Video Enhancer icon">
</p>

# Open Video Enhancer

An application for macOS, Windows and Linux that cleans up the picture and the
sound of any video, whether it was shot on film fifty years ago or on a phone
last week, without removing the look of the medium it was recorded on. It
steadies shaking, removes noise, flicker, dust and color casts, and takes hum
and hiss out of the sound and evens out its loudness.

It is not only for old movies. There are presets for many older formats, 8 mm
and 16 mm film, VHS, Video8 and Hi8, DV, DVD and early digital cameras, as well
as for recent phones and cameras, and you can save your own adjusted settings
as presets for anything else.

Open Video Enhancer is completely free and open source, released under the
[MIT license](LICENSE), and it stands on the open source tools credited
[below](#credits).

Open or drop a movie, pick a preset and how strongly to enhance it, adjust any
setting while comparing the original and the enhanced picture with a draggable
divider, then export the enhanced movie. The original file is never changed.
Every change of the settings, picking a preset included, can be undone with
the buttons next to the presets or Ctrl+Z (Cmd+Z on macOS), and redone with
Ctrl+Shift+Z or Ctrl+Y (Cmd+Shift+Z).

![Open Video Enhancer comparing the original and the enhanced picture of an 8 mm film](media/screenshot.jpg)

## Installing

Download the file for your platform from the
[latest release](https://github.com/spydon/open_video_enhancer/releases/latest).
Everything it needs is inside the application, there is nothing else to
install.

| Platform | Download                              | Runs on                                   |
| -------- | ------------------------------------- | ----------------------------------------- |
| macOS    | `...-macos.dmg` disk image            | macOS 12 or later, Apple silicon or Intel |
| Windows  | `...-windows-x64-setup.exe` installer | Windows 10 or 11, 64 bit                  |
| Linux    | `...-linux-x64.tar.gz` archive        | x86_64 with GTK 3 and glibc 2.35 or later |
| Linux    | `...-linux-amd64.deb` package         | Debian, Ubuntu and derivatives on x86_64  |
| Linux    | `...-linux-x64.flatpak` bundle        | x86_64 with Flatpak                       |
| Linux    | `...-x86_64.AppImage`                 | x86_64 with GTK 3 and glibc 2.35 or later |

- macOS: install it with [Homebrew](https://brew.sh),
  `brew install --cask spydon/tap/open-video-enhancer`, which also adds the
  command `open-video-enhancer`. Or open the DMG and drag Open Video Enhancer
  to the Applications folder. The application is signed and notarized by
  Apple, so it opens like any other application. Motion compensated noise removal needs macOS 15 or later, on older
  systems the application uses the other noise methods.
- Windows: install it from the
  [Microsoft Store](https://apps.microsoft.com/detail/9n6g5t27pnx4), or with
  `winget install 9N6G5T27PNX4`. Or run the installer: it installs for your user
  without asking for administrator rights, adds Open Video Enhancer to the Start
  menu and can be removed again from "Installed apps". The installer is not
  signed, so Windows may warn about it: choose "More info" and then "Run
  anyway".
- Linux: install it from [Flathub](https://flathub.org/apps/org.openvideoenhancer.OpenVideoEnhancer)
  with `flatpak install flathub org.openvideoenhancer.OpenVideoEnhancer`, from
  the [Snap Store](https://snapcraft.io/open-video-enhancer) with
  `sudo snap install open-video-enhancer`, on Arch Linux from the
  [AUR](https://aur.archlinux.org/packages/open-video-enhancer-bin) with
  `yay -S open-video-enhancer-bin`, or install the Debian package with
  `sudo apt install ./Open-Video-Enhancer-*-linux-amd64.deb`. The AppImage and
  the archive work anywhere: make the AppImage executable with
  `chmod +x Open_Video_Enhancer-*.AppImage` and start it, or extract the archive
  and start `open-video-enhancer/open_video_enhancer`. The
  Snap reaches removable drives after
  `sudo snap connect open-video-enhancer:removable-media`. The moving preview
  plays without sound, the exported movie has it.
- Learned upscaling needs a graphics processor it can use. Without one the
  ordinary enlargement is used.

Installed from Flathub, the Snap Store or the Microsoft Store, the application
is updated by them, installed with Homebrew, `brew upgrade` updates it, and
installed from the AUR, your AUR helper updates it.
Otherwise, when the application opens it asks GitHub for the latest release and shows a
notice with a download link when a newer version exists. Nothing about you or
your movies is sent, and without a connection the check is skipped silently.

## Building from source

- Flutter 3.50 or later, with Xcode on macOS, Visual Studio with the "Desktop
  development with C++" workload on Windows, and the
  [Linux build dependencies](https://docs.flutter.dev/platform-integration/linux/setup)
  of Flutter on Linux
- The tools, either the bundled set with `tool/fetch_tools.sh` (it downloads
  pinned, checksummed builds for the platform it runs on into `vendor/`, then
  run with `OPEN_VIDEO_ENHANCER_TOOLS=$PWD/vendor/Helpers`), or only
  [FFmpeg](https://ffmpeg.org) with libvidstab, on macOS with
  `brew install ffmpeg-full`. With only FFmpeg, everything works except motion
  compensated noise removal and learned upscaling.

On the 1st of every month, Dependabot updates the Dart packages and the GitHub
Actions, and `tool/update_tools.dart` updates the pinned tools, their checksums
and `THIRD_PARTY_NOTICES.md` in a pull request of its own (see
`.github/workflows/update-tools.yaml`).

## Running

```sh
flutter run -d macos   # or -d windows, -d linux
```

### From the command line

Started with arguments, the application enhances a movie without opening a
window:

```sh
open-video-enhancer "tape.mov"                         # picks a template, like the app does
open-video-enhancer -t vhs "tape.mov"                  # a built-in template or a saved preset
open-video-enhancer -t film --strength strong "reel.mp4"
open-video-enhancer -s settings.json -o "clean.mp4" "tape.mov"
open-video-enhancer --filter super8 --filter-strength 70 "reel.mp4"
open-video-enhancer --lut "my look.cube" "tape.mov"     # your own 3D LUT as the filter
```

`--template` (`-t`) takes a built-in template (`film`, `film16`, `vhs`,
`video8`, `dv`, `dvd`, `digitalCamera`, `recent`) or the name of a preset saved
in the app, and `--strength` (`gentle`, `balanced` or `strong`, balanced by
default) sets how strongly a built-in template is applied. `--settings` (`-s`) takes a JSON file with the settings, either as
an object of settings or as a saved preset with a name and settings; settings
that are left out keep their default. Without either, the template that fits
the movie best is chosen. `--output` (`-o`) defaults to the name of the movie
with `_enhanced` before its extension, next to it. The extension is kept when
that container can hold the chosen codec, otherwise it becomes the codec's own
(`.mp4` or `.mov`).

[`docs/settings.json`](docs/settings.json) is a settings file with every
setting, the built-in VHS template at balanced strength. Leave out the ones to
keep at their default. Amounts go from 0 to 100, adjustments from -100 to 100
and trims are percentages of the picture from 0 to 15:

| Setting                                              | In the app                                 | Values                                                      |
| ---------------------------------------------------- | ------------------------------------------ | ----------------------------------------------------------- |
| `denoise`                                            | Cleanup › Noise                            | amount                                                      |
| `denoiseQuality`                                     | Cleanup › Noise method                     | `fast`, `balanced`, `best`, `motion`                        |
| `chromaDenoise`                                      | Cleanup › Color noise                      | amount                                                      |
| `deblock`                                            | Cleanup › Compression blocks               | amount                                                      |
| `dustRemoval`                                        | Cleanup › Dust and scratches               | amount                                                      |
| `deflicker`                                          | Cleanup › Flicker                          | `true`, `false`                                             |
| `stabilize`                                          | Stabilize › Steadiness                     | amount                                                      |
| `stabilizeEdges`                                     | Stabilize › Moving edges                   | `zoom`, `fill`, `black`                                     |
| `keepTexture`                                        | Character › Keep texture                   | amount                                                      |
| `grain`                                              | Character › Add grain                      | amount                                                      |
| `removeDuplicateFrames`                              | Character › Original cadence               | `true`, `false`                                             |
| `recordedAt`                                         | Character › Recorded at                    | `asStored`, `fps16`, `fps18`, `fps24`                       |
| `outputHeight`                                       | Detail › Height                            | `original`, `h720`, `h1080`, `h1440`, `h2160`               |
| `learnedUpscale`                                     | Detail › Learned upscaling                 | amount                                                      |
| `clarity`, `sharpen`                                 | Detail › Clarity, Sharpen                  | amount                                                      |
| `restoreColors`                                      | Color › Restore colors                     | amount                                                      |
| `autoWhiteBalance`, `autoLevels`                     | Color › White balance, Levels              | amount                                                      |
| `warmth`, `brightness`, `contrast`, `saturation`, `midtones` | Color › Warmth, Brightness, Contrast, Saturation, Midtones | adjustment                              |
| `autoCrop`                                           | Frame › Black borders                      | `true`, `false`                                             |
| `trimTop`, `trimBottom`, `trimLeft`, `trimRight`     | Frame › Trim top, bottom, left, right      | trim                                                        |
| `deinterlace`                                        | Frame › Deinterlace                        | `auto`, `on`, `off`                                         |
| `rotation`                                           | Frame › Rotate                             | `none`, `clockwise`, `upsideDown`, `counterclockwise`       |
| `mirror`                                             | Frame › Mirror                             | `true`, `false`                                             |
| `displayAspect`                                      | Frame › Shape                              | `original`, `ratio4x3`, `ratio16x9`                         |
| `channels`                                           | Sound › Channels                           | `asRecorded`, `left`, `right`, `mix`                        |
| `removeRumble`                                       | Sound › Rumble                             | `true`, `false`                                             |
| `mainsHum`                                           | Sound › Mains hum                          | `off`, `automatic`, `hz50`, `hz60`                          |
| `hissReduction`                                      | Sound › Hiss                               | amount                                                      |
| `removeLineWhistle`                                  | Sound › Line whistle                       | `true`, `false`                                             |
| `quietPauses`                                        | Sound › Pauses                             | `true`, `false`                                             |
| `loudness`                                           | Sound › Loudness                           | `off`, `match`, `evenOut`                                   |
| `codec`                                              | Export format › Format                     | `h264`, `hevc`, `h264Hardware`, `hevcHardware`, `proRes`    |
| `quality`                                            | Export format › Quality                    | amount                                                      |
| `speed`                                              | Export format › Encoding                   | `fast`, `balanced`, `slow`                                  |
| `look`                                               | Filter › Filter                            | `none` or a filter, see [Filters](#filters)                 |
| `lookStrength`                                       | Filter › Strength                          | amount                                                      |
| `customLut`                                          | Filter › Your own LUT file                 | the path of a `.cube` file, used by `custom`                |

A preset saved in the app, with its `name` and `settings`, works as a settings
file too.

The Snap, the Debian package, the Microsoft Store and the Windows installer add
the command `open-video-enhancer`, and the AppImage is the command itself. On macOS, the Homebrew cask adds it, otherwise choose Install Command Line Tool…
in the application menu to add it, or run the binary inside the bundle,
`"Open Video Enhancer.app/Contents/MacOS/open_video_enhancer"`. On Windows the
command is a small console program, `windows/launcher`, that runs the windowed
application and waits for it, so that the prompt waits too.

During development the same command line runs with `dart run`:

```sh
dart run bin/enhance.dart -t film --set trimBottom=5.5 --set grain=10 "reel.mp4"
dart run bin/enhance.dart -t dv --start 60 --end 90 --compare "clip.mov"
```

`--set name=value` changes one setting on top of the template or the settings
file and can be given several times, `--start` and `--end` limit the part that
is enhanced, in seconds, `--compare` writes the original and the enhanced
picture side by side, `--filter` and `--filter-strength` choose a filter and
how strongly it is applied, `--lut` applies a `.cube` file as the filter, and
`--print-command` prints the FFmpeg commands instead
of running them. `--help` (`-h`) lists every option.

It prints what it found in the movie and, in a terminal, the progress of every
step on one line that is rewritten. When the output goes to a file or another
program, the progress is left out. The exit code is 0 when the movie was
written, 1 when enhancing failed, 64 for a wrong option, 65 for a movie or
settings file that can not be read, 66 for a file that does not exist, 69 when
FFmpeg is missing and 130 when it was stopped with Ctrl+C.

## What it does

Each movie is measured first: black borders around the picture, interlacing and
repeated frames (a 25 frames per second tape stored at 30 frames per second,
for example). The settings are then applied in this order:

| Step      | Settings                             | Done by                                         |
| --------- | ------------------------------------ | ----------------------------------------------- |
| Cadence   | Deinterlace, original cadence        | `bwdif`, `decimate`                             |
| Frame     | Rotate, mirror                       | `transpose`, `hflip`, `vflip`                   |
| Cleanup   | Compression blocks                   | `deblock`                                       |
| Frame     | Black borders, trim edges            | `cropdetect`, `crop`                            |
| Color     | Restore colors, measured per shot    | `scdet`, `colorcorrect`, `eq`, `sendcmd`        |
| Stabilize | Steadiness, moving edges             | `vidstabdetect`, `vidstabtransform`             |
| Cleanup   | Flicker                              | `deflicker`                                     |
| Cleanup   | Dust and scratches                   | `tmedian`, `maskedthreshold`                    |
| Color     | Automatic white balance              | `grayworld`                                     |
| Cleanup   | Noise, motion compensated            | MVTools in VapourSynth, two passes              |
| Cleanup   | Noise, other methods, color noise    | `atadenoise`, `hqdn3d`, `nlmeans`, `chromanr`   |
| Character | Keep texture                         | `blend` with the picture before denoising       |
| Color     | Levels, warmth, brightness, contrast | `normalize`, `colortemperature`, `eq`           |
| Detail    | Clarity, height                      | `unsharp`, `scale` (Lanczos)                    |
| Detail    | Learned upscaling                    | Real-ESRGAN, mixed with the Lanczos enlargement |
| Detail    | Sharpen                              | `cas`                                           |
| Filter    | Filter and its strength              | `lut3d`, `vignette`, `crop`                     |
| Character | Add grain                            | `noise`, `gblur`, `blend`                       |
| Sound     | Channels                             | `pan`                                           |
| Sound     | Rumble, mains hum, line whistle      | `highpass`, `bandreject`                        |
| Sound     | Hiss, quiet the pauses               | `afftdn` with a measured noise profile, `agate` |
| Sound     | Loudness                             | `dynaudnorm`, two pass `loudnorm`               |
| Speed     | Recorded at                          | `setpts`, `fps`, `asetrate`                     |

The camera motion is analyzed in a first pass and smoothed in a second one.
Stabilizing before the temporal filters also helps noise removal, because more
of the picture stays in place from frame to frame.

Motion compensated noise removal follows what moves in the picture, so it can
average many frames without smearing people or leaving ghosts. It is what the
film presets use, and it removes far more grain than the other methods.

Learned upscaling lets a neural network redraw fine detail such as eyes, hair
and edges when a movie is enlarged. It is off by default because it is slow,
about four times as long as the movie plays. Mixed half and half with the
ordinary enlargement it keeps the look of the original.

Restoring colors measures every shot before anything else is done. A first
pass writes small sample frames and finds the cuts, then the color of the
darkest and of the brightest parts of each shot is made neutral and its
brightness is stretched over the whole range. This works in YUV, before the
picture ever passes through RGB, so even a blue cast strong enough to push the
red channel below zero comes off without losing what was under it. Warm
casts are only partly removed, because lamplight indoors is part of how a
scene looked.

The sound is measured as well: the noise floor, a noise profile taken from a
quiet stretch, whether there is 50 or 60 Hz mains hum, and the loudness. The
cleanup is fitted to those measurements instead of using fixed values.

Keeping the character of the medium is the point of the "Character" settings:
"Keep texture" mixes some of the original grain or tape noise back in, "Add
grain" lays fine grain over the scaled picture so that it does not look
plastic, and "Original cadence" restores the frame rate the camera recorded at
instead of inventing new frames.

The hardware formats encode on the graphics processor, with the encoder that
works on the computer: VideoToolbox on macOS, NVENC on NVIDIA, Quick Sync on
Intel and AMF on AMD graphics. They are only offered when one of them works,
and a preset or settings file that asks for one on a computer without it is
encoded in software.

The first audio track is the one that is cleaned up. The other audio tracks,
the subtitles and the chapters are kept as they are, as far as the container
can hold them: an MP4 or MOV gets text subtitles in its own text format and
AAC for audio it can not hold, and MOV leaves out subtitles that are pictures.
Matroska (`.mkv`) keeps everything, including attached fonts.

## Filters

Filters give the finished movie a look, like the filters of a photo app. They
run after every other step, so noise removal and color restoration see the
original picture, and the preview shows them right away. The strength mixes
the look with the picture as it would be without it.

| Group           | Filters (`look` value)                                                                                         |
| --------------- | -------------------------------------------------------------------------------------------------------------- |
| Warm            | Golden hour (`goldenHour`), Sepia (`sepia`), Sunset (`sunset`)                                                  |
| Cool            | Nordic (`nordic`), Moonlight (`moonlight`), Arctic (`arctic`)                                                   |
| Vintage         | Faded (`faded`), Super 8 (`super8`), 1970s (`seventies`), Instant photo (`instant`)                             |
| Film            | Slide film (`slideFilm`), Negative film (`negativeFilm`), Cross-processed (`crossProcessed`)                    |
| Black and white | Neutral (`neutralBlackAndWhite`), High contrast (`highContrastBlackAndWhite`), Silvery (`silvery`), Noir (`noir`) |
| Cinematic       | Teal and orange (`tealAndOrange`), Bleach bypass (`bleachBypass`)                                               |
| Vivid           | Punchy (`punchy`)                                                                                              |
| Custom          | Your own LUT file (`custom`), a 3D LUT in a `.cube` file                                                       |

Every color grade is computed by the application and applied as a 3D LUT.
Super 8 also adds a vignette, grain and the weave of a film gate, and Instant
photo and Noir add a vignette. The `.cube` file of the custom filter is kept
while the application is open, but every launch starts without one.

## Presets

Any video can be enhanced, the presets only give a good starting point for
the medium it was recorded on. Every medium has a gentle, a balanced and a
strong preset, and every value can be changed afterwards. Stabilization is on
in all of them and gets steadier from gentle to strong.

| Medium                 | What the presets focus on                                                 |
| ---------------------- | ------------------------------------------------------------------------- |
| 8 mm and 16 mm film    | Grain (motion compensated) and flicker, color casts, scanned resolution   |
| VHS                    | Color noise, head switching noise at the bottom edge, tape hiss and hum   |
| Video8 and Hi8         | Color noise, head switching noise at the bottom edge, tape hiss and hum   |
| DV                     | Compression blocks and light noise, scaled to 1080 lines                  |
| DVD                    | Compression blocks, scaled to 1080 lines                                  |
| Early digital camera   | Heavy color noise and compression blocks from small sensors               |
| Phone or recent camera | Shaking, light noise and the sound, leaving a sharp picture mostly as is  |

Videos that fit none of these, such as screen recordings or downloaded clips,
can start from the closest preset, and the adjusted settings can be saved as a
preset of their own.

A film scan often shows the frame line at the top or bottom. It differs per
scan, so trim it with the "Frame" settings.

Film is often scanned at another frame rate than it was shot at, 8 mm at 16
or 18 frames per second scanned at 24 or 25, which makes everything move too
fast. "Recorded at" in the "Character" settings plays it back at the speed it
was shot at, keeping every frame and showing it for longer. Sound that was
recorded together with the film is slowed down with it, pitch included. The
presets leave it as stored, because the speed can not be measured from the
scan.

Rotating turns the picture right after deinterlacing, so the black borders,
the trims and the shape are those of the turned picture. A phone movie that
is marked as filmed upright is already shown upright and needs no rotating.

## Languages

The window follows the language of the system and falls back to English. The
language button in the top bar picks another language, or goes back to the
system language. The command line stays in English.

It is translated into Arabic, Bengali, Catalan, Chinese (Simplified and
Traditional), Czech, Danish, Dutch, Finnish, French, German, Greek, Hausa,
Hebrew, Hindi, Hungarian, Indonesian, Italian, Japanese, Korean, Malay,
Marathi, Norwegian (Bokmål), Persian, Polish, Portuguese, Romanian, Russian,
Spanish, Swedish, Telugu, Thai, Turkish, Ukrainian, Urdu and Vietnamese. The translations were made with AI, so corrections from people
who speak these languages are very welcome.

The texts are in [lib/l10n](lib/l10n), one ARB file per language, with English
in `app_en.arb` as the template. Its `@` entries say where a text is shown. To
improve a translation, edit `app_<language>.arb`. To add a language:

1. Copy `app_en.arb` to `app_<language>.arb`, set `@@locale`, leave out the
   `@` entries and translate every text. Keep the `{placeholders}` as they
   are, and keep technical terms in English where that is what people say in
   the language (LUT, codec names, Hz and dB, and the like).
2. Add the language, named in itself, to `appLanguages` in
   [lib/src/ui/l10n.dart](lib/src/ui/l10n.dart), and to
   [website/i18n/languages.json](website/i18n/languages.json) with a
   translation of the website in `website/i18n/<language>.json`. A script
   goes after an underscore in the app (`zh_Hant`) and after a hyphen on the
   website (`zh-Hant`).
3. Run `flutter gen-l10n` and `flutter test test/l10n_test.dart test/ui`,
   which check that every file has every text and that the window lays out
   in every language.

The website has its own texts, see [Website](#website). The texts of the
store listings are in the desktop entry and the metainfo in
[linux/packaging](linux/packaging), and in
[docs/store/listings.md](docs/store/listings.md) for the Microsoft Store.

## Tests

```sh
flutter test                                   # everything the installed tools allow
flutter test --exclude-tags ffmpeg             # without the tests that run ffmpeg
flutter test --exclude-tags vapoursynth        # without the tests that run VapourSynth
flutter test --exclude-tags realesrgan         # without the tests that run Real-ESRGAN
```

The VapourSynth and Real-ESRGAN tests are skipped when the bundled tools are
not found.

## Releasing

Releases are made with [Melos](https://melos.invertase.dev) from
[Conventional Commits](https://www.conventionalcommits.org), so commit messages
start with a type such as `feat:` or `fix:`. To make a release, run the
"Prepare release" workflow from the Actions tab. It works out the next version
from the commits since the last release, updates `pubspec.yaml` and
`CHANGELOG.md`, and opens a pull request. When that pull request is merged, a
workflow builds the application for macOS, Windows and Linux, packages it as a
DMG, a Windows installer, a tar archive, a Debian package, a Flatpak bundle and
an AppImage, and publishes a GitHub release with the changelog and all of them
attached. The release tag is only created with the GitHub release, so a failed
build leaves no tag behind. "Re-run failed jobs" builds the same commit again,
which helps when a job failed by chance; to ship a fix, merge it and prepare a
new release. The "CI" workflow builds and verifies the application on every
pull request, along with the Debian package and the AppImage.

### Homebrew

The cask is in [spydon/homebrew-tap](https://github.com/spydon/homebrew-tap).
For releases that are not prereleases, the release workflow sets its version
and the checksum of the released DMG and pushes the change to the tap. This
needs a `HOMEBREW_TAP_TOKEN` secret: a fine-grained token with read and write
access to the contents of that repository only.

### Linux packages

All Linux packages are made from the same bundle as the tar archive. The
desktop entry and the AppStream metainfo are in [linux/packaging](linux/packaging);
`tool/install_linux_desktop_files.sh` writes them, with the release, into
`share/` of the bundle. From there:

- `tool/build_deb.sh` builds the Debian package, which installs into
  `/opt/open-video-enhancer`.
- `tool/build_appimage.sh` builds the AppImage with a pinned
  [appimagetool](https://github.com/AppImage/appimagetool) and
  [runtime](https://github.com/AppImage/type2-runtime). Its arguments are
  passed on, so the AppImage is the command line too.
- `tool/flatpak_manifest.sh` writes the Flatpak manifest, on the GNOME runtime,
  with the archive as its source. The release workflow builds the `.flatpak`
  bundle from it and, for releases that are not prereleases, commits the
  manifest pointing at the released archive to the
  `flathub/org.openvideoenhancer.OpenVideoEnhancer` repository, which makes
  Flathub build and publish it. This needs a `FLATHUB_TOKEN` secret: a token
  that can push to that repository. The first submission to Flathub is a pull
  request to [flathub/flathub](https://github.com/flathub/flathub) made by
  hand, with the manifest and `flathub.json` that the script writes.
- `tool/stage_snap.sh` lays out a snapcraft project from
  [linux/packaging/snap/snapcraft.yaml](linux/packaging/snap/snapcraft.yaml).
  The release workflow builds the Snap and publishes it to the `stable`
  channel, prereleases to `beta`. This needs a `SNAPCRAFT_STORE_CREDENTIALS`
  secret from `snapcraft export-login --snaps open-video-enhancer --acls
  package_access,package_push,package_update,package_release -`, and the name
  `open-video-enhancer` registered with `snapcraft register`.
- `tool/aur_package.sh` writes the PKGBUILD of the
  [open-video-enhancer-bin](https://aur.archlinux.org/packages/open-video-enhancer-bin)
  AUR package from [linux/packaging/aur/PKGBUILD](linux/packaging/aur/PKGBUILD),
  with the archive as its source. For releases that are not prereleases, the
  release workflow builds and installs the package in an Arch Linux container
  and pushes the PKGBUILD and `.SRCINFO` to the AUR. This needs an
  `AUR_SSH_PRIVATE_KEY` secret: the private half of an SSH key whose public
  half is added to the AUR account that maintains the package.

Without these secrets the publishing is skipped with a warning. Inside a
Flatpak or a Snap the application does not ask GitHub for updates.

The Windows installer is made with [Inno Setup](https://jrsoftware.org/isinfo.php)
from [windows/installer.iss](windows/installer.iss). On Windows, in Git Bash,
`tool/build_installer.sh <bundle> <installer.exe>` builds it from a bundle
prepared with `tool/bundle_tools.sh`.

For the Microsoft Store, the release workflow also builds an MSIX package and
keeps it as the `microsoft-store-package` artifact of the run, ready to upload
in Partner Center, where the Store signs it. That build is made with
`--dart-define=OPEN_VIDEO_ENHANCER_MICROSOFT_STORE=true`, which leaves updates
to the Store instead of checking GitHub. It needs the repository variables
`MICROSOFT_STORE_IDENTITY_NAME`, `MICROSOFT_STORE_PUBLISHER` and
`MICROSOFT_STORE_PUBLISHER_DISPLAY_NAME` from "Product identity" in Partner
Center, and is skipped for prereleases. `tool/build_store_package.sh` builds the
package on Windows.

## Website

[openvideoenhancer.org](https://openvideoenhancer.org) is plain HTML, CSS and
JavaScript in [website](website). `website/build.sh` fills in the macOS,
Windows and Linux download links of the latest release and writes the site to
`website/dist`. The "Website"
workflow builds it on every change and after every release, and commits the
result to the `website` branch. Cloudflare Pages serves that branch as it is,
without a build command.

The site is translated into the same languages as the application. English
is at the root and every other language in a folder of its own, such as
`/sv/`. The texts are in [website/i18n](website/i18n), one JSON file per
language with English in `en.json`, and the picture of the application on the
page takes its texts from the application's own ARB files. The first visit
to the English page goes to the visitor's browser language, and the language
menu remembers the choice.

## Privacy policy

Open Video Enhancer works on your computer only. Your movies, settings and
anything about you never leave it. The one connection it makes on its own is
the check for a newer version when it opens, which asks GitHub for the latest
release of this repository and sends nothing else. The version from the
Microsoft Store makes no connections at all, the Store updates it. Downloading
the application from GitHub is subject to the
[GitHub privacy statement](https://docs.github.com/site-policy/privacy-policies/github-general-privacy-statement),
and from the Microsoft Store to the
[Microsoft privacy statement](https://privacy.microsoft.com/privacystatement).

## Credits

Open Video Enhancer only arranges the work. The work itself is done by these
open source projects, which are bundled with the application. Thank you to
everyone who builds them.

| Project                                                                         | By                                 | Used for                                           |
| ------------------------------------------------------------------------------- | ---------------------------------- | -------------------------------------------------- |
| [FFmpeg](https://ffmpeg.org)                                                    | The FFmpeg developers              | Analysis, every picture and sound filter, encoding |
| [FFmpeg static builds](https://ffmpeg.martin-riedl.de)                          | Martin Riedl                       | The FFmpeg build bundled on macOS and Linux        |
| [FFmpeg Windows builds](https://www.gyan.dev/ffmpeg/builds/)                    | Gyan Doshi                         | The FFmpeg build bundled on Windows                |
| [vid.stab](https://github.com/georgmartius/vid.stab)                            | Georg Martius                      | Two pass stabilization inside FFmpeg               |
| [x264](https://www.videolan.org/developers/x264.html)                           | VideoLAN and the x264 developers   | H.264 encoding                                     |
| [x265](https://www.x265.org)                                                    | MulticoreWare and contributors     | HEVC encoding                                      |
| [Real-ESRGAN](https://github.com/xinntao/Real-ESRGAN)                           | Xintao Wang and contributors       | Learned upscaling models                           |
| [Real-ESRGAN ncnn Vulkan](https://github.com/xinntao/Real-ESRGAN-ncnn-vulkan)   | Xintao Wang and contributors       | Running those models on the graphics processor     |
| [ncnn](https://github.com/Tencent/ncnn)                                         | Tencent and contributors           | Neural network inference inside Real-ESRGAN        |
| [Upscayl custom models](https://github.com/upscayl/custom-models)               | The Upscayl team                   | Converted general purpose Real-ESRGAN models       |
| [VapourSynth](https://www.vapoursynth.com)                                      | Fredrik Mellbin and contributors   | Frame server for motion compensated filtering      |
| [MVTools](https://github.com/dubhatervapoursynth/vapoursynth-mvtools)           | dubhater and the MVTools authors   | Motion compensated grain removal                   |
| [BestSource](https://github.com/vapoursynth/bestsource)                         | Fredrik Mellbin and contributors   | Frame accurate decoding for VapourSynth            |
| [FFTW](https://www.fftw.org)                                                    | Matteo Frigo and Steven G. Johnson | Fourier transforms inside MVTools                  |
| [CPython](https://www.python.org)                                               | The Python Software Foundation     | Runs VapourSynth scripts                           |
| [python-build-standalone](https://github.com/astral-sh/python-build-standalone) | Astral and Gregory Szorc           | The relocatable Python build that is bundled       |

The application itself is built with [Flutter](https://flutter.dev) and the
packages [file_selector](https://pub.dev/packages/file_selector),
[desktop_drop](https://pub.dev/packages/desktop_drop) and
[video_player](https://pub.dev/packages/video_player). Releases are versioned
with [Melos](https://melos.invertase.dev).

Versions, licenses and the origin of every bundled
component are listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md), with
the license texts in [licenses](licenses).

## License

[MIT](LICENSE). The bundled tools keep their own licenses.
