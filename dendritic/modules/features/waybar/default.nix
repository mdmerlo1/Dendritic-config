{ moduleWithSystem, inputs, ... }: {
	flake.nixosModules.waybar = moduleWithSystem ({self', ... }: {
		environment.systemPackages = with self'.packages; [
			waybar
		];
	});
}
