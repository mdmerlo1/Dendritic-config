{ self, inputs, ... }: {
	flake.nixosConfigurations.koopa = inputs.nixpkgs.lib.nixosSystem {
		modules = with self.nixosModules; [
			koopaConfiguration
			desktop
			zsh
			kitty
		];
	};
}
