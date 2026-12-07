{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

let
  managedFiles = lib.mapAttrs' (name: source: lib.nameValuePair "Library/Rime/${name}" source) (
    (import ./rime-files.nix { inherit inputs pkgs; })
    // {
      "squirrel.custom.yaml" = ../../config/rime/squirrel.custom.yaml;
    }
  );

  managedConfigVersion =
    "deploy-hook-version 4\n"
    + lib.concatStringsSep "\n" (
      # Store paths already identify package contents without building them during evaluation.
      lib.mapAttrsToList (
        target: source:
        let
          version = if builtins.isPath source then builtins.hashFile "sha256" source else source;
        in
        "${version}  ${target}"
      ) managedFiles
    );

  installManagedFiles = lib.concatStringsSep "\n" (
    lib.mapAttrsToList (
      target: source:
      let
        destination = "${config.home.homeDirectory}/${target}";
        temporary = "${destination}.home-manager-new";
      in
      ''
        /bin/mkdir -p ${lib.escapeShellArg (builtins.dirOf destination)}
        /usr/bin/install -m 0644 ${lib.escapeShellArg source} ${lib.escapeShellArg temporary}
        /bin/mv -f ${lib.escapeShellArg temporary} ${lib.escapeShellArg destination}
      ''
    ) managedFiles
  );
in
{
  config = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    home.file."Library/Rime/.dotfiles-config-version" = {
      text = managedConfigVersion + "\n";
      onChange = ''
        ${installManagedFiles}

        squirrel="/Library/Input Methods/Squirrel.app/Contents/MacOS/Squirrel"
        if [[ -x "$squirrel" ]]; then
          "$squirrel" --reload
        else
          echo "Squirrel is not installed; skipping Rime deployment." >&2
        fi
      '';
    };
  };
}
