{withSystem, ...}: {
  perSystem = {system, ...}: {
    devShells.default = withSystem system (
      {
        config,
        pkgs,
        ...
      }:
        pkgs.mkShell {
          name = "nixvim dev";
          meta.description = "Shell environment for modifying this Nixvim configuration";

          buildInputs = [
            config.packages.default
          ];
        }
    );
  };
}
