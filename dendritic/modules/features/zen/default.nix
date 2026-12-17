{ inputs, moduleWithSystem, ... }: {
	flake.nixosModules.zen-browser = moduleWithSystem ({ pkgs, self', ... }: {
		environment.systemPackages = [
			self'.packages.zen-browser
		];
	});

	perSystem = { pkgs, system, ... }: {
		packages.zen-browser = inputs.zen-browser.packages.${system}.default;
	};
}
