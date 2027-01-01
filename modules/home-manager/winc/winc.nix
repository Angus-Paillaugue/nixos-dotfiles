{
  lib,
  appimageTools,
  fetchurl,
}:

let
  version = "0.4.0";
  pname = "winc";

  src = fetchurl {
    url = "https://github.com/DEEIX-AI/Winc/releases/download/v${version}/Winc-${version}-linux-x64.AppImage";
    hash = "sha256-12wHO65jUA0CWRkJkirTF68ZK5zTic9gFH6bNIcFq3s=";
  };
  appimageContents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 ${appimageContents}/usr/share/applications/winc.desktop \
      $out/share/applications/winc.desktop
    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/256x256/apps/winc.png \
      $out/share/icons/hicolor/256x256/apps/winc.png
  '';

  meta = {
    description = "A fast desktop editor built with Rust and CPUI";
    homepage = "https://github.com/DEEIX-AI/Winc";
    downloadPage = "https://github.com/DEEIX-AI/Winc/releases";
    license = lib.licenses.gpl3Only;
    mainProgram = pname;
    platforms = [ "x86_64-linux" ];
  };
}
