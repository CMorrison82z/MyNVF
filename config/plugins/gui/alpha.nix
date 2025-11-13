{
    config.vim = {
        dashboard.alpha = {
            enable = true;
            theme = null;
            layout = let
                padding = val: {
                    type = "padding";
                    inherit val;
                };
            in [
                (padding 4)
                {
                    opts = {
                        hl = "AlphaHeader";
                        position = "center";
                    };
                    type = "text";
                    val = [
                        "  ███▄    █ ▓█████  ▒█████   ██▒   █▓ ██▓ ███▄ ▄███▓ "
                        "  ██ ▀█   █ ▓█   ▀ ▒██▒  ██▒▓██░   █▒▓██▒▓██▒▀█▀ ██▒ "
                        " ▓██  ▀█ ██▒▒███   ▒██░  ██▒ ▓██  █▒░▒██▒▓██    ▓██░ "
                        " ▓██▒  ▐▌██▒▒▓█  ▄ ▒██   ██░  ▒██ █░░░██░▒██    ▒██  "
                        " ▒██░   ▓██░░▒████▒░ ████▓▒░   ▒▀█░  ░██░▒██▒   ░██▒ "
                        " ░ ▒░   ▒ ▒ ░░ ▒░ ░░ ▒░▒░▒░    ░ ▐░  ░▓  ░ ▒░   ░  ░ "
                        " ░ ░░   ░ ▒░ ░ ░  ░  ░ ▒ ▒░    ░ ░░   ▒ ░░  ░      ░ "
                        "    ░   ░ ░    ░   ░ ░ ░ ▒       ░░   ▒ ░░      ░    "
                        "          ░    ░  ░    ░ ░        ░   ░         ░    "
                        "                                 ░                   "
                    ];
                }
                (padding 2)
                {
                    type = "button";
                    val = "📄 New     ";
                    on_press.raw = "<cmd>ene<CR>";
                    opts = {
                        # hl = "comment";
                        keymap = [
                            "n"
                            "n"
                            "<cmd>:ene<CR>"
                            {
                                noremap = true;
                                silent = true;
                                nowait = true;
                            }
                        ];
                        shortcut = "n";

                        position = "center";
                        cursor = 3;
                        width = 38;
                        align_shortcut = "right";
                        hl_shortcut = "Keyword";
                    };
                }
                (padding 1)
                {
                    type = "button";
                    val = "🔍 Find";
                    # val = "U+1F50D Find";
                    # on_press.__raw = "require('telescope.builtin').findFiles";
                    opts = {
                        # hl = "comment";
                        keymap = [
                            "n"
                            "f"
                            "<cmd>:Telescope find_files<CR>"
                            {
                                noremap = true;
                                silent = true;
                                nowait = true;
                            }
                        ];
                        shortcut = "f";

                        position = "center";
                        cursor = 3;
                        width = 38;
                        align_shortcut = "right";
                        hl_shortcut = "Keyword";
                    };
                }
                (padding 1)
                {
                    type = "button";
                    val = "🔍 Grep";
                    # val = "U+1F50D Find";
                    # on_press.__raw = "require('telescope.builtin').liveGrep";
                    opts = {
                        # hl = "comment";
                        keymap = [
                            "n"
                            "/"
                            "<cmd>:Telescope live_grep<CR>"
                            {
                                noremap = true;
                                silent = true;
                                nowait = true;
                            }
                        ];
                        shortcut = "/";

                        position = "center";
                        cursor = 3;
                        width = 38;
                        align_shortcut = "right";
                        hl_shortcut = "Keyword";
                    };
                }
                (padding 1)
                {
                    type = "button";
                    val = "🌺 Recent  ";
                    on_press.__raw = "require('telescope.builtin').oldfiles";
                    opts = {
                        # hl = "comment";
                        keymap = [
                            "n"
                            "r"
                            "<cmd>:Telescope oldfiles<CR>"
                            {
                                noremap = true;
                                silent = true;
                                nowait = true;
                            }
                        ];
                        shortcut = "r";

                        position = "center";
                        cursor = 3;
                        width = 38;
                        align_shortcut = "right";
                        hl_shortcut = "Keyword";
                    };
                }
                (padding 1)
                {
                    type = "button";
                    val = "❌ Quit";
                    on_press.__raw = "function() vim.cmd[[qa]] end";
                    opts = {
                        # hl = "comment";
                        keymap = [
                            "n"
                            "q"
                            ":qa<CR>"
                            {
                                noremap = true;
                                silent = true;
                                nowait = true;
                            }
                        ];
                        shortcut = "q";

                        position = "center";
                        cursor = 3;
                        width = 38;
                        align_shortcut = "right";
                        hl_shortcut = "Keyword";
                    };
                }
            ];
        };
    };
}
