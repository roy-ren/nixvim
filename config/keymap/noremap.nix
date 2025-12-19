{lib, ...}: let
  km = import ../../lib/keymaps.nix {inherit lib;};
in {
  keymaps = [
    (km.mkKeymap {
      mode = ["n" "v"];
      key = "@";
      action = "@";
    })

    (km.mkKeymap {
      mode = ["n" "v"];
      key = "q";
      action = "q";
    })
  ];
}
