{ flake }:
{
  lib,
  pkgs,
  ...
}:

{
  options.programs.strata = {
    enable = lib.mkEnableOption "Strata, a keyboard-first file manager for Linux";

    package = lib.mkOption {
      type = lib.types.package;
      default =
        if pkgs ? strata then pkgs.strata else flake.packages.${pkgs.stdenv.hostPlatform.system}.default;
      defaultText = lib.literalExpression "pkgs.strata";
      description = "The Strata package to use.";
    };

    defaultFileManager = lib.mkEnableOption ''
      Strata as the org.freedesktop.FileManager1 provider, installing a D-Bus
      activation service so that "Open file location" requests from other
      applications launch Strata
    '';

    defaultFolderHandler = lib.mkEnableOption ''
      Strata as the default handler for folders (inode/directory)
    '';
  };
}
