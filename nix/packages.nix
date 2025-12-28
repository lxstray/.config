{ pkgs, inputs, ... }:
with pkgs; [
  inputs.neovim-nightly-overlay.packages."x86_64-linux".default
  tmux
  pavucontrol
  git
  home-manager
  kitty
  fastfetch
  zsh
  btop
  inputs.zen-browser.packages."x86_64-linux".twilight
  wofi
#  inputs.vicinae.packages."x86_64-linux".default
  yazi
  ripgrep
  nerd-fonts.jetbrains-mono
  fd
  skim
  hyprpaper
  quickshell
  rmpc
  mpd
  ffmpeg
  yt-dlp
  python3
  python313Packages.mutagen
  brightnessctl
  mpv
  hyprshot
  hyprcursor
  nwg-look
  go
  inputs.silentSDDM.packages.${pkgs.system}.default
  inputs.silentSDDM.packages.${pkgs.system}.default.test
  protonup-ng
  lutris
  p7zip
  nodejs_24
#  lazygit
  unzip
  dotnet-sdk_10
  gcc
  telegram-desktop
  obsidian
  prismlauncher
  qbittorrent
  inputs.caelestia-shell.packages.${pkgs.system}.with-cli
  fish
  eza
  starship
  spotify
  rar
#  docker-compose
  discord
]
