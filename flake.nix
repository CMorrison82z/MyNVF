{
    inputs = {
        nvf.url = "github:NotAShelf/nvf";
        # nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    };

    outputs = {
        nixpkgs,
        nvf,
        ...
        }: let
            systems = [
                "x86_64-linux"
                "aarch64-linux"
            ];

            forAllSystems = nixpkgs.lib.genAttrs systems;

            configModule = ./config;
        in {
            packages = forAllSystems (system: {
                default =
                    (nvf.lib.neovimConfiguration {
                        modules = [configModule];
                        pkgs = import nixpkgs {
                            inherit system;
                        };
                    })
                    .neovim;
            });
            formatter = nixpkgs.alejandra;
        };
}
