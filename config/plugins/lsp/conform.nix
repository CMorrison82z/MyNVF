{ pkgs, ... }:
{
	# Additional dependencies
	config.vim = {
		extraPackages = with pkgs; [
			# Used to format Lua code
			stylua
			rustfmt
		];
		formatter.conform-nvim = {
			enable = true;
			setupOpts = {
				notify_on_error = false;
				format_on_save = null;
				# NOTE: 
				# Conditional format_on_save function :
				#
				# format_on_save = ''
				#   function(bufnr)
				#     -- Disable "format_on_save lsp_fallback" for lanuages that don't
				#     -- have a well standardized coding style. You can add additional
				#     -- lanuages here or re-enable it for the disabled ones.
				#     local disable_filetypes = { c = true, cpp = true }
				#     if disable_filetypes[vim.bo[bufnr].filetype] then
				#       return nil
				#     else
				#       return {
				#         timeout_ms = 500,
				#         lsp_format = "fallback",
				#       }
				#     end
				#   end
				# '';
				formatters_by_ft = {
					lua = [ "stylua" ];
					rust = [ "rustfmt" {lsp_format = "fallback";} ];
					# Conform can also run multiple formatters sequentially
					# python = [ "isort "black" ];
					#
					# You can use 'stop_after_first' to run the first available formatter from this list
					#javascript = {
					# __unkeyed-1 = "prettierd";
					# __unkeyed-2 = "prettier";
					# stop_after_first = true;
					#};
				};
				formatters = { 
					injected = { options = {ignore_errors = true;};};
				};
				default_format_opts = {
					lsp_format = "fallback";
				};
			};
		};
		keymaps = [
			{
				mode = "";
				key = "<leader>lf";
				lua = true;
				action = ''
					function()
						require('conform').format { async = true, lsp_fallback = true, timeout_ms = 3000, formatters = {"injected"}  }
					end
				'';
				desc = "[F]ormat buffer";
			}
		];

	};
}
