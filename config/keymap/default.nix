{
  # Sets the leader key to comma
  globals.mapleader = " ";

  imports = with builtins;
    map (fn: ./${fn}) (filter (fn: fn != "default.nix") (attrNames (readDir ./.)));
}
