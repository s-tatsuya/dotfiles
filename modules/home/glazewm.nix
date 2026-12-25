{
  config,
  lib,
  pkgs,
  ...
}:
{
  # GlazeWM（タイル型ウィンドウマネージャ。本体は modules/darwin/homebrew.nix の cask）の設定。
  #
  # GlazeWM は設定ファイルを自分で書き換えないので、Nix ストアへの読み取り専用 symlink でよい。
  # 置き場所は GlazeWM の既定パス ~/.glzr/glazewm/config.yaml。
  #
  # 初回だけ手作業が要る:
  #   - システム設定 → プライバシーとセキュリティ → アクセシビリティ で GlazeWM を許可する
  #     （ウィンドウの移動・リサイズとキー入力の監視に必要。許可するまで何も動かない）
  #   - GlazeWM を一度起動済みで ~/.glzr/glazewm/config.yaml が実ファイルとして残っていると、
  #     home-manager は上書きせず switch が止まるので、どかしてから switch する
  config = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    # shell-exec は ~ も環境変数も展開しないので、キー一覧のパスはビルド時に埋め込む。
    home.file.".glzr/glazewm/config.yaml".source = pkgs.replaceVars ./glazewm/config.yaml {
      configDir = "${config.home.homeDirectory}/.glzr/glazewm";
    };
    home.file.".glzr/glazewm/keybindings.md".source = ./glazewm/keybindings.md;

    # ログイン時に起動する。バイナリを直接叩くとアクセシビリティの許可が GlazeWM.app ではなく
    # 起動元に紐づいて効かないことがあるので、open -a で LaunchServices 経由で .app として開く。
    # open はすぐ終わるので KeepAlive は付けない（落ちたら手で開き直す）。
    launchd.agents.glazewm = {
      enable = true;
      config = {
        ProgramArguments = [
          "/usr/bin/open"
          "-a"
          "GlazeWM"
        ];
        RunAtLoad = true;
      };
    };
  };
}
