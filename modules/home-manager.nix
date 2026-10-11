{ flake }:
{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.programs.strata;
  installPackage = cfg.enable || cfg.defaultFileManager || cfg.defaultFolderHandler;
  fileManager1Service = import ./file-manager1-service.nix {
    inherit pkgs;
    inherit (cfg) package;
  };
in
{
  imports = [ (import ./common.nix { inherit flake; }) ];

  config = lib.mkMerge [
    (lib.mkIf installPackage {
      home.packages = [ cfg.package ];
    })

    (lib.mkIf cfg.defaultFileManager {
      dbus.packages = [ fileManager1Service ];
    })

    (lib.mkIf cfg.defaultFolderHandler {
      xdg.mimeApps.enable = lib.mkDefault true;
      xdg.mimeApps.defaultApplications."inode/directory" = lib.mkDefault [
        "io.github.lgse.Strata.desktop"
      ];
    })
  ];
}
