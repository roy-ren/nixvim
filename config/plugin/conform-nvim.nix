{
  lib,
  pkgs,
  ...
}: {
  plugins.conform-nvim = {
    enable = true;
    settings = {
      formatters_by_ft = {
        lua = ["stylua"];
        python = ["isort" "black"];
        rust = ["rustfmt"];
        javascript = {
          __unkeyed-1 = "prettierd";
          __unkeyed-2 = "prettier";
          timeout_ms = 2000;
          stop_after_first = true;
        };
        nix = ["alejandra"];
        json = ["jq"];
        bash = [
          "shellcheck"
          "shellharden"
          "shfmt"
        ];
        yaml = ["yamlfix"];
        go = ["gofmt"];
        cpp = ["clang_format"];
        "_" = [
          "squeeze_blanks"
          "trim_whitespace"
          "trim_newlines"
        ];
      };
      format_on_save = ''
        function(bufnr)
          vim.g.slow_format_filetypes = vim.g.slow_format_filetypes or {}

          if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
            return
          end

          local ft = vim.bo[bufnr].filetype

          if vim.g.slow_format_filetypes[ft] then
            return
          end

          local function on_format(err)
            if err and err:match("timeout$") then
              vim.g.slow_format_filetypes[ft] = true
            end
          end

          return { timeout_ms = 200, lsp_format = "fallback" }, on_format
        end
      '';
      # format_after_save =
      #   # Lua
      #   ''
      #     function(bufnr)
      #       if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
      #         return
      #       end
      #
      #       if not slow_format_filetypes[vim.bo[bufnr].filetype] then
      #         return
      #       end
      #
      #       return { lsp_fallback = true }
      #     end
      #   '';
      log_level = "warn";
      notify_on_error = false;
      notify_no_formatters = false;
      formatters = {
        shellcheck = {
          command = lib.getExe pkgs.shellcheck;
        };
        shfmt = {
          command = lib.getExe pkgs.shfmt;
        };
        shellharden = {
          command = lib.getExe pkgs.shellharden;
        };
        squeeze_blanks = {
          command = lib.getExe' pkgs.coreutils "cat";
        };
      };
    };
  };
}
