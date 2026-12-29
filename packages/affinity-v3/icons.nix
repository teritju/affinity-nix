{
  fetchurl,
  pkgs,
  lib,
}:
rec {
  icon = ../../assets/apple-touch-180x180-1.png;

  iconPackage = pkgs.runCommand "affinity-v3-icons" { } ''
    mkdir -p $out/share/icons/hicolor/256x256/apps

    ${lib.getExe pkgs.imagemagick} \
        ${icon} \
        -resize 256x256 \
        $out/share/icons/hicolor/256x256/apps/affinity-v3.png
  '';
}
