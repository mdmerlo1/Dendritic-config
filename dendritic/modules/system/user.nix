{ ... }: {
	flake.nixosModules.user = { ... }: {
		users.users.mdm862 = {
			isNormalUser = true;
			initialPassword = "password";
			extraGroups = [
				"root"
				"wheel"
			];
		};
	};
}
