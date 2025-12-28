{ config, pkgs, inputs, ... }: {
	home = {
		username = "mikita";
		homeDirectory = "/home/mikita";
		stateVersion = "25.05";
	};
	programs.bash = {
		enable = true;
		shellAliases = {
			rb = "sudo nixos-rebuild switch --flake ~/.config/nix";
			vim = "nvim";
		};
	};
	imports = [
		inputs.zen-browser.homeModules.twilight
	];

	programs.zen-browser.enable = true;

	programs.caelestia = {
        enable = true;
        systemd = {
          enable = true; 
          target = "graphical-session.target";
          environment = [];
        };
        settings = {
          bar.status = {
            showBattery = false;
          };
         # paths.wallpaperDir = "~/Images";
        };
        cli = {
          enable = true; # Also add caelestia-cli to path
          settings = {
            theme.enableGtk = false;
          };
        };
};
}
