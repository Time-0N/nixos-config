{ pkgs, ... }: {
  programs.nixvim = {
    plugins.rustaceanvim = {
      enable = true;
      settings = {
        server.default_settings.rust-analyser = {
          check.command = "clippy";
          cargo.allFeatures = true;
          proMacro.enable = true;
          inlayHints.lifetimeElisionHints.enable = "skip_trivial";
        };
        dap.adapter = {
          type = "executable";
          command = "${pkgs.vscode-extensions.vadimcn.vscode-lldb}/share/vscode/extensions/vadimcn.vscode-lldb/adapter/codelldb";
          name = "codelldb";
        };
      };
    };
    plugins.crates.enable = true;
    plugins.dap.enable = true;
    plugins.dap-ui.enable = true;

    keymaps = [
      {
        mode = "n";
        key = "<leader>rr";
        action = "<cmd>RustLsp runnables<cr>";
      }
      {
        mode = "n";
        key = "<leader>rd";
        action = "<cmd>RustLsp debuggables<cr>";
      }
      {
        mode = "n";
        key = "<leader>re";
        action = "<cmd>RustLsp explainError<cr>";
      }
      {
        mode = "n";
        key = "<leader>rm";
        action = "<cmd>RustLsp expandMacro<cr>";
      }
    ];
  };
}
