{
    imports = [
        ./aerial.nix
        ./alpha.nix
        ./neotree.nix
        ./telescope.nix
        ./toggleterm.nix
        ./which-key.nix
        # ./git
        # ./dashboard.nix
        # ./debug.nix
    ];
    config.vim = {
        visuals.nvim-cursorline.enable = true;
        visuals.fidget-nvim.enable = true;
        visuals.nvim-web-devicons.enable = true;
        ui.noice.enable = true;
        visuals.rainbow-delimiters.enable = true;
    };
}
