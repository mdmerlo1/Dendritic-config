{ inputs, moduleWithSystem, ... }: {
	flake.nixosModules.zen-browser = moduleWithSystem ({ pkgs, self', ... }: {
		nixpkgs.overlays = [
			(final: prev: {
				zen-browser = self'.packages.zen-browser;
			})
		];

		environment.systemPackages = [
			pkgs.zen-browser
		];
	});

	perSystem = { pkgs, system, ... }: {
		packages.zen-browser = inputs.zen-browser.packages.${system}.default;
	};
}
