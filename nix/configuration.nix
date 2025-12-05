{ config, lib, pkgs, inputs, ... }:

let
  sddm-theme = inputs.silentSDDM.packages.${pkgs.system}.default.override {
    theme = "catppuccin-mocha";  
    };
in
{
  imports =
    [ 
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; 
  networking.networkmanager.enable = true;  

  time.timeZone = "Asia/Tokyo";

  nix.settings.experimental-features = ["nix-command" "flakes"];

  boot.kernel.sysctl = {
    "net.ipv4.ip_default_ttl" = 65;
  };

  programs.nix-ld.enable = true;

#  virtualisation.docker = {
#    enable = true;
#    enableOnBoot = true;
#    rootless = {
#      enable = true;
#      setSocketVariable = true;
#    };
#  };

#  programs.nix-ld.enable = true;
  
  qt.enable = true;
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;  
    theme = "silent";
    settings = {
      General = {
        GreeterEnvironment = "QML2_IMPORT_PATH=/usr/share/sddm/themes/silent/components/,QT_IM_MODULE=qtvirtualkeyboard";
      };

      Theme = {
        Current = "silent";
	FacesDir = "/usr/share/sddm/faces";
	ThemeDir = "/usr/share/sddm/themes";
      };
    };
  };


#    theme = sddm-theme.pname;
#      extraPackages = sddm-theme.propagatedBuildInputs;
#      settings = {
#        General = {
#          GreeterEnvironment = "QML2_IMPORT_PATH=${sddm-theme}/share/sddm/themes/${sddm-theme.pname}/components/,QT_IM_MODULE=qtvirtualkeyboard";
#          InputMethod = "qtvirtualkeyboard";
#        };
#      };




  services.displayManager.defaultSession = "hyprland";

  #WM
  programs.hyprland.enable = true;

  #GC
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 7d";
  };

  #font
#  fonts = {
#    fontDir.enable = true;
#    packages = with pkgs; [
#      nerd-fonts.jetbrains-mono
#    ];
#  };

  #games
  nixpkgs.config.allowUnfree = true;
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = ["amdgpu"];

  programs.steam.enable = true;
  programs.steam.gamescopeSession.enable = true;
  programs.gamemode.enable = true;



  
  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;

  users.users.mikita = {
    isNormalUser = true;
    extraGroups = [ "wheel" "input" "networkmanager" ]; 
  };

  environment.systemPackages = with pkgs; import ./packages.nix { inherit pkgs inputs; };
  system.stateVersion = "25.05"; 

  environment.sessionVariables = {
    STEAM_EXTRA_COMPAT_TOOLS_PATH = "/home/mikita/.steam/root/compatibilitytools.d";
  };

  environment.variables = {
    HYPRSHOT_DIR = "/home/mikita/screenshots/";
    XDG_PICTURES_DIR = "/home/mikita/screenshots/";
  };

}

