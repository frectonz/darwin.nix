{ pkgs, perSystem, ... }:
pkgs.mkShell {
  packages = [
    pkgs.nh
    pkgs.git
    pkgs.nixd
    pkgs.statix
    perSystem.nix-darwin.darwin-rebuild
  ];

  NIX_CONFIG = "extra-experimental-features = fetch-closure";
}
