{
	config.vim.languages = {
		enableFormat = false; # true
		enableTreesitter = true;
		enableExtraDiagnostics = true;

		nix = {
            enable = true;
			lsp = {
				enable = true;
				server = "nil";
			};
		};
		lua = {
			enable = true;
			lsp = {
				enable = true;
			};
		};

		haskell = {
			enable = true;
			lsp = {
				enable = true;

				# Checks in PATH or 'vim.extraPackages.'
				package = ["haskell-language-server-wrapper"];
			};
		};
		rust = {
			enable = true;
			lsp = {
				enable = true;

				# Checks in PATH or 'vim.extraPackages.'
				package = ["rust-analyzer"];
			};
		};
	};
}
