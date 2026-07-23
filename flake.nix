{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = inputs@{ self, nixpkgs, home-manager, nixvim, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      modules = [
home-manager.nixosModules.default
{
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.backupFileExtension = "backup";

  home-manager.users.kiichi = {
    imports = [
      nixvim.homeManagerModules.nixvim
      ./home.nix
    ];
  };
}

({ config, lib, pkgs, ... }:
{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.grub = {
    enable = true;
    device = "/dev/sda";
  };

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Users
  users.groups.kiichi = {};
  users.users.kiichi = {
    isNormalUser = true;
    initialPassword = "nixos";
    group = "kiichi";
    extraGroups = [ "docker" "networkmanager" "wheel" ];
  };

  programs.firefox.enable = true;

  # Services
  virtualisation.docker.enable = true;

  system.stateVersion = "26.05";
})
      ];
    };
  };
}
