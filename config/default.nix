{pkgs, lib, ...}: {
	imports = [
		./plugins
		./config.nix
		./keymaps.nix
        ./commands.nix
	];
	vim.startPlugins = [
		pkgs.vimPlugins.ts-comments-nvim
	];
}

