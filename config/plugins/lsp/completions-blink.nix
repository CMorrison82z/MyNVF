{
	config.vim.autocomplete.blink-cmp = {
		enable = true;
		setupOpts = {
			appearance.nerd_font_variant = "mono";
			completion = {
				accept.auto_brackets.enabled = true;
				menu.draw.treesitter = ["lsp"];
				documentation = {
					auto_show = true;
					auto_show_delay_ms = 400;
				};
			};
			keymap.preset = "enter";
			sources.default = ["lsp" "path" "snippets" "buffer"];
			fuzzy.implementation = "lua";
		};
	};
}
