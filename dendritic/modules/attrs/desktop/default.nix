{ moduleWithSystem, self, ... }: {
	flake.nixosModules.desktop = moduleWithSystem ({ pkgs, ... }: let
		modules = with self.nixosMOdules; [
			core
			networking
			hyprland
		];
	in {
		imports = modules;
		environment.systemPackages = with pkgs; [
			lazygit
			gh
		];

		hardware.gaphics.enable = true;
	});
}
