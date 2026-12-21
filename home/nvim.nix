{
  pkgs,
  config,
  inputs,
  ...
}:
{
  imports = [
    inputs.nixvim.homeModules.nixvim
  ];
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    clipboard = {
      providers.wl-copy.enable = true;
      register = "unnamedplus";
    };

    colorschemes.catppuccin.enable = true;

    globals.mapleader = " ";

    opts = {
      number = true;
      relativenumber = true;
      autowrite = true;
      cursorline = true;
      ignorecase = true;
      list = true;
      confirm = true;
      completeopt = "menu,menuone,noselect";
      expandtab = true;
      termguicolors = true;
      mouse = "a";
      smartcase = true;
      linebreak = true;
      undofile = true;
      undolevels = 2000;
      wrap = false;
      updatetime = 300;
      smoothscroll = true;
      tabstop = 4;
      shiftwidth = 4;
    };

    diagnostic.settings = {
      virtual_text = true;
      severity_sort = true;
      update_in_insert = false;
    };

    keymaps =
      map
        (m: {
          inherit (m) mode key action;
          options = {
            inherit (m) desc;
            silent = true;
          };
        })
        [
          # Find
          {
            mode = "n";
            key = "<leader>ff";
            action = "<cmd>FzfLua files<cr>";
            desc = "Find files";
          }
          {
            mode = "n";
            key = "<leader>fg";
            action = "<cmd>FzfLua live_grep<cr>";
            desc = "Live grep";
          }
          {
            mode = "n";
            key = "<leader>fo";
            action = "<cmd>FzfLua oldfiles<cr>";
            desc = "Recent files";
          }
          {
            mode = "n";
            key = "<leader>fh";
            action = "<cmd>FzfLua helptags<cr>";
            desc = "Help tags";
          }
          {
            mode = "n";
            key = "<leader>fk";
            action = "<cmd>FzfLua keymaps<cr>";
            desc = "Keymaps";
          }
          {
            mode = "n";
            key = "<leader>fd";
            action = "<cmd>FzfLua lsp_definitions<cr>";
            desc = "LSP definitions";
          }
          {
            mode = "n";
            key = "<leader>fr";
            action = "<cmd>FzfLua lsp_references<cr>";
            desc = "LSP references";
          }
          {
            mode = "n";
            key = "<leader>fs";
            action = "<cmd>FzfLua lsp_document_symbols<cr>";
            desc = "Document symbols";
          }
          {
            mode = "n";
            key = "<leader>fS";
            action = "<cmd>FzfLua lsp_workspace_symbols<cr>";
            desc = "Workspace symbols";
          }

          # Git
          {
            mode = "n";
            key = "<leader>gs";
            action = "<cmd>Gitsigns stage_hunk<cr>";
            desc = "Stage hunk";
          }
          {
            mode = "v";
            key = "<leader>gs";
            action = ":Gitsigns stage_hunk<cr>";
            desc = "Stage selection";
          }
          {
            mode = "n";
            key = "<leader>gr";
            action = "<cmd>Gitsigns reset_hunk<cr>";
            desc = "Reset hunk";
          }
          {
            mode = "v";
            key = "<leader>gr";
            action = ":Gitsigns reset_hunk<cr>";
            desc = "Reset selection";
          }
          {
            mode = "n";
            key = "<leader>gp";
            action = "<cmd>Gitsigns preview_hunk<cr>";
            desc = "Preview hunk";
          }
          {
            mode = "n";
            key = "<leader>gb";
            action = "<cmd>Gitsigns blame_line<cr>";
            desc = "Blame line";
          }
          {
            mode = "n";
            key = "<leader>gd";
            action = "<cmd>Gitsigns diffthis<cr>";
            desc = "Diff this";
          }

          # Code
          {
            mode = [
              "n"
              "v"
            ];
            key = "<leader>ca";
            action.__raw = "function() vim.lsp.buf.code_action() end";
            desc = "Code action";
          }
          {
            mode = "n";
            key = "<leader>cr";
            action.__raw = "function() vim.lsp.buf.rename() end";
            desc = "Rename symbol";
          }
          {
            mode = [
              "n"
              "v"
            ];
            key = "<leader>cf";
            action.__raw = ''function() require("conform").format({ async = true, lsp_format = "fallback" }) end'';
            desc = "Format buffer/selection";
          }

          # Refactor / search and replace
          {
            mode = "n";
            key = "<leader>rr";
            action = "<cmd>GrugFar<cr>";
            desc = "Search and replace";
          }
          {
            mode = "v";
            key = "<leader>rw";
            action = ":GrugFarWithin<cr>";
            desc = "Replace in selection";
          }

          # Diagnostics
          {
            mode = "n";
            key = "<leader>xx";
            action = "<cmd>FzfLua diagnostics_workspace<cr>";
            desc = "Workspace diagnostics";
          }
          {
            mode = "n";
            key = "<leader>xb";
            action = "<cmd>FzfLua diagnostics_document<cr>";
            desc = "Buffer diagnostics";
          }
          {
            mode = "n";
            key = "<leader>xl";
            action.__raw = "function() vim.diagnostic.setloclist({ open = true }) end";
            desc = "Location list";
          }
          {
            mode = "n";
            key = "<leader>xq";
            action.__raw = "function() vim.diagnostic.setqflist({ open = true }) end";
            desc = "Quickfix list";
          }

          # Buffers
          {
            mode = "n";
            key = "<leader>bb";
            action = "<cmd>FzfLua buffers<cr>";
            desc = "Buffers";
          }
          {
            mode = "n";
            key = "<leader>bd";
            action.__raw = ''function() require("snacks").bufdelete() end'';
            desc = "Delete buffer";
          }

          # Windows
          {
            mode = "n";
            key = "<leader>ws";
            action = "<cmd>split<cr>";
            desc = "Split window";
          }
          {
            mode = "n";
            key = "<leader>wv";
            action = "<cmd>vsplit<cr>";
            desc = "Split window vertically";
          }
          {
            mode = "n";
            key = "<leader>wd";
            action = "<cmd>close<cr>";
            desc = "Close window";
          }
          {
            mode = "n";
            key = "<leader>ww";
            action = "<cmd>wincmd w<cr>";
            desc = "Other window";
          }

          # Terminal / Todo
          {
            mode = "n";
            key = "<leader>tt";
            action.__raw = ''function() require("snacks").terminal.toggle() end'';
            desc = "Toggle terminal";
          }
          {
            mode = "n";
            key = "<leader>tf";
            action = "<cmd>TodoFzfLua<cr>";
            desc = "Todo comments";
          }

          # Explorer
          {
            mode = "n";
            key = "<leader>e";
            action.__raw = ''function() require("snacks").explorer() end'';
            desc = "File explorer";
          }
        ];

    plugins = {
      lualine = {
        enable = true;
        settings.sections.lualine_x = [
          "lsp_status"
          "encoding"
          "fileformat"
          "filetype"
        ];
      };

      treesitter = {
        enable = true;
        highlight.enable = true;
        indent.enable = true;
        grammarPackages = with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [
          bash
          go
          cpp
          json
          nix
          python
          rust
          toml
          yaml
        ];
      };

      lsp = {
        enable = true;

        servers = {
          rust_analyzer = {
            enable = true;
            package = null;
            installCargo = false;
            installRustc = false;
          };
          clangd = {
            enable = true;
            package = null;
          };
          arduino_language_server = {
            enable = true;
            package = null;
            cmd = [
              "${pkgs.arduino-language-server}/bin/arduino-language-server"
              "-cli"
              "${pkgs.arduino-cli}/bin/arduino-cli"
              "-clangd"
              "${pkgs.clang-tools}/bin/clangd"
              "-cli-config"
              "/home/raikashah/.arduino15/arduino-cli.yaml"
              "-fqbn"
              "arduino:avr:uno"
            ];
            extraOptions.before_init = config.lib.nixvim.mkRaw ''
              function(params)
                params.capabilities.textDocument.semanticTokens = vim.NIL
                params.capabilities.workspace.semanticTokens = vim.NIL
              end
            '';
          };
          ruff = {
            enable = true;
            package = null;
          };
          gopls = {
            enable = true;
            package = null;
          };
          nixd = {
            enable = true;
            package = null;
          };
        };
      };

      conform-nvim = {
        enable = true;

        settings = {
          formatters_by_ft = {
            rust = [ "rustfmt" ];
            python = [ "ruff_format" ];
            go = [ "gofmt" ];
            nix = [ "nixfmt" ];

          };
          format_on_save = {
            timeout_ms = 2000;
            lsp_format = "fallback";
          };
        };
      };
      snacks = {
        enable = true;
        settings = {
          input = {
            enabled = true;
          };
        };
      };
      which-key = {
        enable = true;
        settings = {
          delay = 300;
          triggers = [
            {
              __unkeyed-1 = "<leader>";
              mode = [
                "n"
                "v"
              ];
            }
          ];
          spec = [
            {
              __unkeyed-1 = "<leader>f";
              group = "Find";
            }
            {
              __unkeyed-1 = "<leader>g";
              group = "Git";
            }
            {
              __unkeyed-1 = "<leader>c";
              group = "Code";
            }
            {
              __unkeyed-1 = "<leader>r";
              group = "Refactor / Replace";
            }
            {
              __unkeyed-1 = "<leader>x";
              group = "Diagnostics";
            }
            {
              __unkeyed-1 = "<leader>b";
              group = "Buffers";
            }
            {
              __unkeyed-1 = "<leader>w";
              group = "Windows";
            }
            {
              __unkeyed-1 = "<leader>t";
              group = "Terminal / Todo";
            }
          ];
        };
      };
      lint = {
        enable = true;

        lintersByFt = {
          nix = [ "statix" ];
        };
      };
      blink-cmp = {
        enable = true;
        settings = {
          keymap = {
            preset = "enter";
            "<C-y>" = [ "select_and_accept" ];
            "<Tab>" = [
              "snippet_forward"
              "select_next"
              "fallback"
            ];
            "<S-Tab>" = [
              "snippet_backward"
              "select_prev"
              "fallback"
            ];
          };
        };
      };

      mini-icons.enable = true;
      fzf-lua.enable = true;
      gitsigns.enable = true;
      fidget.enable = true;
      flash.enable = true;
      todo-comments.enable = true;
      mini-pairs.enable = true;
      grug-far.enable = true;
    };

  };

}
