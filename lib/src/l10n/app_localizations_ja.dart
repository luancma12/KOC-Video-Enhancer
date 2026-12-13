// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get openMovie => '動画を開く';

  @override
  String get undoTooltip => '元に戻す';

  @override
  String get redoTooltip => 'やり直す';

  @override
  String get openAnotherMovie => '別の動画を開く';

  @override
  String get openAnotherMovieTooltip => '別の動画を開いて設定している間も、書き出しは続きます';

  @override
  String movieGeometry(int width, int height, String frameRate) {
    return '$width x $height、毎秒 $frameRate フレーム';
  }

  @override
  String get addToExportQueue => '書き出しキューに追加';

  @override
  String get exportEnhancedMovie => '補正した動画を書き出す';

  @override
  String get aboutTooltip => 'Open Video Enhancer について';

  @override
  String get language => '言語';

  @override
  String get languageSystemDefault => 'システムの設定';

  @override
  String exportFileName(String name) {
    return '$name 補正済み';
  }

  @override
  String aboutLegalese(String viewLicenses) {
    return 'MIT ライセンスで公開されている、無料のオープンソースソフトウェアです。同梱のツールにはそれぞれのライセンスが適用されます。一覧は「$viewLicenses」で確認できます。';
  }

  @override
  String aboutMadeBy(String author) {
    return '作者: $author';
  }

  @override
  String get aboutWebsite => 'Web サイト';

  @override
  String get aboutSourceCode => 'ソースコード';

  @override
  String get welcomeTitle => 'ここに動画をドロップ';

  @override
  String get welcomeDescription =>
      'フィルムや VHS から取り込んだ映像も、スマートフォンで撮った動画も、元の媒体の風合いを残したまま、きれいに仕上げます。';

  @override
  String get toolsTitle => 'ffmpeg が必要です';

  @override
  String get toolsBundledFailed =>
      'Open Video Enhancer に付属の ffmpeg を、このコンピュータで起動できませんでした。代わりに、ご自身で ffmpeg をインストールすることもできます。';

  @override
  String get toolsInstall =>
      'Open Video Enhancer は、無料のオープンソース動画ツール ffmpeg を使って処理を行います。libvidstab を含むビルドを ffmpeg.org などからインストールし、そのフォルダを選択してください。';

  @override
  String get toolsInstallMacos =>
      'Open Video Enhancer は、無料のオープンソース動画ツール ffmpeg を使って処理を行います。ターミナルで次のコマンドを実行して、Homebrew でフル版をインストールしてください:';

  @override
  String get toolsPlainFormula => '通常の ffmpeg フォーミュラでも動作しますが、手ぶれ補正は簡易版になります。';

  @override
  String get toolsCheckAgain => '再確認';

  @override
  String get toolsChooseFolder => 'ffmpeg のフォルダを選択';

  @override
  String get navEnhance => '補正';

  @override
  String get navQueue => 'キュー';

  @override
  String get sectionCleanup => 'クリーンアップ';

  @override
  String get sectionStabilize => '手ぶれ補正';

  @override
  String get sectionCharacter => '風合い';

  @override
  String get sectionDetail => 'ディテール';

  @override
  String get sectionColor => 'カラー';

  @override
  String get sectionFrame => '画面';

  @override
  String get sectionSound => '音声';

  @override
  String get sectionExportFormat => '書き出し形式';

  @override
  String get sectionFilter => 'フィルター';

  @override
  String get noiseLabel => 'ノイズ';

  @override
  String get noiseHelp => 'フレームごとに変化するノイズを除去します。';

  @override
  String get noiseMethodLabel => 'ノイズ除去方式';

  @override
  String get noiseMethodHelp =>
      '「高速」は各フレームを直前のフレームに近づけて滑らかにします。「バランス」は静止しているピクセルだけを平均します。「高品質」は、各フレーム内の似た箇所を探す処理を加えるため、時間がかかります。「動き補償」はフレーム間の動きを追跡するので、にじませずにずっと多くの粒子を除去できます。';

  @override
  String get motionUnavailableNote =>
      '動き補償によるノイズ除去には付属の VapourSynth が必要で、macOS では macOS 15 以降が必要です。代わりに「高品質」を使用します。';

  @override
  String get colorNoiseLabel => 'カラーノイズ';

  @override
  String get colorNoiseHelp => '明るさのディテールには影響を与えずに、色の斑点やにじみを滑らかにします。';

  @override
  String get compressionBlocksLabel => 'ブロックノイズ';

  @override
  String get compressionBlocksHelp => '低いビットレートで取り込んだ映像に残るブロックの境目を目立たなくします。';

  @override
  String get dustLabel => 'ゴミと傷';

  @override
  String get dustHelp => '1 フレームだけに現れる斑点を修復します。素早く動く小さなディテールも消えることがあります。';

  @override
  String get flickerLabel => 'ちらつき';

  @override
  String get flickerHelp => 'フレームごとに揺れる明るさを均一にします。';

  @override
  String get flickerDetail => '明るさを均一にする';

  @override
  String get steadinessLabel => '安定度';

  @override
  String get steadinessHelp => 'カメラの揺れを滑らかにします。ノイズ除去の効果も高まります。';

  @override
  String get movingEdgesLabel => '端の処理';

  @override
  String get movingEdgesHelp =>
      '「ズームイン」は、安定化した画面が動いたときに見える端を隠します。「塗りつぶし」はその部分を画像で埋め、「黒のまま」は端をそのまま表示します。';

  @override
  String get deshakeNote =>
      '簡易的な手ぶれ補正を使用しています。より安定した 2 パス方式を使うには、Homebrew の ffmpeg-full など、libvidstab を含む ffmpeg を使用してください。';

  @override
  String get keepTextureLabel => '質感を残す';

  @override
  String get keepTextureHelp => '元の粒子やノイズを一部戻して、画面がのっぺりしないようにします。';

  @override
  String get addGrainLabel => '粒子を追加';

  @override
  String get addGrainHelp => '仕上がった映像に、フィルムのような細かい粒子を重ねます。';

  @override
  String get cadenceLabel => '元のコマ数';

  @override
  String get cadenceHelp => '重複したフレームを取り除き、撮影時のフレームレートで動きを再生します。';

  @override
  String get cadenceNone => '重複フレームは見つかりませんでした';

  @override
  String cadenceFound(int cycle) {
    String _temp0 = intl.Intl.pluralLogic(
      cycle,
      locale: localeName,
      other: '$cycle フレームに 1 枚が重複',
    );
    return '$_temp0';
  }

  @override
  String get recordedAtLabel => '撮影速度';

  @override
  String get recordedAtHelp =>
      'フィルムが撮影されたフレームレートで、8 mm では 16 や 18 が多いです。高いフレームレートでスキャンしたフィルムは速く再生されます。これで映像と音声を記録時の速さに戻します。';

  @override
  String recordedAtRate(int rate) {
    return '毎秒 $rate フレーム';
  }

  @override
  String get heightLabel => '高さ';

  @override
  String get heightHelp => '書き出す動画の高さです。幅は画面の縦横比に合わせて決まります。';

  @override
  String get learnedUpscalingLabel => 'AI アップスケール';

  @override
  String get learnedUpscalingHelp =>
      '画像を拡大するときに、ニューラルネットワークが目や髪、輪郭などの細部を描き直し、その結果を通常の拡大とこの割合で混ぜ合わせます。処理は遅く、動画の再生時間の約 4 倍以上かかります。50 前後がおすすめです。';

  @override
  String get upscalingNoGpuNote =>
      'このコンピュータのグラフィックプロセッサで AI アップスケールを実行できなかったため、通常の拡大を使用します。';

  @override
  String get upscalingMissingNote =>
      'AI アップスケールには付属の Real-ESRGAN が必要なため、通常の拡大を使用します。';

  @override
  String get upscalingNoEnlargementNote =>
      '選択した高さでは画像が拡大されないため、AI アップスケールの効果はありません。より大きな高さを選択してください。';

  @override
  String upscalingEstimateWhole(String duration, String frames, String rate) {
    return '動画全体で約 $duration かかります($frames フレーム、毎秒約 $rate フレーム)。';
  }

  @override
  String upscalingEstimatePart(String duration, String frames, String rate) {
    return '選択した範囲で約 $duration かかります($frames フレーム、毎秒約 $rate フレーム)。';
  }

  @override
  String get clarityLabel => '明瞭度';

  @override
  String get clarityHelp => '隣り合う領域どうしのコントラストを高めます。';

  @override
  String get sharpenLabel => 'シャープ';

  @override
  String get sharpenHelp => '拡大・縮小の後に、細かい輪郭をくっきりさせます。';

  @override
  String get restoreColorsLabel => '色の復元';

  @override
  String get restoreColorsHelp =>
      'ショットごとに測定して色かぶりを取り除き、階調を復元します。色あせたフィルムや色かぶりしたフィルムに適しています。';

  @override
  String get whiteBalanceLabel => 'ホワイトバランス';

  @override
  String get whiteBalanceHelp => 'シーンごとに色かぶりをニュートラルに近づけます。';

  @override
  String get levelsLabel => 'レベル';

  @override
  String get levelsHelp => '色あせた黒と白を本来の範囲まで広げます。';

  @override
  String get warmthLabel => '暖かさ';

  @override
  String get brightnessLabel => '明るさ';

  @override
  String get contrastLabel => 'コントラスト';

  @override
  String get saturationLabel => '彩度';

  @override
  String get midtonesLabel => '中間調';

  @override
  String get midtonesHelp => '明るさの範囲の中間部分を明るく、または暗くします。';

  @override
  String get blackBordersLabel => '黒い縁';

  @override
  String get blackBordersHelp => '映像のある範囲だけを残して切り抜きます。';

  @override
  String get blackBordersNone => '縁は見つかりませんでした';

  @override
  String blackBordersFound(int width, int height) {
    return '映像は $width x $height';
  }

  @override
  String get rotateLabel => '回転';

  @override
  String get rotateHelp => '逆向きに撮影またはスキャンされた映像を回転します。黒い縁とカットは回転後の映像に合わせます。';

  @override
  String get rotateNone => 'なし';

  @override
  String get rotateClockwise => '時計回りに 90°';

  @override
  String get rotateUpsideDown => '180°';

  @override
  String get rotateCounterclockwise => '反時計回りに 90°';

  @override
  String get mirrorLabel => '左右反転';

  @override
  String get mirrorHelp => '裏側からスキャンされたフィルムのために、映像を左右に反転します。';

  @override
  String get mirrorDetail => '左右を入れ替える';

  @override
  String get aspectLabel => '形';

  @override
  String get aspectHelp =>
      'フレーム全体を表示する形です。4:3 として記録されたワイド画面の DV や DVD のように、人が細すぎたり太すぎたりして見えるときに変更します。';

  @override
  String get asStored => '保存されたまま';

  @override
  String get trimTopLabel => '上端をカット';

  @override
  String get trimBottomLabel => '下端をカット';

  @override
  String get trimBottomHelp => 'テープの下端でちらつく線や、隣のフィルムのコマの端を隠します。';

  @override
  String get trimLeftLabel => '左端をカット';

  @override
  String get trimRightLabel => '右端をカット';

  @override
  String get deinterlaceLabel => 'インターレース解除';

  @override
  String get deinterlaceHelp =>
      'インターレース映像の 2 つのフィールドを完全なフレームに変換し、ビデオならではの滑らかな動きを保ちます。';

  @override
  String get deinterlaceAutomaticOn => '自動(オン)';

  @override
  String get deinterlaceAutomaticOff => '自動(オフ)';

  @override
  String get formatLabel => '形式';

  @override
  String get qualityLabel => '画質';

  @override
  String get qualityHelp => '画質を上げるほど粒子が多く残り、ファイルサイズも大きくなります。';

  @override
  String get encodingLabel => 'エンコード';

  @override
  String get filterLabel => 'フィルター';

  @override
  String get filterHelp => '仕上がった映像に雰囲気を加えます。ほかのすべての設定の後に適用され、プレビューにも反映されます。';

  @override
  String get filterStrengthLabel => '強さ';

  @override
  String get filterStrengthHelp => 'フィルターをかける強さです。';

  @override
  String get lutNoFile => 'ファイルが選択されていません。';

  @override
  String get lutChooseFile => 'ファイルを選択';

  @override
  String get lutChangeFile => 'ファイルを変更';

  @override
  String get soundNone => 'この動画には音声がないため、補正するものはありません。';

  @override
  String get channelsLabel => 'チャンネル';

  @override
  String get channelsHelp => '片方のチャンネルが無音、ハム、ノイズのときにもう片方を両側で使うか、両方を一つに混ぜます。';

  @override
  String get channelsAsRecorded => '録音されたまま';

  @override
  String get channelsLeft => '左のみ';

  @override
  String get channelsRight => '右のみ';

  @override
  String get channelsMix => '両方を混ぜる';

  @override
  String get rumbleLabel => '低域ノイズ';

  @override
  String get rumbleHelp => '風や手で触れた音、モーターによる低いゴロゴロ音を除去します。';

  @override
  String get rumbleDetail => '低域ノイズを除去';

  @override
  String get humLabel => '電源ハム';

  @override
  String get humHelp =>
      '電源によるハムノイズとその倍音を除去します。「自動」は無音部分から 50 Hz または 60 Hz のハムを検出します。';

  @override
  String get hissLabel => 'ヒスノイズ';

  @override
  String get hissHelp =>
      'テープの最も静かな部分で測定した、一定のヒスノイズを低減します。強くかけると声が細く聞こえることがあります。';

  @override
  String get whistleLabel => '走査線ノイズ';

  @override
  String get whistleHelp => 'ビデオカメラやテレビの走査線から音声に漏れ込む、高い「キーン」という音を除去します。';

  @override
  String get whistleDetail => '高音ノイズを除去';

  @override
  String whistleDetailFrequency(String frequency) {
    return '$frequency Hz の高音ノイズを除去';
  }

  @override
  String get pausesLabel => '無音部分';

  @override
  String get pausesHelp => '言葉や音の合間に残るノイズを抑えます。';

  @override
  String get pausesDetail => '無音部分を静かにする';

  @override
  String get loudnessLabel => '音量';

  @override
  String get loudnessHelp =>
      '「揃える」は一定のゲインで動画を標準的な音量にし、静かな部分と大きな部分の差は保ちます。「均一にする」は、さらに静かな部分を持ち上げ、大きな部分を抑えます。';

  @override
  String get soundMeasuring => '音声のノイズとハムを測定しています。';

  @override
  String soundMeasuredNoHum(int floor) {
    return 'ノイズフロア $floor dB、ハムは検出されませんでした。';
  }

  @override
  String soundMeasuredHum(int floor, int frequency) {
    return 'ノイズフロア $floor dB、$frequency Hz のハムを検出しました。';
  }

  @override
  String soundNotMeasured(int floor) {
    return '音声を測定できなかったため、ヒスノイズの低減はノイズフロアを $floor dB と仮定して行います。';
  }

  @override
  String get presets => 'プリセット';

  @override
  String get enhancement => '補正の強さ';

  @override
  String get choosePreset => 'プリセットを選択';

  @override
  String get presetSuggested => 'おすすめ';

  @override
  String presetSuggestedFor(String reason) {
    return 'この動画におすすめです。$reason';
  }

  @override
  String get adjustedByHand => '手動で調整済み';

  @override
  String get withFilter => 'フィルターあり';

  @override
  String get backToPreset => 'プリセットに戻す';

  @override
  String get savePreset => 'プリセットを保存';

  @override
  String get deletePreset => 'プリセットを削除';

  @override
  String deletePresetQuestion(String name) {
    return 'プリセット「$name」を削除しますか?';
  }

  @override
  String get cancel => 'キャンセル';

  @override
  String get delete => '削除';

  @override
  String get save => '保存';

  @override
  String get overwrite => '上書き';

  @override
  String get presetName => '名前';

  @override
  String get presetBuiltInError => '内蔵のプリセットは上書きできません。';

  @override
  String presetOverwrites(String name) {
    return 'プリセット「$name」を上書きします。';
  }

  @override
  String get mediumFilm => '8 mm フィルム';

  @override
  String get mediumFilm16 => '16 mm フィルム';

  @override
  String get mediumVideo8 => 'Video8 と Hi8';

  @override
  String get mediumDigitalCamera => '初期のデジタルカメラ';

  @override
  String get mediumRecent => 'スマートフォン・最近のカメラ';

  @override
  String get strengthGentle => '弱め';

  @override
  String get strengthBalanced => '標準';

  @override
  String get strengthStrong => '強め';

  @override
  String get denoiseFast => '高速';

  @override
  String get denoiseBalanced => 'バランス';

  @override
  String get denoiseBest => '高品質';

  @override
  String get denoiseMotion => '動き補償';

  @override
  String get deinterlaceAutomatic => '自動';

  @override
  String get deinterlaceAlways => '常に';

  @override
  String get deinterlaceNever => 'しない';

  @override
  String get edgesZoom => 'ズームイン';

  @override
  String get edgesFill => '塗りつぶし';

  @override
  String get edgesBlack => '黒のまま';

  @override
  String get humOff => 'オフ';

  @override
  String get humAutomatic => '自動';

  @override
  String get loudnessOff => 'オフ';

  @override
  String get loudnessMatch => '揃える';

  @override
  String get loudnessEvenOut => '均一にする';

  @override
  String get heightOriginal => 'オリジナル';

  @override
  String codecHardware(String codec) {
    return '$codec(ハードウェア)';
  }

  @override
  String get speedFast => '高速';

  @override
  String get speedBalanced => 'バランス';

  @override
  String get speedSmallest => '最小サイズ';

  @override
  String get lookGroupWarm => '暖色';

  @override
  String get lookGroupCool => '寒色';

  @override
  String get lookGroupVintage => 'ヴィンテージ';

  @override
  String get lookGroupFilm => 'フィルム';

  @override
  String get lookGroupBlackAndWhite => 'モノクロ';

  @override
  String get lookGroupCinematic => 'シネマ風';

  @override
  String get lookGroupVivid => '鮮やか';

  @override
  String get lookGroupCustom => 'カスタム';

  @override
  String get lookNone => 'なし';

  @override
  String get lookGoldenHour => 'ゴールデンアワー';

  @override
  String get lookSepia => 'セピア';

  @override
  String get lookSunset => '夕焼け';

  @override
  String get lookNordic => '北欧';

  @override
  String get lookMoonlight => '月明かり';

  @override
  String get lookArctic => '北極';

  @override
  String get lookFaded => '色あせ';

  @override
  String get lookSuper8 => 'Super 8';

  @override
  String get lookSeventies => '70 年代';

  @override
  String get lookInstant => 'インスタント写真';

  @override
  String get lookSlideFilm => 'リバーサルフィルム';

  @override
  String get lookNegativeFilm => 'ネガフィルム';

  @override
  String get lookCrossProcessed => 'クロスプロセス';

  @override
  String get lookNeutral => 'ニュートラル';

  @override
  String get lookHighContrast => 'ハイコントラスト';

  @override
  String get lookSilvery => 'シルバー';

  @override
  String get lookNoir => 'ノワール';

  @override
  String get lookTealOrange => 'ティール&オレンジ';

  @override
  String get lookBleachBypass => 'ブリーチバイパス';

  @override
  String get lookPunchy => 'メリハリ';

  @override
  String get lookCustom => '自分の LUT ファイル';

  @override
  String get progressAnalyzing => 'カメラの動きを解析中';

  @override
  String get progressMeasuringColors => '色を測定中';

  @override
  String get progressPreparing => 'フレームを準備中';

  @override
  String get progressEnhancing => '補正中';

  @override
  String get progressPreview => 'プレビューを生成中';

  @override
  String get progressUpscaling => 'アップスケール中';

  @override
  String get measuringMovie => '動画を測定中';

  @override
  String get renderingFirstPreview => '最初のプレビューを生成中';

  @override
  String get loadingClip => 'クリップを読み込み中';

  @override
  String get renderingPreviewClip => 'プレビュークリップを生成中';

  @override
  String get play => '再生';

  @override
  String get pause => '一時停止';

  @override
  String get resume => '再開';

  @override
  String get close => '閉じる';

  @override
  String get original => '補正前';

  @override
  String get enhanced => '補正後';

  @override
  String playPreview(int seconds) {
    return '$seconds 秒のプレビューを再生';
  }

  @override
  String get backToStillFrame => '静止画に戻る';

  @override
  String get exportingWholeMovie => '動画全体を書き出します';

  @override
  String exportingRange(String start, String end) {
    return '$start から $end までを書き出します';
  }

  @override
  String get startHere => 'ここから開始';

  @override
  String get endHere => 'ここで終了';

  @override
  String get exportWholeMovie => '動画全体を書き出す';

  @override
  String get exportQueue => '書き出しキュー';

  @override
  String get exportQueueHelp => '書き出しは上から 1 つずつ実行されます。ドラッグして順序を変更できます。';

  @override
  String get clearFinished => '完了した項目を消去';

  @override
  String queueFromInto(String source, String folder) {
    return '$source から $folder へ';
  }

  @override
  String get cancelAndRemove => 'キャンセルして削除';

  @override
  String get remove => '削除';

  @override
  String timeLeft(String time) {
    return '残り $time';
  }

  @override
  String get queueStarting => '開始中';

  @override
  String queueWaiting(int place, String duration) {
    return '待機中: $place 番目、動画の長さ $duration';
  }

  @override
  String get statusPaused => '一時停止中';

  @override
  String get statusDone => '完了';

  @override
  String get statusFailed => '失敗';

  @override
  String exportingFile(String file) {
    return '$file を書き出し中';
  }

  @override
  String exportingFileBackground(String file) {
    return '$file をバックグラウンドで書き出し中';
  }

  @override
  String pausedFile(String file) {
    return '$file を一時停止中';
  }

  @override
  String pausedFileBackground(String file) {
    return 'バックグラウンドの $file を一時停止中';
  }

  @override
  String get openAnotherMeanwhile => 'その間に別の動画を開けます';

  @override
  String framesPerSecond(String rate) {
    return '毎秒 $rate フレーム';
  }

  @override
  String moreInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'キューにあと $count 件',
    );
    return '$_temp0';
  }

  @override
  String savedFile(String path) {
    return '$path を保存しました';
  }

  @override
  String get revealInFinder => 'Finder で表示';

  @override
  String get revealInExplorer => 'エクスプローラーで表示';

  @override
  String get revealInFolder => 'フォルダで表示';

  @override
  String updateAvailable(String version) {
    return 'Open Video Enhancer のバージョン $version が利用可能です。';
  }

  @override
  String get download => 'ダウンロード';

  @override
  String get fileTypeMovies => '動画';

  @override
  String get fileTypeLuts => '3D LUT';

  @override
  String errorExportFailed(String file) {
    return '$file の書き出しに失敗しました。';
  }

  @override
  String errorOpen(String file) {
    return '$file を開けませんでした。';
  }

  @override
  String errorLut(String file) {
    return '$file をフィルターとして使用できませんでした。';
  }

  @override
  String get errorMeasure => '選択した範囲を測定できませんでした。';

  @override
  String get errorPreviewClip => 'プレビュークリップを生成できませんでした。';

  @override
  String get errorPreview => 'プレビューを生成できませんでした。';

  @override
  String get errorOverwriteOriginal => '別の名前を選択してください。元の動画が上書きされることはありません。';

  @override
  String errorQueueCollision(String file) {
    return 'キュー内の別の書き出しが、すでに $file に書き込む予定です。別の名前を選択してください。';
  }

  @override
  String get reasonDv => 'ファイルに DV 映像が含まれています。';

  @override
  String reasonSilentFilm(int rate) {
    return '毎秒 $rate フレームで音声がなく、フィルムのスキャンのようです。';
  }

  @override
  String reasonSoundFilm(int rate) {
    return '毎秒 $rate フレームで、音声付きフィルムのようです。';
  }

  @override
  String get reasonHeadSwitching => '下端の行が、ビデオテープのヘッド切り替えノイズのように乱れています。';

  @override
  String reasonSlowCamera(int rate) {
    return '毎秒 $rate フレームの小さな映像で、初期のデジタルカメラのようです。';
  }

  @override
  String reasonCameraCodec(String codec) {
    return '$codec で保存された小さな映像で、初期のデジタルカメラのようです。';
  }

  @override
  String get reasonTapeColorNoise => 'アナログのビデオテープのように、色のノイズが多く見られます。';

  @override
  String get reasonDvd => 'ファイルに DVD と同じ MPEG-2 映像が含まれています。';

  @override
  String reasonSharp(int height) {
    return '$height ラインの鮮明な映像で、テープの痕跡はありません。';
  }

  @override
  String get reasonStandardDefinition => '標準画質の映像で、多くの場合 VHS から取り込まれたものです。';

  @override
  String get reasonStandardDefinitionNoTape => 'テープの痕跡がない標準画質の映像で、DV のようです。';

  @override
  String get durationUnderMinute => '1 分未満';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 時間',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }
}
