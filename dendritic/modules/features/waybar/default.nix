{ moduleWithSystem, inputs, ... }: {
	flake.nixosModules.waybar = moduleWithSystem ({self', ... }: {
		environment.systemPackages = with self'.packages; [
			waybar
		];
	});
	perSystem = { pkgs, ... }: {
		packages.waybar = 
			let
				modulesConfig = pkgs.writeText "waybar-modules.jsonc"
					(builtins.replaceStrings
						[ "@volumeScript@" "@batteryScript@" ]
						[
							"${pkgs.bash}/bin/bash ${./scripts/volume.sh}"
							"${pkgs.bash}/bin/bash ${./scripts/battery.sh}"
						]
						(builtins.readFile ./modules.jsonc));
			in
			inputs.wrappers.wrappers.waybar.wrap {
				inherit pkgs;
				"style.css".path = ./style.css;
				configFile.content = ''
					{
						"include": [
							"${modulesConfig}"
						],
						"layer": "top",
						"spacing": 18,
						"position": "top",
						"modules-left": [
							"custom/power",
							"network",
							"cpu",
							"memory",
							"temperature"
						],
						"modules-center": [
							"hyprland/workspaces"
						],
						"modules-right": [
							"custom/volume",
							"custom/battery",
							"battery",
							"clock"
						]
					}
				'';
			};
	};
}
