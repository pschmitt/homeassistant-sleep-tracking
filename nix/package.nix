{
  lib,
  buildHomeAssistantComponent,
}:
let
  manifest = lib.importJSON ../custom_components/sleep_tracking/manifest.json;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "sleep_tracking";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  meta = {
    description = "Home Assistant custom component: Sleep Tracking";
    homepage = "https://github.com/pschmitt/homeassistant-sleep-tracking";
    changelog = "https://github.com/pschmitt/homeassistant-sleep-tracking/releases";
    platforms = lib.platforms.linux;
  };
}
