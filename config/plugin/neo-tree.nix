{lib, ...}: let
  inherit (import ../../lib/keymaps.nix {inherit lib;}) mkKeymap;
in {
  plugins.neo-tree = {
    enable = true;
  };
  keymaps = [
    # <C-n> Toggle NeoTree (left)
    (mkKeymap {
      mode = "n";
      key = "<C-n>";
      lua = true;
      action = ''
        function()
          vim.cmd("Neotree left toggle reveal")
        end
      '';
    })

    # <leader>e Reveal current file
    (mkKeymap {
      mode = "n";
      key = "<leader>e";
      desc = "Reveal file in NeoTree";
      lua = true;
      action = ''
        function()
          vim.cmd("Neotree left reveal")
        end
      '';
    })

    # <leader>E Toggle NeoTree in cwd (float)
    (mkKeymap {
      mode = "n";
      key = "<leader>E";
      desc = "Toggle NeoTree in current directory";
      lua = true;
      action = ''
        function()
          vim.cmd("Neotree float toggle reveal_force_cwd")
        end
      '';
    })

    # <leader>b Toggle buffers tree (right)
    (mkKeymap {
      mode = "n";
      key = "<leader>b";
      desc = "Toggle NeoTree buffers";
      lua = true;
      action = ''
        function()
          vim.cmd("Neotree toggle show buffers right")
        end
      '';
    })

    # ls Git status (float)
    (mkKeymap {
      mode = "n";
      key = "ls";
      desc = "Show Git status in NeoTree";
      lua = true;
      action = ''
        function()
          vim.cmd("Neotree float git_status")
        end
      '';
    })
  ];
}
