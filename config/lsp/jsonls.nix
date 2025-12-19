{
  lsp.servers.jsonls = {
    enable = true;
    config = {
      settings = {
        json = {
          validate = {enable = true;};
          # schemas = require("schemastore").json.schemas(),
        };
      };
    };
  };
}
