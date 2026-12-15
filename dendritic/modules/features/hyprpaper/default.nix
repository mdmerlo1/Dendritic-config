{ inputs, moduleWithSystem, ... }: {
	flake.nixosModules.hyprpaper = moduleWithSystem ({ self', ... }: {
		environment.systemPackages = with self'.packages; [
			hyprpaper
		];
	});

	perSystem = { pkgs, ... }: {
		packages.hyprpaper = let
			config-file = builtins.toFile "hyprpaper.conf" ''
				preload = ${./wallpapers/wuhu_island.png}
				wallpaper = eDP-1, ${./wallpapers/wuhu_island.png}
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
