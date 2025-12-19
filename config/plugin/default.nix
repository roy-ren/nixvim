{
  imports = with builtins;
    map (fn: ./${fn}) (filter (fn: fn != "default.nix") (attrNames (readDir ./.)));

  plugins = {
    bufferline.enable = true;
    web-devicons.enable = true;
  };
}
