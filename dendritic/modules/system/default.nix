{ self, ... }: {
	flake.nixosModules.system = { ... }: let
		modules = with self.nixosModules; [
			user
			networking
			bootloader
			imports
			nix-settings
		];
	in {
		imports = modules;
	};
}
