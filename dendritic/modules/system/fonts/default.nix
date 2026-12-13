{ ... }: {
	flake.nixosModules.fonts = { pkgs, ... }: {
		fonts = {
			packages = with pkgs; [
				fira-code
				fira-code-symbols
				font-awesome
				jetbrains-mono
			];

			fontDir.enable = true;
		};
	};
}
