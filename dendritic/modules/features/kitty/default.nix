{ inputs, moduleWithSystem, ... }: {
	flake.nixosModules.kitty = moduleWithSystem ({ pkgs, self', ... }: {
		environment.systemPackages = [
			self'.packages.kitty
		];

		fonts.packages = [
			pkgs.nerd-fonts.fira-code
		];
	});

	perSystem = { pkgs, lib, ... }: {
		packages.kitty = inputs.wrappers.wrappers.kitty.wrap {
			inherit pkgs;
			package = pkgs.kitty;
			font = {
				name = "FiraCode Nerd Font Mono";
				size = 10;
			};	
			settings = {
				/*font_family = "family='Fira Code' style=Regular variable_name=FiraCodeRoman features='cv05=1 cv10=1 cv14=1 cv18=1 cv24=1 cv25=1 cv26=1 cv30=1 cv32=1 +ss03 +ss05 +ss07 +ss09'";*/
				font_size = 10;
				/*font_features = "FiraCodeRoman-Regular +cv05 +cv10 +cv14 +cv18 +cv24 +cv25 +cv26 +cv30 +cv32 +ss03 +ss05 +ss07 +ss09";*/
				
				cursor = "#FDF6D4";
				cursor_text_color = "#16183D";
				cursor_shape = "block";
				cursor_shape_unfocused = "block";

				enable_audio_bell = false;

				confirm_os_window_close = 0;

				tab_bar_edge = "bottom";
				tab_bar_style = "powerline";
				tab_bar_min_tabs = 0;
				tab_powerline_style = "round";
					
				active_tab_foreground = "#843AC4";
				active_tab_background = "#FDF6D4";
				tab_bar_background = "#161E4B";
				
				background = "#16183D";
				foreground = "#FDF6D4";
				background_opacity = 0.9;
				selection_foreground = "#16183D";
				selection_background = "#8CFFFB";

				# Black
				color0  = "#222463";
				color8  = "#22186F";

				# Red
				color1  = "#FF1C27";
				color9  = "#C4192A";

				# Green
				color2  = "#03E147";
				color10 = "#06C546";
	
				# Yellow
				color3  = "#FFE22A";
				color11 = "#C5AF2F";

				# Blue
				color4  = "#0D28E1";
				color12 = "#122090";

				# Magenta
				color5  = "#AA46F1";
				color13 = "#AA46F1";

				# Cyan
				color6  = "#8CFFFB";
				color14 = "#14FFFF";

				# White
				color7  = "#FDF6D4";
				color15 = "#FDECA6";

				shell = "zsh";
				editor = "vim";
			};
			keybindings = {
				"cmd+equal"     = "change_font_size all +1.0";
				"cmd+minus"     = "change_font_size all -1.0";
				"cmd+backspace" = "change_font_size all 0";
			};
		};
	};
}
