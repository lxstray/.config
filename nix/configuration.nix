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

  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelModules = [
    "ntsync"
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

  services.upower.enable = true;

  services.power-profiles-daemon.enable = true;

  services.flatpak.enable = true;

  services.cloudflare-warp = {
    enable = true;
  };
  systemd.user.services.warp-taskbar.wantedBy = [ "graphical.target" ];

  virtualisation.docker = {
    enable = true;
    enableOnBoot = false;
    rootless = {
      enable = true;
      setSocketVariable = true;
    };
  };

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

  fileSystems."/home/mikita/games" = {
    device = "/dev/disk/by-uuid/f3d973ec-6c0c-46e3-bb69-66ef28fe9b90";
    fsType = "ext4";
    options = [ "noatime" ];
  };

  
 # programs.fish.enable = true;
 # users.defaultUserShell = pkgs.fish;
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

  swapDevices = [
  {
    device = "/swapfile";
    size = 16384;       
  }
];

}

