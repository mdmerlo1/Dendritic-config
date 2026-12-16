{
	description = "some config";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";

		flake-parts.url = "github:hercules-ci/flake-parts";
		import-tree.url = "github:vic/import-tree";

		hyprland = {
			url = "github:mdmerlo1/hyprland-dendritic";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				wrappers.follows = "wrappers";
			};
		};

		wrappers.url    = "github:nix-community/nix-wrapper-modules";
		zen-browser = {
			url = "github:0xc000022070/zen-browser-flake";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = inputs:
		inputs.flake-parts.lib.mkFlake {inherit inputs;}
		(inputs.import-tree ./modules);
}
