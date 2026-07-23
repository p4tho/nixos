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
    efiSupport = true;
    device = "nodev";
  };
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Sway
  services.xserver.enable = false;
  security.polkit.enable = true;
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true; # Sets GTK env vars
  };
  services.greetd = {
    enable = true;
    settings.default_session.command = "${pkgs.sway}/bin/sway";
  };

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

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
