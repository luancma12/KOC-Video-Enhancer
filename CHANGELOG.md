## 1.11.0+17

 - **FIX**: read the size of a phone movie that is filmed upright. ([d789ec6c](https://github.com/spydon/open_video_enhancer/commit/d789ec6c2abfb495e063cac160842d67cd53b732))
 - **FIX**: encode the hardware formats with the encoder that works on the computer. ([fcca60ef](https://github.com/spydon/open_video_enhancer/commit/fcca60ef846bc644c6235cb9b37cdad33ed86a35))
 - **FIX**: do not remember the custom filter file between launches. ([ad17662d](https://github.com/spydon/open_video_enhancer/commit/ad17662d1d1ddfa9b5d8e7d9b89d3fa1e271c268))
 - **FEAT**: undo and redo changes of the settings. ([08adc16c](https://github.com/spydon/open_video_enhancer/commit/08adc16cf5e90e15e9622cb6db0f2a9778da6cd5))
 - **FEAT**: rotate and mirror the picture, correct its shape, play film at the speed it was shot at and pick the sound channels. ([3a96f4ba](https://github.com/spydon/open_video_enhancer/commit/3a96f4bae59751db71f8299d5138bc769c6d4540))
 - **FEAT**: keep the other audio tracks, the subtitles and the chapters. ([83a09578](https://github.com/spydon/open_video_enhancer/commit/83a09578de55d7cd9516bd0bb49c4f7e2770bab1))
 - **FEAT**: translate into 13 more languages. ([7e42ffc6](https://github.com/spydon/open_video_enhancer/commit/7e42ffc62db8d5cf527c9eef064f95a4a607da15))
 - **FEAT**: translate the website into the languages of the application. ([02ccca8f](https://github.com/spydon/open_video_enhancer/commit/02ccca8ff25de036b2d36284bbd7323d9c85484b))
 - **FEAT**: translate the application into 23 languages. ([7c0d3759](https://github.com/spydon/open_video_enhancer/commit/7c0d37595ac2ca4aa3422606d0edde2912ea1fea))
 - **FEAT**: add filters that give a video a look. ([8216e8be](https://github.com/spydon/open_video_enhancer/commit/8216e8bed4f56bfcfb94ceaebb89189485888013))

## 1.10.0+16

 - **FIX**: build the Flatpak on the runner, as the Flatpak container cannot update its runtime. ([eeca834c](https://github.com/spydon/open_video_enhancer/commit/eeca834c0050120490ab89a260b22e0a10bb783b))
 - **FIX**: only add the Ubuntu archive when apt-get update loaded none. ([9b45e6e8](https://github.com/spydon/open_video_enhancer/commit/9b45e6e83d468ceab7c525291ae6b74fcad6bdec))
 - **FEAT**: show icons next to every link in the website header. ([6ad27e1e](https://github.com/spydon/open_video_enhancer/commit/6ad27e1ed33c3f9c94038f4e35d22e8e79c748b4))
 - **FEAT**: show the GitHub logo next to the Source code link in the website header. ([0c54ff4e](https://github.com/spydon/open_video_enhancer/commit/0c54ff4e24bf362a8ddbf7fd27a975598fde7eab))
 - **FEAT**: publish the Linux archive to the AUR as open-video-enhancer-bin. ([f4bacdad](https://github.com/spydon/open_video_enhancer/commit/f4bacdad08aee331d9493ee17c362ceaa32997ff))
 - **FEAT**: publish the macOS application to a Homebrew tap. ([597d41b4](https://github.com/spydon/open_video_enhancer/commit/597d41b4a00db324ab5d98825a6daa3c56c86125))

## 1.9.0+15

 - **FIX**: only add the Ubuntu archive when apt-get update loaded none. ([9b45e6e8](https://github.com/spydon/open_video_enhancer/commit/9b45e6e83d468ceab7c525291ae6b74fcad6bdec))
 - **FEAT**: publish the Linux archive to the AUR as open-video-enhancer-bin. ([f4bacdad](https://github.com/spydon/open_video_enhancer/commit/f4bacdad08aee331d9493ee17c362ceaa32997ff))
 - **FEAT**: publish the macOS application to a Homebrew tap. ([597d41b4](https://github.com/spydon/open_video_enhancer/commit/597d41b4a00db324ab5d98825a6daa3c56c86125))

## 1.8.0+14

 - **FIX**(macos): sign the application without get-task-allow so Apple notarizes it. ([4c72a366](https://github.com/spydon/open_video_enhancer/commit/4c72a366a48cfb96fb598914b702739213ef8ee7))
 - **FEAT**: sign the macOS application with a Developer ID and notarize the DMG. ([b3243dce](https://github.com/spydon/open_video_enhancer/commit/b3243dce592cfdcf72ebdef4359f1a63f385169a))

## 1.7.0+13

 - **FEAT**: sign the macOS application with a Developer ID and notarize the DMG. ([b3243dce](https://github.com/spydon/open_video_enhancer/commit/b3243dce592cfdcf72ebdef4359f1a63f385169a))

## 1.6.4+12

 - **FIX**(linux): depend on the OpenGL ES library that the application renders with. ([68b3f875](https://github.com/spydon/open_video_enhancer/commit/68b3f8757dc1c73858f0acf09f3eeb80ccca196a))
 - **FIX**(linux): build against the GLib of Ubuntu 22.04 so the application starts there. ([3680c592](https://github.com/spydon/open_video_enhancer/commit/3680c592df817e2254f166e73c918ee3d5330e79))

## 1.6.3+11

 - **FIX**(linux): leave SingleMainWindow out of the desktop file of the AppImage. ([c5549e11](https://github.com/spydon/open_video_enhancer/commit/c5549e11ca6a44478996ee2888297cba7b5538b9))
 - **FIX**(linux): name the AppImage after the AppImage catalog convention. ([d43cb172](https://github.com/spydon/open_video_enhancer/commit/d43cb1727775fbdec6e5df9b08bbb0fd97207909))
 - **DOCS**: explain what re-running a failed release does. ([14e1e5f4](https://github.com/spydon/open_video_enhancer/commit/14e1e5f4af8ed4b56175a779d0c5c25a0f8bcc9e))

## 1.6.2+10

 - **FIX**(linux): let snapcraft write the Snap into its project directory. ([47759202](https://github.com/spydon/open_video_enhancer/commit/4775920296e78d641ccce8d87209a1e68d2e97f2))

## 1.6.1+9

 - **FIX**(linux): write the Snap inside the snapcraft project directory. ([c0f6ef8e](https://github.com/spydon/open_video_enhancer/commit/c0f6ef8e938e069c0f214183d38cbe92875fe264))

## 1.6.0+8

 - **FIX**(linux): make AppRun of the AppImage executable. ([0f7d83a1](https://github.com/spydon/open_video_enhancer/commit/0f7d83a12978bb9d4bab7ecffc3bc3fd7903716e))
 - **FIX**(windows): keep redirected command line output out of the console. ([201db733](https://github.com/spydon/open_video_enhancer/commit/201db733020f8dcf47c7ddb2bd2b09d48ca25d70))
 - **FEAT**(linux): build an AppImage in the release pipeline and link it on the website. ([8a1f94be](https://github.com/spydon/open_video_enhancer/commit/8a1f94be65497d1bb6b458d5bc00b2d6f5362c0a))
 - **FEAT**: print progress only to a terminal, and add an example settings file. ([2b2842fa](https://github.com/spydon/open_video_enhancer/commit/2b2842faf1b2e9cbcc1558610f6c99f94651f1f6))
 - **FEAT**: print the command line progress line by line outside a terminal. ([b79311d3](https://github.com/spydon/open_video_enhancer/commit/b79311d334a2a653e2db7d29c340c889cbd63ed0))
 - **FEAT**(windows): add an open-video-enhancer console command that waits for the application. ([c6eb0c0d](https://github.com/spydon/open_video_enhancer/commit/c6eb0c0d33d5f65e54ea3af2a44ee73fb421ee1a))
 - **FEAT**(macos): add Install Command Line Tool to the application menu. ([f932b49a](https://github.com/spydon/open_video_enhancer/commit/f932b49a6344ace1050330e5ae89c9f2f91a1002))
 - **FEAT**: add an open-video-enhancer command alias to the Microsoft Store package. ([dac9c52b](https://github.com/spydon/open_video_enhancer/commit/dac9c52b6e04c974e2c22ff9bc82a4f680afa1b4))
 - **FEAT**: enhance from the command line without a window. ([28700d49](https://github.com/spydon/open_video_enhancer/commit/28700d49300e013d534f4542cddafe55461c8e60))
 - **FEAT**(website): one download card per OS with Snap Store, deb and Flatpak links. ([bffb0eb4](https://github.com/spydon/open_video_enhancer/commit/bffb0eb43fbe20e14e931580355a888d2910d52e))
 - **DOCS**(website): drop the paragraph about output and exit codes. ([3a009fec](https://github.com/spydon/open_video_enhancer/commit/3a009fecf1f706f47d752c9741441c345a48c8ec))
 - **DOCS**(website): shorten the Flatpak and Debian/Ubuntu download labels. ([221124a6](https://github.com/spydon/open_video_enhancer/commit/221124a61a0f728bbb96a20fc9cf2a417a529c41))
 - **DOCS**(website): add a section on using the application from the command line. ([453becc8](https://github.com/spydon/open_video_enhancer/commit/453becc8c579f8099c8a8710837d8f8a7a6735b0))

## 1.5.0+7

 - **FEAT**: add an export queue with pausing and reordering. ([643fcc7b](https://github.com/spydon/open_video_enhancer/commit/643fcc7b905999c2bc04b4b5d7afff26a78a168b))

## 1.4.1+6

 - **FIX**: keep the noise removal script when the Linux preview plays as frames. ([049b8d93](https://github.com/spydon/open_video_enhancer/commit/049b8d9356dc31f1052dc3c0b1319cd37f3da511))
 - **FIX**: show movies with upper case extensions in the Linux open dialog. ([c26d06e7](https://github.com/spydon/open_video_enhancer/commit/c26d06e7e04fa66845629fdaa67c7d2eca7ec4cf))
 - **FIX**: add the Ubuntu archive on Linux runners that come without it. ([d9a1b914](https://github.com/spydon/open_video_enhancer/commit/d9a1b9148d69b3bf86c59ee913cb5fe9e53f7dfa))
 - **DOCS**: link to Open Video Enhancer in the Microsoft Store. ([6fe4dc29](https://github.com/spydon/open_video_enhancer/commit/6fe4dc299932b3b2b41146a50823f78ed2cd8d87))

## 1.4.0+5

 - **FEAT**: run the macOS application with its bundled tools on Intel Macs. ([1295216c](https://github.com/spydon/open_video_enhancer/commit/1295216c0724c17adde59ce4d20d9d045c7c4ac1))
 - **FEAT**: show the version and the licenses of the bundled tools in an about dialog. ([2da4fc92](https://github.com/spydon/open_video_enhancer/commit/2da4fc92cba36399e448717ca1b32ba0f6c6f819))
 - **DOCS**: show the current color restoration in the screenshot. ([27538618](https://github.com/spydon/open_video_enhancer/commit/2753861853e5ae28a24344e97182087217d9b4be))
 - **DOCS**: keep the Microsoft Store listing and its images. ([d921f034](https://github.com/spydon/open_video_enhancer/commit/d921f0343011fff399e00eb867f3a3981a93c45d))

## 1.3.0+4

 - **FEAT**: add a plain privacy policy to the website. ([df5c0a15](https://github.com/spydon/open_video_enhancer/commit/df5c0a159bc7967da5421d834161397071a4fedd))
 - **FEAT**: build deb, Flatpak and Snap packages and publish to Flathub and the Snap Store ([#4](https://github.com/spydon/open_video_enhancer/issues/4)). ([b85daff4](https://github.com/spydon/open_video_enhancer/commit/b85daff4ad9b076ec2422692a770c88d194fc5c9))
 - **DOCS**: make clear that any video can be enhanced, with presets for many old formats. ([3a951360](https://github.com/spydon/open_video_enhancer/commit/3a951360e681bc480dee57f9d014c7beb2fcbc64))

## 1.2.0+3

 - **FIX**: offer learned upscaling for film without warning against it. ([5844f72f](https://github.com/spydon/open_video_enhancer/commit/5844f72fdc36a746b3b06ada8bdedfcb124b32be))
 - **FIX**: extract the bundled tools with 7z where unzip is missing. ([de2e542c](https://github.com/spydon/open_video_enhancer/commit/de2e542cb93c6dc329c47f78db296693a76b6adc))
 - **FIX**: version website asset links so cached files never outlive a deploy. ([4e013d8e](https://github.com/spydon/open_video_enhancer/commit/4e013d8e9d976e6113b9ce15355d74754535e552))
 - **FIX**: include the FFmpeg license notes that the notices refer to. ([eaf90467](https://github.com/spydon/open_video_enhancer/commit/eaf90467f3f9afb6ad102b226cebac444e92d1dc))
 - **FEAT**: suggest the preset that fits each movie. ([b6bfb87d](https://github.com/spydon/open_video_enhancer/commit/b6bfb87df254131ae58aef0bd1ede4646295d310))
 - **FEAT**: show the author, website and repository in the about panel. ([cc9bca9d](https://github.com/spydon/open_video_enhancer/commit/cc9bca9d81dd4d11ac2da9f1388076d459db62bb))
 - **FEAT**: pick presets from a list and save your own. ([ab671aa2](https://github.com/spydon/open_video_enhancer/commit/ab671aa2be5cbbdceae9e5504f68da17b9366d7b))
 - **FEAT**: restore the colors and the tonal range of every shot. ([f25bd6cd](https://github.com/spydon/open_video_enhancer/commit/f25bd6cd14c9650417dbd83ccd7bde509985f235))
 - **FEAT**: build a Microsoft Store package of the Windows application. ([1d926410](https://github.com/spydon/open_video_enhancer/commit/1d926410d461cd1db97fec1435057e0620c3d92f))
 - **FEAT**: prepare signing of the Windows release with SignPath. ([90a09a99](https://github.com/spydon/open_video_enhancer/commit/90a09a991ee0d4f91b4960ed60c42955668a1e0a))
 - **FEAT**: show the comparison clip inside an application frame on the website. ([d5a8777f](https://github.com/spydon/open_video_enhancer/commit/d5a8777f275535b94379d7f1a207610bdf47d859))
 - **FEAT**: ship a Windows installer instead of a zip archive. ([a4c22332](https://github.com/spydon/open_video_enhancer/commit/a4c22332f67d075dea0b19da2793b63b89d5e102))
 - **FEAT**: compare the original and the enhanced film in a playing clip on the website. ([92e886f1](https://github.com/spydon/open_video_enhancer/commit/92e886f1dac13d0370b5856bbcdf43a2a610a92d))
 - **FEAT**: credit the author on the website. ([f79eeefa](https://github.com/spydon/open_video_enhancer/commit/f79eeefa2a1c3d8023501cb8352df10c0dd72547))
 - **FEAT**: tell about a newer release when the application opens. ([b1cd5d6f](https://github.com/spydon/open_video_enhancer/commit/b1cd5d6fcf9f58856711e1af58e6967af80877fc))
 - **DOCS**: add the promo video. ([c8b3858c](https://github.com/spydon/open_video_enhancer/commit/c8b3858ca4c3231e161be7b73d28b449755feab3))

## 1.1.0+2

 - **FIX**: stabilize more firmly without exposing the picture edges. ([db48bf11](https://github.com/spydon/open_video_enhancer/commit/db48bf113c868840403e58e6c3b019625b682046))
 - **FEAT**: add learned upscaling for tapes with Real-ESRGAN. ([7f619c92](https://github.com/spydon/open_video_enhancer/commit/7f619c921148d37c98d16a8e89e7733b2319910f))
 - **FEAT**: build Linux and Windows applications. ([5b3abcad](https://github.com/spydon/open_video_enhancer/commit/5b3abcadc9192ff6de7846d5ec2a97317742f75c))
 - **FEAT**: remove film grain with motion compensated denoising. ([84cac04c](https://github.com/spydon/open_video_enhancer/commit/84cac04c452c47d1d39734e7d02e421c9071d480))
 - **FEAT**: add the openvideoenhancer.org website. ([9829a425](https://github.com/spydon/open_video_enhancer/commit/9829a42558812791022adf47bd8ea9e38ca9b3d8))
 - **FEAT**: clean the sound with measured noise, hum and loudness settings. ([c2b7dee9](https://github.com/spydon/open_video_enhancer/commit/c2b7dee9aad333a804653cc03557cbf5ecb5a1ea))
 - **FEAT**: bundle FFmpeg, Real-ESRGAN and VapourSynth with the application. ([4a76cf5a](https://github.com/spydon/open_video_enhancer/commit/4a76cf5ac115370ee16edc7b0ba8067a46185482))
 - **FEAT**: add Open Video Enhancer. ([b5f8e460](https://github.com/spydon/open_video_enhancer/commit/b5f8e460e1e1bab303bc786f748d6fc0be9bc585))
 - **DOCS**: describe learned upscaling. ([e3ccf45c](https://github.com/spydon/open_video_enhancer/commit/e3ccf45c671a98ac965ba26f4034a7d39f213cf4))
 - **DOCS**: show the new grain removal in the screenshot and describe installing. ([799f5fc5](https://github.com/spydon/open_video_enhancer/commit/799f5fc56b25294bfa9b46306e8878126fadd5ef))
 - **DOCS**: link only GitHub in the open source promise. ([eea47a5f](https://github.com/spydon/open_video_enhancer/commit/eea47a5ff66fa88f997074d826c2cf6b53c6fff5))
 - **DOCS**: show a screenshot and credit every bundled tool. ([161930b6](https://github.com/spydon/open_video_enhancer/commit/161930b66003a4b6570d149fcf34b44ad9da2d48))
 - **DOCS**: credit the tools the application builds on. ([544e4c2d](https://github.com/spydon/open_video_enhancer/commit/544e4c2d909022a9fa33b3b4928bd3edffa2a651))

