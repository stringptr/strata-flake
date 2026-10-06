{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  wrapGAppsHook4,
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
  ];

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
