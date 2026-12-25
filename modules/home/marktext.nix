{
  lib,
  pkgs,
  ...
}:
let
  # MarkText（Markdown エディタ）。GlazeWM の alt+k がキー一覧を開くのに使う。
  #
  # Homebrew の cask（mark-text）は Gatekeeper の検査に通らないため 2026-09-01 に無効化され、
  # nixpkgs の marktext は macOS 非対応なので、公式リリースの zip をハッシュ固定で入れる。
  # 配布物は ad-hoc 署名だけで Apple の公証がない。Nix 経由だと quarantine 属性が付かず、
  # Gatekeeper の警告なしで起動する（出どころの保証は下の hash だけ）。
  #
  # Nix ストアは読み取り専用でアプリ内の自動更新は効かない。更新は version と hash を書き換える。
  marktext = pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
    pname = "marktext";
    version = "0.24.0";

    src = pkgs.fetchurl {
      url = "https://github.com/marktext/marktext/releases/download/v${finalAttrs.version}/marktext-mac-arm64-${finalAttrs.version}.zip";
      hash = "sha256-e7oa2kAbusW+SqRt6HYdCZXJhtUWQ9F+z+y+r4JRyrM=";
    };

    nativeBuildInputs = [ pkgs.unzip ];
    sourceRoot = ".";

    installPhase = ''
      runHook preInstall
      mkdir -p $out/Applications
      cp -R MarkText.app $out/Applications/
      runHook postInstall
    '';

    # strip などで中身が変わると署名が壊れて起動できなくなる
    dontFixup = true;

    meta = {
      description = "Markdown editor";
      homepage = "https://github.com/marktext/marktext";
      license = lib.licenses.mit;
      platforms = [ "aarch64-darwin" ];
      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    };
  });
in
{
  # ~/Applications/Home Manager Apps/MarkText.app に置かれる。
  config = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    home.packages = [ marktext ];
  };
}
