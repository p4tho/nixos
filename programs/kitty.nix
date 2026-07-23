{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;

    settings = {
      font_size = 12;
      confirm_os_window_close = 0;
      background_opacity = "0.9";
      window_padding_width = 10;
    };
  };
}
