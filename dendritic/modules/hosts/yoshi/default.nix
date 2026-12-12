{ self, inputs, ... }: {
	flake.nixosConfigurations.yoshi = inputs.nixpkgs.lib.nixosSystem {
		modules = with self.nixosModules; [
			yoshiConfiguration
			desktop
			zsh
			kitty
		];
	};
}
