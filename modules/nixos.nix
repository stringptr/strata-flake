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
      environment.systemPackages = [ cfg.package ];
    })

    (lib.mkIf cfg.defaultFileManager {
      services.dbus.packages = [ fileManager1Service ];
    })

    (lib.mkIf cfg.defaultFolderHandler {
      environment.etc."xdg/mimeapps.list".text = lib.mkDefault ''
        [Default Applications]
        inode/directory=io.github.lgse.Strata.desktop
      '';
    })
  ];
}
