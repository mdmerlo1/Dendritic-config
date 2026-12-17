{ ... }: {
	flake.nixosModules.goombaConfiguration = { pkgs, ... }: {
		environment.systemPackages = with pkgs; [
			vim
			git
			gh
			firefox
		];
		
		networking = {
			hostName = "goomba";
		};
	};
}
