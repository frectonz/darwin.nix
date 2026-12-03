{ pkgs, ... }:
{
  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry_mac;
    defaultCacheTtl = 28800;
    maxCacheTtl = 28800;
  };
  programs.gpg.enable = true;

  # Don't store the GPG passphrase in the macOS keychain
  targets.darwin.defaults."org.gpgtools.common".UseKeychain = false;
}
