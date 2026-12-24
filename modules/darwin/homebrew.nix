{ config, ... }:
{
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "zap";   # 設定にないものは削除(Nixっぽく宣言的に保つ)
    };

    # taps の実体は nix-homebrew が管理する。ただし brew bundle に tap 名を渡さないと
    # cleanup が「Brewfile にない tap」とみなして untap しようとし、インストール済み cask
    # があるため "Refusing to untap homebrew/cask" で失敗する。nix-homebrew 側の定義から渡す。
    taps = builtins.attrNames config.nix-homebrew.taps;

    casks = [
      # ターミナル。nixpkgs の ghostty は Linux 専用なので cask で入れる。
      # 設定は modules/home/ghostty.nix が ~/.config/ghostty/config を生成する。
      "ghostty"
      "scroll-reverser"
      "karabiner-elements"
      "claude"
      "visual-studio-code"
      "wave"
      # Chrome は自分で自動更新する（cask も auto_updates）ので、onActivation.upgrade の
      # brew upgrade では触られず、Chrome 自身の更新に任せる形になる。
      "google-chrome"
      # USB/SD への OS イメージ書き込み。nixpkgs の etcher は macOS 向けがないので cask で入れる。
      "balenaetcher"
      # メッシュ VPN。nixpkgs/services.tailscale は GUI なしのデーモンだけなので、
      # メニューバーアプリ付きの cask で入れる。ログインは初回に手動で行う。
      "tailscale-app"
      # VNC ビューア。旧名 tigervnc-viewer は tigervnc に改名済み。
      "tigervnc"
      # タイル型ウィンドウマネージャ。公式 tap（flake.nix の homebrew-glzr）から入れる。
      # 設定と自動起動は modules/home/glazewm.nix。
      "glzr-io/tap/glazewm"
    ];

    # Mac App Store 製アプリを入れたい場合(任意):
    # masApps = {
    #   "Xcode" = 497799835;
    # };
  };
}
