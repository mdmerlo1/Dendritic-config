{ moduleWithSystem, ... }: {
	flake.nixosModules.hyprland = moduleWithSystem ({ self', ... }: {
		programs.hyprland = {
			enable = true;
			package = self'.packages.hyprland;
		};
	});

	perSystem = { inputs', pkgs, self', ... }: {
		packages.hyprland = inputs'.hyprland.packages.default.override {
			runtimePkgs = {
				kitty = self'.packages.kitty;
				# hyprpaper = self'.packages.hyprpaper;
				waybar = self'.packages.waybar;
			};
		};
	};
}
