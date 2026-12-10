{inputs, moduleWithSystem, ... }: {
	flake.nixosModules.zsh = moduleWithSystem ({ pkgs, self', ... }: {
		nixpkgs.overlays = [
			(final: prev: {
				zsh = self'.packages.zsh;
			})
		];

		programs.zsh = {
			enable = true;
		};
	});

	perSystem = { pkgs, lib, ... }: {
		packages.zsh = inputs.wrappers.wrappers.zsh.wrap {
			inherit pkgs;
			zshAliases = {
				some = "nvim";
				lg = "lazygit";
				ff = lib.getExe pkgs.fastfetch;
				cat = lib.getExe pkgs.bat;
				lst = lib.getExe pkgs.tree;
				lg = lib.getExe pkgs.lazygit;
			};
			zshrc.content = ''
				export SOME=some
			'';
		};
	};
}
