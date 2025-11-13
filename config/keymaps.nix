{
  config.vim.keymaps = [
	{
		mode = "n";
		key = "<Esc>";
      	silent = true;
		action = "<cmd>nohlsearch<CR>";
	}
	{
		mode = "n";
		key = "#";
      	silent = true;
		action = ":b#<CR>";
	}
    {
        key = "<leader>bw";
        mode = "n";
        silent = true;
        desc = "Toggle line wrap";
		action = "<cmd>set invwrap<CR>";
    }
    {
		mode = "n";
		key = "<leader>bl";
      	silent = true;
		action = "<cmd>set invlist<CR>";
	}
	{
		mode = "n";
		key = "<Esc>";
      	silent = true;
		action = "<cmd>nohlsearch<CR>";
	}
    {
	  # TODO: Does this remap ?
      key = "r";
      mode = "n";
      silent = true;
      action = "<C-r>";
    }

    {
      key = "|";
      mode = "n";
      silent = true;
      desc = "Vertical Split";
      action = ":vsplit<CR>";
    }
    {
      key = "\\";
      mode = "n";
      silent = true;
      desc = "Horizontal Split";
      action = ":split<CR>";
    }
    {
      key = "x";
      mode = "n";
      silent = true;
      lua = true;
      desc = "Delete character without yanking it";
      action =
        #lua
        ''
          function()
            if vim.fn.col "." == 1 then
              local line = vim.fn.getline "."
              if line:match "^%s*$" then
                vim.api.nvim_feedkeys('"_dd', "n", false)
                vim.api.nvim_feedkeys("$", "n", false)
              else
                vim.api.nvim_feedkeys('"_x', "n", false)
              end
            else
              vim.api.nvim_feedkeys('"_x', "n", false)
            end
          end
        '';
    }
    
  ];
}
