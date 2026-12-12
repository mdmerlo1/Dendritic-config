{ ... }: {
	flake.nixosModules.yoshiConfiguration = { pkgs, ... }: {
		environment.systemPackages = with pkgs; [
			vim
			git
			gh
		];

		networking = {
			hostName = "yoshi";
		};
	};
}
