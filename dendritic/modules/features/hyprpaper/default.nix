{ inputs, moduleWithSystem, ... }: {
	flake.nixosModules.hyprpaper = moduleWithSystem ({ self', ... }: {
		environment.systemPackages = with self'.packages; [
			hyprpaper
		];
	});

	perSystem = { pkgs, ... }: {
		packages.hyprpaper = let
			config-file = builtins.toFile "hyprpaper.conf" ''
				splash = false

				wallpaper {
					monitor = eDP-1

					path = ${./wallpapers/wuhu_island.png}
					fit_mode = cover
				}
			'';
		in
			inputs.wrappers.lib.wrapPackage ({ ... }: {
				inherit pkgs;
				package = pkgs.hyprpaper;
				flags = {
					"--config" = config-file;
				};
			});
	};
}
