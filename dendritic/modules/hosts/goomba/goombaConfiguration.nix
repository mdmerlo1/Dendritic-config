{ ... }: {
	flake.nixosModules.goombaConfiguration = { pkgs, ... }: {
		environment.systemPackages = with pkgs; [
			vim
			git
			gh
		];
		
		networking = {
			hostName = "goomba";
		};
	};
}
