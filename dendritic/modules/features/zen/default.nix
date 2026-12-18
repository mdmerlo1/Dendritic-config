{ inputs, moduleWithSystem, ... }: {
	flake.nixosModules.zen-browser = moduleWithSystem ({ pkgs, self', ... }: {
		environment.systemPackages = [
			self'.packages.zen-browser
		];
	});

	perSystem = { pkgs, system, ... }: {
		packages.zen-browser = inputs.zen-browser.packages.${system}.default.override {
			extraPolicies = {
				DisableAppUpdate = true;
				DisableTelemetry = true;

				ExtensionSettings = {
					"ublock-origin@raymondhill.net" = {
						install_url = 
							"https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
						installation_mode = "force_installed";
					};
					#"jid1-MnnxcxisBPnSXQ@jetpack" = {
					#	installation_mode = "force_installed";
					#};
				};
			};
		};
	};
}
