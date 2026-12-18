{ moduleWithSystem, self, ... }: {
	flake.nixosModules.desktop = moduleWithSystem ({ pkgs, ... }: let
		modules = with self.nixosModules; [
			core
			networking
			power-key
			hyprland
			zen-browser
		];
	in {
		imports = modules;
		environment.systemPackages = with pkgs; [
			lazygit
			gh
		];

		hardware.graphics.enable = true;
	});
}
