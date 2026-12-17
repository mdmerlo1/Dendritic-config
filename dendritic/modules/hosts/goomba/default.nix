{ self, inputs, ... }: {
	flake.nixosConfigurations.goomba = inputs.nixpkgs.lib.nixosSystem {
		modules = with self.nixosModules; [
			goombaConfiguration
			desktop
			zsh
			kitty
			zen-browser
		];
	};
}
