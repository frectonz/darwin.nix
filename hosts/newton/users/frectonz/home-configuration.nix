{ pkgs, ... }:
{
  imports = [
    ./fd.nix
    ./gh.nix
    ./jj.nix
    ./nh.nix
    ./bat.nix
    ./git.nix
    ./gpg.nix
    ./lsd.nix
    ./btop.nix
    ./nushell.nix
    ./htop.nix
    ./pass.nix
    ./atuin.nix
    ./helix.nix
    ./direnv.nix
    ./nixvim.nix
    ./zellij.nix
    ./playwright.nix
    ./lazygit.nix
    ./ghostty.nix
    ./ripgrep.nix
    ./starship.nix
    ./carapace.nix
    ./asciinema.nix
    ./nix-index.nix
    ./difftastic.nix
    ./ca-certificates.nix
  ];

  home.packages = with pkgs; [
    duf
    wget
    openssh
    ffmpeg
    workspace
    mekuteriya
    mole-cleaner
  ];

  home.stateVersion = "24.11";
  programs.home-manager.enable = true;
}
