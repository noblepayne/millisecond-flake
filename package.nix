{
  lib,
  stdenv,
  fetchFromGitHub,
  meson,
  ninja,
  pkg-config,
  python3,
  gtk4,
  libadwaita,
  gobject-introspection,
  adwaita-icon-theme,
  wrapGAppsHook4,
  desktop-file-utils,
  gettext,
}: let
  python = python3.withPackages (ps: with ps; [pygobject3]);
in
  stdenv.mkDerivation rec {
    pname = "millisecond";
    version = "0.2.0";

    src = fetchFromGitHub {
      owner = "gaheldev";
      repo = "Millisecond";
      rev = "v${version}";
      hash = "sha256-SMGcSlbOfBX5gAwB7CaHRthf9EN5QWAN9ZzrcbQXtm8=";
    };

    nativeBuildInputs = [
      meson
      ninja
      pkg-config
      python
      gobject-introspection
      wrapGAppsHook4
      desktop-file-utils
      gettext
    ];

    buildInputs = [
      gtk4
      libadwaita
      adwaita-icon-theme
    ];

    meta = {
      description = "Optimize your Linux system for low latency audio";
      homepage = "https://github.com/gaheldev/Millisecond";
      license = lib.licenses.gpl3Only;
      maintainers = with lib.maintainers; [];
      mainProgram = "millisecond";
      platforms = lib.platforms.linux;
    };
  }
