{system, ...}: {
  clipboard = {
    register = "unnamedplus";
    providers = {
      pbcopy.enable = system == "aarch64-darwin";
      wl-copy.enable = system == "x86_64-linux";
    };
  };
}
