{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];

# icons
fonts.packages = with pkgs; [
  nerd-fonts.jetbrains-mono
  nerd-fonts.symbols-only
  font-awesome
];
# for samba
services.gvfs.enable = true;
# for steam
programs.steam.enable = true;
# flakes support
nix.settings.experimental-features = [ "flakes" "nix-command"  ];
# for throne
programs.throne.enable = true;
programs.throne.tunMode.enable = true;
 # start for nvidia 4060
  nixpkgs.config.allowUnfree = true;
  hardware.graphics = {
   enable = true;
   enable32Bit = true; # Важно для совместимости
   extraPackages = with pkgs; [
    nvidia-vaapi-driver
    libva-vdpau-driver
    libvdpau-va-gl
  ];
  };
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
   modesetting.enable = true;
   powerManagement.enable = false;
   open = false;
   package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
  environment.sessionVariables = { 
  LIBVA_DRIVER_NAME = "nvidia";
  NVD_BACKEND = "direct"; 
  };
 # end for nvidia 4060
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_zen;

#zsh
  programs.zsh.enable = true;
  users.users.fill.shell = pkgs.zsh;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

   time.timeZone = "Europe/Moscow";
   i18n.defaultLocale = "ru_RU.UTF-8";
   console = {
     font = "Lat2-Terminus16";
     keyMap = "us";
    # useXkbConfig = true; 
   };

   services.pipewire = {
     enable = true;
     pulse.enable = true;
   };

   users.users.fill = {
     isNormalUser = true;
     extraGroups = [ "wheel" "networkmanager" "video" "audio" ]; 
     packages = with pkgs; [
     firefox
     geany
     
     ];
   };

   programs.niri.enable = true;
   environment.systemPackages = with pkgs; [
       wget
       git
       pfetch
       btop
       grim
       slurp
       cifs-utils
       yazi
       neovim
       foot
   ]; 

   services.openssh.enable = true;
   networking.firewall.enable = false;
   xdg.portal = {
     enable = true;
     extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
     config.common.default = "*";
   };
  system.stateVersion = "25.11";
}

