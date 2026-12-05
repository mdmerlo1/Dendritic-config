{ self, inputs, ... }: {
	flake.nixosConfigurations.newHost = inputs.nixpkgs.lib.nixosSystem {
		modules = with self.nixosModules; [
			newHostConfiguration
			core
			networking
			zsh
			kitty
		];
	};
}
