{
  plugins.blink-cmp = {
    enable = true;
    setupLspCapabilities = true;
    settings = {
      appearance = import ./appearance.nix;
      completion = import ./completion.nix;
      keymap = {
        preset = "super-tab";
      };
      signature = {
        enabled = true;
      };
      sources = import ./source.nix;
    };
  };
}
