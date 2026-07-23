{ config, pkgs, ... }:

{
  imports = [
    ./programs/kitty.nix
    ./programs/nixvim.nix
    ./programs/sway.nix
    ./programs/zed.nix
  ];

  home.username = "kiichi";
  home.homeDirectory = "/home/kiichi";

  home.stateVersion = "25.05";

  home.packages = with pkgs; [
    ripgrep
    fd
    bat
  ];

  programs.git = {
    enable = true;
    userName = "p4tho";
    userEmail = "p4tho04@gmail.com.com";
    extraConfig = {
      init.defaultBranch = "main";
    };
  };
}
