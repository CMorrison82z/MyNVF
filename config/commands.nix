{ lib, ... }:
{
    vim.augroups = [ { name = "UserSetup"; } ];

    vim.autocmds = [
        # Toggle inlay hints based on mode
        {
            event = [ "ModeChanged" ];
            # pattern = [ "*" ];
            group = "UserSetup";
            desc = "Notify after saving Lua file";
            callback = lib.generators.mkLuaInline ''
                function()
                    local new_mode = vim.v.event.new_mode
                    local is_normal_mode = new_mode == 'n'

                    vim.diagnostic.enable(is_normal_mode)

                    vim.lsp.inlay_hint.enable(is_normal_mode)
                end
            '';
        }
        # Reclaim tab settings from treesitter.
        # {
        #     event = [ "FileType" ];
        #     pattern = [ "*" ];
        #     group = "UserSetup";
        #     desc = "Notify after saving Lua file";
        #     callback = lib.generators.mkLuaInline ''
        #         function()
        #                vim.bo.expandtab    = vim.opt.expandtab.value
        #                vim.bo.shiftwidth   = vim.opt.shiftwidth.value
        #                vim.bo.tabstop      = vim.opt.tabstop.value
        #         end
        #     '';
        # }
    ];
}

