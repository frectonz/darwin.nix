{ pkgs, ... }:
{
  programs.carapace = {
    enable = true;
    enableNushellIntegration = true;
    extraPackages = [ pkgs.fish ];
    environment.CARAPACE_BRIDGES = "zsh,fish,bash";
  };
}
