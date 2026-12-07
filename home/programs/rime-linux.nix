{
  inputs,
  lib,
  pkgs,
  ...
}:

{
  config = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    xdg.configFile."fcitx5/profile".text = ''
      [Groups/0]
      Name=Default
      Default Layout=us
      DefaultIM=rime

      [Groups/0/Items/0]
      Name=keyboard-us
      Layout=

      [Groups/0/Items/1]
      Name=rime
      Layout=

      [GroupOrder]
      0=Default
    '';

    # Manage individual data files so Fcitx5 Rime can write its build and user dictionaries.
    xdg.dataFile = lib.mapAttrs' (
      name: source: lib.nameValuePair "fcitx5/rime/${name}" { inherit source; }
    ) (import ./rime-files.nix { inherit inputs pkgs; });
  };
}
