{ ... }: {
	flake.nixosModules.koopaConfiguration = { pkgs, ... }: {
		environment.systemPackages = with pkgs; [
			vim
			git
			gh
		];

		networking = {
			hostName = "koopa";
		};
	};
}
