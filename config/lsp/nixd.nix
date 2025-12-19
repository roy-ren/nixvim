{
  lsp.servers.nixd = {
    enable = true;
    config = {
      cmd = ["nixd"];
      settings = {
        nixd = {
          nixpkgs = {
            expr = "import <nixpkgs> { }";
          };
          formatting = {
            command = ["alejandra"];
          };
          options = {
            nixos = {
              expr = ".#nixosConfigurations.nixpad.options";
            };
            darwin = {
              expr = ".#nixosConfigurations.lagoon.options";
            };
            home_manager = {
              expr = ''
                .#homeConfigurations."aarch64-darwin@roy.options"
              '';
            };
          };
        };
      };
    };
  };
}
