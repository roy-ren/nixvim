{
  lsp.servers.bashls = let
    shit = "shit";
  in {
    enable = true;
    config = {
      cmd = [
        "bash-language-server"
        "start"
      ];
    };
  };
}
