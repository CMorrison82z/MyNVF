{pkgs, lib, ...}: {
	config.vim = {
		enableLuaLoader = true;
		extraPackages = with pkgs; [
			git
			fzf
			ripgrep
			fd
		];
        # TODO:
        # Remove this when nvf figures out their sht !
        luaConfigPost =
            # lua
            ''
                vim.opt.clipboard:append { "unnamedplus" };
		'';
		lineNumberMode = "relNumber";
		searchCase = "smart";
		preventJunkFiles = true;
		spellcheck = {
			enable = true;
			# programmingWordlist.enable = true;
		};
		globals = {
			mapleader = " ";
			maplocalleader = " ";
			big_file = {
				size = 1024 * 5000;
				lines = 50000;
			};
			editorconfig = true;
		};
        # clipboard.registers = ["unnamedplus"];
		options = {
			number = true;
			relativenumber = true;
			tabstop = 4;
			formatoptions = "tqjcro";
			shiftwidth = 4;

			wrap = false;
			linebreak = true;
			breakindent = true;

			# Hide command line unless needed
			cmdheight = 0;

			showmode = false;

			# Save undo history
			undofile = true;

			# highlight.Normal.bg = "none";
			# Case-insensitive searching UNLESS \C or one or more capital letters in the search term
			ignorecase = true;
			smartcase = true;

			# Keep signcolumn on by default
			signcolumn = "yes";

			# Decrease update time
			updatetime = 250;

			# Decrease mapped sequence wait time
			timeoutlen = 300;

			# Configure how new splits should be opened
			splitright = true;
			splitbelow = true;

			# Shows `tab`, `trails`, etc. characters.
			# Can be toggled on via `<leader>l` (see keymaps)
			list = false;

			# FIXME:Why tf this no work !?
			# listchars = "tab:» , trail:·, nbsp:␣";

			# Preview substitutions live, as you type!
			inccommand = "split";

			# Show which line your cursor is on
			cursorline = true;

			# Minimal number of screen lines to keep above and below the cursor.
			scrolloff = 8;

			# if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
			# instead raise a dialog asking if you wish to save the current file(s)
			# See `:help 'confirm'`
			confirm = true;

			# See `:help hlsearch`
			hlsearch = true;
		};
	};
}

