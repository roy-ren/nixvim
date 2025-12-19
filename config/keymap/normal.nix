{lib, ...}: let
  km = import ../../lib/keymaps.nix {inherit lib;};

  keymapSpecs = [
    # Esc
    {
      mode = "n";
      key = "<Esc>";
      action = "<cmd>nohlsearch<CR>";
    }
    {
      mode = "t";
      key = "<Esc>";
      action = "<C-\\><C-n>";
    }

    # Diagnostics
    {
      mode = "n";
      key = "<leader>q";
      action = "vim.diagnostic.setloclist";
      desc = "Open diagnostic Quickfix list";
      lua = true;
    }
    {
      mode = "n";
      key = "<leader>do";
      action = "vim.diagnostic.open_float";
      desc = "Open diagnostic Float";
      lua = true;
    }

    # Disable arrows
    {
      mode = "n";
      key = "<left>";
      action = "<cmd>echo \"Use h to move!!\"<CR>";
    }
    {
      mode = "n";
      key = "<right>";
      action = "<cmd>echo \"Use l to move!!\"<CR>";
    }
    {
      mode = "n";
      key = "<up>";
      action = "<cmd>echo \"Use k to move!!\"<CR>";
    }
    {
      mode = "n";
      key = "<down>";
      action = "<cmd>echo \"Use j to move!!\"<CR>";
    }

    # Window movement
    {
      mode = "n";
      key = "<C-h>";
      action = "<C-w><C-h>";
      desc = "Move focus left";
    }
    {
      mode = "n";
      key = "<C-l>";
      action = "<C-w><C-l>";
      desc = "Move focus right";
    }
    {
      mode = "n";
      key = "<C-j>";
      action = "<C-w><C-j>";
      desc = "Move focus down";
    }
    {
      mode = "n";
      key = "<C-k>";
      action = "<C-w><C-k>";
      desc = "Move focus up";
    }

    # Save / copy
    {
      mode = "n";
      key = "<C-s>";
      action = "<cmd>w<CR>";
      desc = "save file";
    }
    {
      mode = "n";
      key = "<C-c>";
      action = "<cmd>%y+<CR>";
      desc = "copy whole file";
    }

    # -- 手动格式化快捷键（可选）
    {
      mode = "n";
      key = "<leader>fm";
      action = ''
        function()
          require("conform").format {
            async = true,
            lsp_format = "fallback",
          }
        end
      '';
      desc = "[F]ormat buffer";
      lua = true;
    }

    # Comment
    {
      mode = "n";
      key = "<leader>/";
      action = "gcc";
      desc = "toggle comment";
      remap = true;
    }
    {
      mode = "v";
      key = "<leader>/";
      action = "gc";
      desc = "toggle comment";
      remap = true;
    }

    # LazyGit
    {
      mode = "n";
      key = "lg";
      action = "<cmd>LazyGit<CR>";
    }

    # Noice
    {
      mode = "n";
      key = "<leader>nd";
      action = "<cmd>Noice dismiss<CR>";
      desc = "Dismiss Noice";
    }
    {
      mode = ["n"];
      key = "]e";
      lua = true;
      action = ''
        function()
          vim.diagnostic.jump {
            count = 1,
            severity = vim.diagnostic.severity.ERROR,
            wrap = true,
            float = false,
            direction = 1,
          }
        end
      '';
      desc = "Next Error";
    }
    {
      mode = ["n"];
      key = "[e";
      lua = true;
      action = ''
        function()
          vim.diagnostic.jump {
            count = 1,
            severity = vim.diagnostic.severity.ERROR,
            wrap = true,
            float = false,
            direction = -1,
          }
        end
      '';
      desc = "Prev Error";
    }
    {
      mode = ["n"];
      key = "[w";
      lua = true;
      action = ''
        function()
          vim.diagnostic.jump {
            count = 1,
            severity = vim.diagnostic.severity.WARN,
            wrap = true,
            float = false,
            direction = -1,
          }
        end
      '';
      desc = "Prev Warning";
    }
  ];
in {
  keymaps = map km.mkKeymap keymapSpecs;
}
