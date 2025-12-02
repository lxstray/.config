cd ~/.config/nix
nix flake update 
sudo nixos-rebuild boot --flake .
