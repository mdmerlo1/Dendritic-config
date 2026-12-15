{ moduleWithSystem, inputs, ... }: {
	flake.nixosModules.waybar = moduleWithSystem ({self', ... }: {
		environment.systemPackages = with self'.packages; [
			waybar
		];
	});

	perSystem = { pkgs, lib, ... }: {
		inherit pkgs;
		"style.css".path = ./style.css;
		configFile.content
