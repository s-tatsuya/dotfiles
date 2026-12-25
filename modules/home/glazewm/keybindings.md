# GlazeWM キーバインド一覧（Mac）

Omarchy 準拠（SUPER → `alt` = Option、SUPER と同時に使う ALT → `cmd`）。
Windows 機の設定とキーを揃えてあり、あちらの `win` がこちらの `cmd` に当たる。
設定の本体は dotfiles の `modules/home/glazewm/config.yaml`。この一覧は自動では更新されない。

## ウィンドウ

| キー | 動作 |
|---|---|
| `alt+w` / `alt+q` | 閉じる |
| `alt+t` | タイル表示の切替（タイル以外なら必ずタイルになる） |
| `alt+o` | フローティング（最前面固定は macOS 非対応） |
| `alt+f` / `alt+cmd+f` | 全画面 |
| `alt+m` | 最小化（戻すときは Dock から） |
| `alt+j` | 分割方向の切替 |
| `alt+矢印` | フォーカス移動 |
| `alt+shift+矢印` | ウィンドウ移動 |
| `alt+shift+ctrl+矢印` | ウィンドウを隣のモニターへ |
| `alt+d` | タイル → フローティング → 全画面の順にフォーカス |

### サイズ変更

| キー | 動作 |
|---|---|
| `alt+-` / `alt+^` | 幅を縮小 / 拡大（100px） |
| `alt+shift+-` / `alt+shift+^` | 高さを縮小 / 拡大（100px） |
| 上記に `cmd` を追加 | 小刻みに変更（25px） |
| 上記に `ctrl` を追加 | 大きく変更（300px） |
| `alt+r` | リサイズモード（矢印 / `hjkl` で変更、`esc` / `enter` で終了） |

## ワークスペース

数字の `0` は 10 番。

| キー | 動作 |
|---|---|
| `alt+数字` | 切替 |
| `alt+shift+数字` | ウィンドウを移動して自分も移る |
| `alt+shift+cmd+数字` | ウィンドウだけ移動 |
| `alt+tab` / `alt+shift+tab` | 次 / 前のワークスペース |
| `alt+s` / `alt+a` | 同上（Windows 機と同じキー） |
| `alt+ctrl+tab` | 直前のワークスペース |
| `alt+shift+cmd+矢印` | ワークスペースを隣のモニターへ |

## アプリ

| キー | 動作 |
|---|---|
| 左 `alt+space` | Spotlight（Karabiner） |
| `alt+enter` | Wave |
| `alt+shift+enter` / `alt+shift+b` | Chrome |
| `alt+shift+cmd+b` | Chrome（シークレット） |
| `alt+shift+f` | Finder |
| `alt+shift+n` | エディタ（Zed） |
| `alt+shift+a` | Claude |
| `alt+shift+q` | 電卓 |
| `alt+shift+t` | アクティビティモニタ |

### Web アプリ

| キー | 動作 |
|---|---|
| `alt+shift+e` | Gmail |
| `alt+shift+c` | Google カレンダー |
| `alt+shift+g` | Slack（Web 版） |
| `alt+shift+cmd+a` | Grok |
| `alt+shift+y` | YouTube |
| `alt+shift+cmd+g` | WhatsApp |
| `alt+shift+ctrl+g` | Google メッセージ |
| `alt+shift+p` | Google フォト |
| `alt+shift+s` | Google マップ |
| `alt+shift+x` | X |
| `alt+shift+cmd+x` | X の投稿 |

## システム

| キー | 動作 |
|---|---|
| `alt+k` | この一覧を開く |
| `alt+ctrl+c` / `alt+ctrl+cmd+c` | 範囲スクリーンショットをクリップボードへ（Karabiner） |
| `alt+ctrl+l` | 画面ロック（Karabiner） |
| `alt+ctrl+a` | サウンドの設定 |
| `alt+ctrl+b` | Bluetooth の設定 |
| `alt+ctrl+d` | ディスプレイの設定 |
| `alt+ctrl+n` | ネットワークの設定 |
| `alt+ctrl+p` | バッテリーの設定 |
| `alt+ctrl+w` | 壁紙の設定 |
| `alt+shift+ctrl+space` / `alt+ctrl+t` | 外観の設定 |

## GlazeWM

| キー | 動作 |
|---|---|
| `alt+shift+r` | 設定の再読み込み |
| `alt+shift+w` | 再描画 |
| `alt+shift+ctrl+p` | 一時停止 / 再開 |
| `alt+shift+ctrl+e` | 終了 |
