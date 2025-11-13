{pkgs, ...}: {
	config.vim = {
		telescope = {
			enable = true;
			setupOpts = {
				extensions = {
					# TODO: Telescope undo
					fzf = {
						enable = true;
						fuzzy = true;
						case_mode = "smart_case";
					};
					ui-select.enable = true;
				};
			};
			mappings = {
				buffers = "<leader>fb";
				diagnostics = "<leader>fd";
				findFiles = "<leader>ff";
				liveGrep = "<leader>g/";
			};
		};
		# luaConfigRC.telescope =
		# 	''
		# 		require('telescope').load_extension('fzf')
		# 		require('telescope').load_extension('ui-select')
		# 		require('telescope').load_extension("aerial")
		# '';
		extraPlugins = {
			telescope-fzf-nvim = {
				package = pkgs.vimPlugins.telescope-fzf-native-nvim;
			};
		};
		lazy.plugins.telescope.keys = [
			{
				key = "<leader>/";
				mode = ["n"];
				action = ''function() require("telescope.builtin").live_grep {
					grep_open_files = true,
					prompt_title = 'Live Grep in Open Files'
				} end'';
				silent = true;
				lua = true;
			}
			{
				key = "<leader>fa";
				mode = ["n"];
				action = ''function() require("telescope.builtin").builtin() end'';
				silent = true;
				lua = true;
				desc = "[F]ind [A]ll telescope builtin searchers";
			}
			{
				key = "<leader>fm";
				mode = ["n"];
				action = ''function() require("telescope.builtin").keymaps() end'';
				silent = true;
				lua = true;
				desc = "[F]ind [M]apped keys";
			}
		];
	};
}
