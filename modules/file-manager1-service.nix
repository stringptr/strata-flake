{ pkgs, package }:

pkgs.runCommand "strata-filemanager1-service" { } ''
  install -Dm644 ${package}/share/strata/io.github.lgse.Strata.FileManager1.service \
    $out/share/dbus-1/services/io.github.lgse.Strata.FileManager1.service
''
