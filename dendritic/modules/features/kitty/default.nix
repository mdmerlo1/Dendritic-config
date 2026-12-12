{ inputs, moduleWithSystem, ... }: {
	flake.nixosModules.kitty = moduleWithSystem ({ pkgs, self', ... }: {
		environment.systemPackages = [
			self'.packages.kitty
		];
	});

	perSystem = { pkgs, lib, ... }: {
		packages.kitty = inputs.wrappers.wrappers.kitty.wrap {
			inherit pkgs;
			package = pkgs.kitty;
			settings = {
				include = ./kitty.conf;
			};
		};
	};
}
