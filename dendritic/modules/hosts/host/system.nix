{ ... }: {
	flake.nixosModules.hostConfiguration = { pkgs, ... }: {
		environment.systemPackages = with pkgs; [
			git
			vim
			neovim
			fastfetch
			kitty
		];
	};
}
