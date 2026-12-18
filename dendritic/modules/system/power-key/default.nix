{ ... }: {
	flake.nixosModules.power-key = { ... }: {
		services.logind.settings.Login = {
			HandlePowerKey = "ignore";
			HandlePowerKeyLongPress = "poweroff";
		};
	};
}
