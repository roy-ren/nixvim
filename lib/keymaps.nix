# lib/keymaps.nix
{lib}: let
  mkKeymap = {
    mode,
    key,
    action,
    desc ? null,
    lua ? false,
    remap ? false,
  }: {
    inherit mode key;

    action =
      if lua
      then {__raw = action;}
      else action;

    options =
      lib.optionalAttrs (desc != null) {inherit desc;}
      // lib.optionalAttrs remap {inherit remap;};
  };
in {
  inherit mkKeymap;
}
