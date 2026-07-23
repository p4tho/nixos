{ config, pkgs, ... }:

{
  programs.zed-editor = {
    enable = true;
    extensions = [ "nix" "toml" ];
    userSettings = {
      theme = {
        mode = "system";
        dark = "Ayu Dark";
        light = "One Light";
      };
      hour_format = "hour24";
    };
  };
}
