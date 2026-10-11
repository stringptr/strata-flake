{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  wrapGAppsHook4,
  desktop-file-utils,
  gtk4,
  glib,
  gdk-pixbuf,
  graphene,
  pango,
  cairo,
  harfbuzz,
  atk,
  gtksourceview5,
  poppler,
  gst_all_1,
  openssl,
  zlib,
  bzip2,
  xz,
  libarchive,
  file,
  libjpeg,
  libpng,
  libwebp,
  libtiff,
  librsvg,
  fontconfig,
  freetype,
  wayland,
  libxkbcommon,
}:

rustPlatform.buildRustPackage rec {
  pname = "strata";
  version = "0.21.0";
  src = fetchFromGitHub {
    owner = "lgse";
    repo = "strata";
    rev = "v${version}";
    hash = "sha256-RSTEgtfDYYGxXef1J22NMGpmgjObg3T6APZqfSyfNPY=";
  };

  cargoHash = "sha256-0nMfswOfyXiwIWF0Xne61jGwPdU/gMo6Wt6JGZEfrJw=";

  doCheck = false;

  nativeBuildInputs = [
    pkg-config
    wrapGAppsHook4
    rustPlatform.bindgenHook
    desktop-file-utils
  ];

  postInstall = ''
    install -Dm644 "$src/data/io.github.lgse.Strata.desktop" \
      "$out/share/applications/io.github.lgse.Strata.desktop"
    install -Dm644 "$src/data/icons/scalable/apps/io.github.lgse.Strata.svg" \
      "$out/share/icons/hicolor/scalable/apps/io.github.lgse.Strata.svg"
    install -Dm644 "$src/data/io.github.lgse.Strata.FileManager1.service" \
      "$out/share/strata/io.github.lgse.Strata.FileManager1.service"

    substituteInPlace "$out/share/applications/io.github.lgse.Strata.desktop" \
      --replace-fail 'Exec=strata %U' "Exec=$out/bin/strata %U"
    substituteInPlace "$out/share/strata/io.github.lgse.Strata.FileManager1.service" \
      --replace-fail 'Exec=/usr/bin/strata ' "Exec=$out/bin/strata "

    desktop-file-validate "$out/share/applications/io.github.lgse.Strata.desktop"
  '';

  buildInputs = [
    # GTK / GLib stack (glib provides gio, gobject, gmodule, etc.)
    gtk4
    glib
    gdk-pixbuf
    graphene
    pango
    cairo
    harfbuzz
    atk

    # Source editor widget (used by the Rust `sourceview5` crate)
    gtksourceview5

    # Preview / media libraries
    poppler
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly
    gst_all_1.gst-libav

    # Misc utilities commonly pulled in
    openssl
    zlib
    bzip2
    xz
    libarchive
    file
    libjpeg
    libpng
    libwebp
    libtiff
    librsvg
    fontconfig
    freetype

    # Wayland/X11 (needed at link time for GTK4)
    wayland
    libxkbcommon
  ];

  meta = with lib; {
    description = "A fast, keyboard-first file manager for Linux";
    homepage = "https://github.com/lgse/strata";
    license = licenses.mit;
    platforms = platforms.linux;
    mainProgram = "strata";
  };
}
