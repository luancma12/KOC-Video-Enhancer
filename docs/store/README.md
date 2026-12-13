# Microsoft Store listing

What was entered in Partner Center for the first Microsoft Store submission
(version 1.2.0), kept here so that later submissions can start from it. The
package itself is the `microsoft-store-package` artifact of the release
workflow run, see "Releasing" in the [README](../../README.md).

## Pricing and availability

- Markets: all markets
- Visibility: public audience, discoverable in the Store
- Pricing: free, no free trial
- Publish date: as soon as the submission passes certification

## Properties

- Category: Photo & video
- Privacy policy URL: https://github.com/spydon/open_video_enhancer#privacy-policy,
  or https://openvideoenhancer.org/privacy.txt now that the website has one
- Website: https://openvideoenhancer.org
- Support contact: https://github.com/spydon/open_video_enhancer/issues
- System requirements: a graphics processor with Vulkan is recommended, for
  learned upscaling, the application works without one

## Age ratings

Category "Utility, productivity, communication or other" in the IARC
questionnaire, every question answered no.

## Store listing (English, United States)

The listing in the other languages of the application is in
[listings.md](listings.md).

### Short description

Your home movies, gently restored. Clean up old film, VHS and DV: steady the
shaking, calm the grain and flicker, bring back faded colors and clear up the
sound, without losing the look they were recorded with. Free, offline and open
source.

### Description

Open Video Enhancer cleans up the picture and the sound of any video without
removing the look of the medium it was recorded on.

It steadies shaking, removes noise, flicker, dust and color casts, restores
faded colors shot by shot, and takes hum and hiss out of the sound and evens out
its loudness. Learned upscaling can make old footage larger and sharper on
computers with a capable graphics processor.

Open or drop a movie, pick a preset and how strongly to enhance it, and adjust
any setting while comparing the original and the enhanced picture with a
draggable divider. Then export the enhanced movie. The original file is never
changed.

Presets are included for 8 mm and 16 mm film, VHS, Video8 and Hi8, DV, DVD,
early digital cameras and recent phones and cameras. The app suggests the
preset that fits each movie, and you can save your own adjusted settings as
presets.

Everything happens on your computer. Your movies and settings never leave it,
and the app makes no network connections.

Open Video Enhancer is free and open source under the MIT license. It is built
on FFmpeg, vid.stab, x264, x265, Real-ESRGAN, ncnn, VapourSynth, MVTools,
BestSource, FFTW and Python. Source code:
https://github.com/spydon/open_video_enhancer

### What's new in this version

First release in the Microsoft Store. Restores the colors and tonal range of
every shot, suggests the preset that fits each movie, and lets you pick presets
from a list and save your own.

### Product features

1. Steadies shaking footage
2. Removes noise, flicker, dust and scratches
3. Restores faded colors and tonal range shot by shot
4. Removes hum, hiss and rumble and evens out the loudness
5. Learned upscaling on the graphics processor
6. Presets for 8 mm and 16 mm film, VHS, Hi8, DV, DVD and phones
7. Compare the original and the enhanced picture side by side
8. Save your own presets
9. Works offline, your movies never leave your computer
10. Free and open source

### Search terms

1. video restoration
2. home movies
3. VHS
4. 8mm film
5. video denoise
6. video stabilizer
7. video upscaler

### Copyright and trademark info

Copyright (c) 2026 Lukas Klingsbo

### Additional license terms

The text of [LICENSE](../../LICENSE), followed by:

> THIRD PARTY COMPONENTS
>
> The application includes open source components under their own licenses:
> FFmpeg (GPL 3.0 or later), MVTools and FFTW (GPL 2.0 or later), VapourSynth
> (LGPL 2.1 or later), CPython (Python Software Foundation License 2.0),
> Real-ESRGAN ncnn Vulkan and BestSource (MIT) and the Real-ESRGAN models
> (BSD 3-Clause). Their license texts and notices are installed with the
> application in the resources\licenses folder. The full list, with where to
> get the corresponding source code, is at
> https://github.com/spydon/open_video_enhancer/blob/main/THIRD_PARTY_NOTICES.md

### Images

The Store takes PNG files only.

| Field                | File                                                                                               | Notes                                                                      |
| -------------------- | -------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------- |
| Screenshot (desktop) | [media/screenshot.jpg](../../media/screenshot.jpg), converted to PNG                               | Caption and alt text below                                                 |
| Trailer              | [media/promo/Open Video Enhancer promo.mp4](../../media/promo/Open%20Video%20Enhancer%20promo.mp4) | 1920x1080, 32 seconds                                                      |
| Trailer thumbnail    | [trailer-thumbnail-1920x1080.png](../../media/microsoft-store/trailer-thumbnail-1920x1080.png)     | The title card at 3.5 seconds, caption "Your home movies, gently restored" |
| 16:9 super hero art  | [hero-16x9-3840x2160.png](../../media/microsoft-store/hero-16x9-3840x2160.png)                     | No text, the Store puts the product name over it                           |
| 1:1 app tile icon    | [app-tile-icon-300x300.png](../../media/microsoft-store/app-tile-icon-300x300.png)                 |                                                                            |
| 1:1 box art          | [box-art-1x1-1080x1080.png](../../media/microsoft-store/box-art-1x1-1080x1080.png)                 |                                                                            |
| 2:3 poster art       | [poster-art-2x3-720x1080.png](../../media/microsoft-store/poster-art-2x3-720x1080.png)             |                                                                            |

Screenshot caption: Comparing the original and the enhanced picture of an 8 mm
film

Screenshot alt text: Open Video Enhancer showing a frame of an 8 mm home movie
of a gingerbread house, split by a draggable divider. The original half on the
left is grainy with a strong blue color cast; the enhanced half on the right
shows the brown gingerbread, colorful candy and white icing in natural colors.
A settings panel on the right shows the suggested 8 mm film preset at Balanced
strength, with sliders for noise, stabilization and grain.

The screenshot is taken from the running application at twice the size of its
1440 by 900 window, on the gingerbread house at 5:30 of the reel.

The art is made from the 1024 pixel macOS icon with FFmpeg, on the dark brown
of the icon's frame:

```sh
icon=macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_1024.png
art() { # width height icon-size output
  ffmpeg -y -f lavfi -i "color=c=0x1f1914:s=$1x$2" -i "$icon" \
    -filter_complex "[1]scale=$3:$3:flags=lanczos[i];[0][i]overlay=(W-w)/2:(H-h)/2" \
    -frames:v 1 "media/microsoft-store/$4"
}
ffmpeg -y -i "$icon" -vf scale=300:300:flags=lanczos media/microsoft-store/app-tile-icon-300x300.png
art 1080 1080 900 box-art-1x1-1080x1080.png
art 720 1080 620 poster-art-2x3-720x1080.png
art 3840 2160 1400 hero-16x9-3840x2160.png
ffmpeg -y -ss 3.5 -i "media/promo/Open Video Enhancer promo.mp4" -frames:v 1 \
  media/microsoft-store/trailer-thumbnail-1920x1080.png
ffmpeg -y -i media/screenshot.jpg screenshot.png
```

## Submission options

### Why the runFullTrust capability is needed

Open Video Enhancer is a Win32 desktop application built with Flutter and
packaged as MSIX, so it starts with the Windows.FullTrustApplication entry
point, which requires runFullTrust.

The app restores old videos by running open source command-line tools that are
bundled inside the package, as child processes:

- FFmpeg (helpers\ffmpeg.exe, helpers\ffprobe.exe) analyzes the video the user
  opens, renders the preview and exports the enhanced movie.
- Real-ESRGAN ncnn Vulkan (helpers\realesrgan-ncnn-vulkan.exe) performs
  optional learned upscaling on the GPU.
- A bundled Python runtime (resources\python\python.exe) runs VapourSynth with
  the MVTools plugin for motion compensated noise removal.

These tools run only on video files the user picks in the open and save dialogs
or drops on the window, and they write temporary frames to the user's temp
folder and the exported movie to the location the user chooses. Settings are
stored in the user's AppData folder.

The app does not install drivers or services, does not need administrator
rights, does not change system settings and makes no network connections.
Updates are delivered only through the Microsoft Store.

### Notes for certification

Open Video Enhancer is a desktop video restoration application built with
Flutter.

runFullTrust: The app is a packaged Win32 desktop application. It processes
video files that the user picks, by running open source command-line tools
bundled inside the package as child processes: FFmpeg (helpers\ffmpeg.exe,
helpers\ffprobe.exe), Real-ESRGAN ncnn Vulkan for upscaling on the GPU, and
VapourSynth with the MVTools plugin running on a bundled Python runtime
(resources\python\python.exe). These tools need the full trust desktop
environment to start. The app has no network access and makes no connections;
updates come only from the Store.

Open source components: The app is MIT licensed. The bundled FFmpeg build is
GPL licensed. All license texts and the third-party notices are included in the
package, in resources\licenses (THIRD_PARTY_NOTICES.md and one file per
component). Source for the app: https://github.com/spydon/open_video_enhancer

How to test: Start the app, choose "Open movie" (or drop a video file on the
window), pick a preset for the kind of video, drag the divider to compare the
original and the enhanced picture, then export. Any short MP4 or MOV file
works. Learned upscaling needs a Vulkan capable GPU; without one the app uses
ordinary scaling and works the same otherwise.
