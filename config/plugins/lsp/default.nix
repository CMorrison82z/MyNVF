{ lib, ... }:
{
	imports = [
        ./completions-blink.nix
        ./conform.nix
        ./languages.nix
        ./lspkind.nix
        # ./treesitter.nix
		# ./otter.nix
		# ./luasnip.nix
		# ./autopairs.nix
		# ./actions-preview.nix
		# ./guess-indent.nix
		# ./trouble.nix
	];

	config.vim = {
        diagnostics.enable = true;
        diagnostics.config = {
            underline = true;
            update_in_insert = false;
            virtual_text = {
                spacing = 4;
                source = "if_many";
                prefix = "●";
                # this will set set the prefix to a function that returns the diagnostics icon based on the severity
                # prefix = "icons",
            };
            severity_sort = true;

            # signs = {
            #   text = {
            #     [vim.diagnostic.severity.ERROR] = LazyVim.config.icons.diagnostics.Error,
            #     [vim.diagnostic.severity.WARN] = LazyVim.config.icons.diagnostics.Warn,
            #     [vim.diagnostic.severity.HINT] = LazyVim.config.icons.diagnostics.Hint,
            #     [vim.diagnostic.severity.INFO] = LazyVim.config.icons.diagnostics.Info,
            #   },
            # },
        };

		lsp = {
			enable = true;
			formatOnSave = false;
			inlayHints.enable = true;
			mappings = {
				openDiagnosticFloat = "<leader>ld";
			};
			lspconfig.enable = true;
            servers = {
                "*" = {
                    root_markers = [
                        ".git"
                    ];
                    capabilities = {
                        textDocument = {
                            semanticTokens = {
                                multilineTokenSupport = true;
                            };
                        };
                    };
                };

                haskell = {
                    filetypes = ["haskell" "lhaskell" "cabal"];
                };
            };
		};
	};
}
