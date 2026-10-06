{
  description = "A fast, keyboard-first file manager for Linux";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages.default = pkgs.rustPlatform.buildRustPackage {
          pname = "strata";
          version = "0.21.0";

          src = pkgs.fetchFromGitHub {
            owner = "lgse";
            repo = "strata";
            rev = "main";
            hash = "sha256-1t7eFZY3gqPqsJ8FbQkMSKmfOHB5z1RUWgI/ksBcaEQ=";
          };

          cargoHash = "sha256-CUyZ0FfzrVAFGOyuPuHRWijHB37qoQMbyRKqyaLU6ac=";

          nativeBuildInputs = with pkgs; [
            pkg-config
            wrapGAppsHook4
            rustPlatform.bindgenHook
          ];

          buildInputs = with pkgs; [
            # GTK / GLib stack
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

            # Misc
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

            # Wayland/X11
            wayland
            libxkbcommon
          ];

          meta = with pkgs.lib; {
            description = "A fast, keyboard-first file manager for Linux";
            homepage = "https://github.com/lgse/strata";
            license = licenses.mit;
            platforms = platforms.linux;
            mainProgram = "strata";
          };
        };

        devShells.default = pkgs.mkShell {
          inputsFrom = [ self.packages.${system}.default ];
          packages = with pkgs; [
            cargo
            rustc
            rustfmt
            clippy
            rust-analyzer
          ];
        };
      }
    );
}
