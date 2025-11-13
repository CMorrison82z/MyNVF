{
	config.vim = {
		theme = {
			enable = true;
			name = "rose-pine";
			style = "moon";
			# dark_variant = "moon";
		};
		highlight = builtins.foldl' (acc: x: acc // {
			${x} = {
				bg = "none";
				fg = "none";
				ctermbg = "none";
				ctermfg = "none";
			}; }) {}
			[ 
				"Normal"
				"NormalFloat"
				"NonText"
				"NormalNC"
				"EndOfBuffer"
				"Directory"
				"NeoTreeNormal"
				"NeoTreeNormalNC"
				"NeoTreeEndOfBuffer"
			];
	};
}

