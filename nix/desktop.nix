# Menu entries and icons. PengVIn's own "add shortcut" writes entries into
# ~/.local that point at a store path, which goes stale on the next rebuild;
# these call `pengvin` on PATH instead. The title entry stays hidden: it only
# lets desktops match the running game's window to an icon.
{
  runCommand,
  makeDesktopItem,
  src,
}:
let
  launcher = makeDesktopItem {
    name = "pengvin";
    desktopName = "PengVIn Launcher";
    comment = "Set up and run the title";
    exec = "pengvin gui";
    icon = "pengvin";
    categories = [ "Game" ];
    startupWMClass = "pengvin";
  };
  title = makeDesktopItem {
    name = "pengvin-title";
    desktopName = "PengVIn Title";
    exec = "pengvin run";
    icon = "pengvin-title";
    noDisplay = true;
    startupWMClass = "pengvin-title";
  };
  assets = "${src}/crates/pengvin-gui/assets";
in
runCommand "pengvin-desktop" { } ''
  icons=$out/share/icons/hicolor
  install -Dm644 ${assets}/icon-256.png $icons/256x256/apps/pengvin.png
  install -Dm644 ${assets}/icon-512.png $icons/512x512/apps/pengvin.png
  install -Dm644 ${assets}/title-256.png $icons/256x256/apps/pengvin-title.png
  install -Dm644 ${assets}/title-512.png $icons/512x512/apps/pengvin-title.png
  install -Dm644 -t $out/share/applications \
    ${launcher}/share/applications/pengvin.desktop \
    ${title}/share/applications/pengvin-title.desktop
''
