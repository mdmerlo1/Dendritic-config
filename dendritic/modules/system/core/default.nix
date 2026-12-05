{ self, ... }: {
	flake.nixosModules.core = { ... }: let
		modules = with self.nixosModules; [
			user
			bootloader
			imports
			nix-settings
		];
	in {
		imports = modules;
	};
}
