{ moduleWithSystem, self, ... }: {
	flake.nixosModules.desktop = moduleWithSystem ({
		self',
		pkgs,
		...
	}: let
		modules = with self.nixosModules; [
			core
			networking
		];
	in {
		imports = modules;
		
		environment.systemPackages = with pkgs; [
			lazygit
		];
	});
}
