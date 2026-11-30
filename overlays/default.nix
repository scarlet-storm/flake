{ lib }: {
  wrappers =
    final: prev:
    (lib.filesystem.packagesFromDirectoryRecursive {
      callPackage = final.callPackage;
      directory = ./wrappers;
    });
  aliases = (final: prev: import ./aliases.nix { pkgs = final; });
}
