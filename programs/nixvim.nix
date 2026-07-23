{ pkgs, ... }:

{
  programs.nixvim = {
    enable = true;
    viAlias = true;
    vimAlias = true;

    clipboard.providers.wl-copy.enable = true;

    globals = {
      mapleader = " ";
      maplocalleader = " ";
      loaded_netrw = 1;
      loaded_netrwPlugin = 1;
    };

    opts = {
      clipboard = "unnamedplus";
      backspace = "2";
      showcmd = true;
      autowrite = true;
      cursorline = true;
      autoread = true;

      tabstop = 2;
      shiftwidth = 2;
      shiftround = true;
      expandtab = true;
    };

    keymaps = [
      {
        mode = "n";
        key = "<Tab>";
        action = ">>";
        options = {
          noremap = true;
          silent = true;
        };
      }
      {
        mode = [ "x" "v" ];
        key = "<Tab>";
        action = ">gv";
        options = {
          noremap = true;
          silent = true;
        };
      }

      {
        mode = "n";
        key = "<S-Tab>";
        action = "<<";
        options = {
          noremap = true;
          silent = true;
        };
      }
      {
        mode = [ "x" "v" ];
        key = "<S-Tab>";
        action = "<gv";
        options = {
          noremap = true;
          silent = true;
        };
      }
    ];

    plugins = {
      comment.enable = true;

      diffview = {
        enable = true;
        settings = {
          use_icons = true;
        };
      };

      gitsigns.enable = true;

      lualine = {
        enable = true;
        settings = {
          options = {
            icons_enabled = true;
          };

          sections = {
            lualine_a = [
              {
                __raw = ''
                  {
                    "filename",
                    path = 1,
                  }
                '';
              }
            ];
          };
        };
      };

      nvim-autopairs.enable = true;

      nvim-tree = {
        enable = true;
        openOnSetup = false;
        settings = {
          view = {
            width = 30;
          };
        };
      };

      telescope = {
        enable = true;

        keymaps = {
          "<C-p>" = {
            action = "find_files";
          };

          "<C-f>" = {
            action = "live_grep";
          };

          "<Space>fh" = {
            action = "help_tags";
          };
        };
      };

      toggleterm = {
        enable = true;

        settings = {
          close_on_exit = true;
          persist_mode = false;
        };
      };

      treesitter = {
        enable = true;
        nixGrammars = true;
      };

      visual-multi.enable = true;
    };

    # LSP
    plugins.lsp = {
      enable = true;
      servers = {
        rust_analyzer = {
          enable = true;
          installCargo = true;
          installRustc = true;
        };
        gopls.enable = true;
        zls.enable = true;
        clangd.enable = true;
      };
    };

    plugins.cmp = {
      enable = true;
      autoEnableSources = true;
      settings = {
        snippet.expand = "function(args) require('luasnip').lsp_expand(args.body) end";
        sources = [
          { name = "nvim_lsp"; }
          { name = "luasnip"; }
          { name = "path"; }
          { name = "buffer"; }
        ];
        mapping = {
          "<CR>" = "cmp.mapping.confirm({ select = true })";
          "<Down>" = "cmp.mapping.select_next_item()";
          "<Up>" = "cmp.mapping.select_prev_item()";
          "<Esc>" = "cmp.mapping.abort()";
        };
      };
    };

    plugins.luasnip.enable = true;
    plugins.cmp_luasnip.enable = true;
    plugins.cmp-nvim-lsp.enable = true;
    plugins.cmp-path.enable = true;
    plugins.cmp-buffer.enable = true;

    extraPlugins = with pkgs.vimPlugins; [
      # Add plugins here if not supported by nixvim
    ];

    extraConfigLua = ''
      local comment = require("Comment.api")

      vim.keymap.set("n", "<C-/>", function()
        comment.toggle.linewise.current()
      end, { desc = "Toggle comment" })

      vim.keymap.set("x", "<C-/>", function()
        local esc = vim.api.nvim_replace_termcodes("<ESC>", true, false, true)
        vim.api.nvim_feedkeys(esc, "nx", false)

        comment.toggle.linewise(vim.fn.visualmode())
      end, { desc = "Toggle comment" })


      vim.keymap.set(
        "n",
        "<leader><Tab>",
        "<cmd>DiffviewOpen<CR>",
        {
          desc = "Open Diffview",
          silent = true,
        }
      )

      vim.keymap.set(
        "n",
        "<leader><S-Tab>",
        "<cmd>DiffviewClose<CR>",
        {
          desc = "Close Diffview",
          silent = true,
        }
      )


      vim.keymap.set(
        "n",
        "<leader>`",
        ":NvimTreeFindFileToggle<CR>",
        {
          silent = true,
        }
      )


      vim.keymap.set(
        "n",
        "<M-1>",
        "<cmd>ToggleTerm 1<CR>",
        {
          desc = "Terminal 1",
        }
      )

      vim.keymap.set(
        "n",
        "<M-2>",
        "<cmd>ToggleTerm 2<CR>",
        {
          desc = "Terminal 2",
        }
      )

      vim.keymap.set(
        "n",
        "<M-3>",
        "<cmd>ToggleTerm 3<CR>",
        {
          desc = "Terminal 3",
        }
      )
    '';
  };
}
