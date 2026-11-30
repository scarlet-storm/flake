{ inputs, ... }:
{
  pkgs,
  lib,
  config,
  ...
}:

{
  imports = [ inputs.lanzaboote.nixosModules.lanzaboote ];
  environment.systemPackages = [
    pkgs.sbsigntool
    pkgs.mokutil
  ];
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.supportsInitrdSecrets = lib.mkForce true;
  sops.secrets."efi/db.key.pem" = { };
  sops.secrets."efi/db.cert.pem" = { };
  boot.lanzaboote = {
    enable = true;
    publicKeyFile = config.sops.secrets."efi/db.cert.pem".path;
    privateKeyFile = config.sops.secrets."efi/db.key.pem".path;
  };
}
