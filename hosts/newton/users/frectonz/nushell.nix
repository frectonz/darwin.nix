{ pkgs, ... }:
{
  programs.nushell = {
    enable = true;
    loadSessionVariables = true;
    settings.show_banner = false;
    shellAliases = {
      cp = "cp -i";
      mv = "mv -i";
      rm = "rm -i";
      cat = "bat";
      df = "duf";
      nix-shell = "nix-shell --command nu";

      lg = "lazygit";
      addall = "git add .";
      branches = "git branch";
      commit = "git commit -m";
      remotes = "git remote";
      clone = "git clone";
      pull = "git pull origin";
      push = "git push origin";
      pushup = "git push -u origin main";
      stat = "git status";

      dev = "nix develop -c nu";
      rebuild = "sudo darwin-rebuild switch --flake .";
    };
    extraEnv = ''
      $env.PATH = (
        $env.PATH
        | split row (char esep)
        | prepend [
          $"($env.HOME)/.local/bin"
          $"($env.HOME)/.cargo/bin"
          $"($env.HOME)/.blood/bin"
          $"($env.HOME)/.nix-profile/bin"
          $"/etc/profiles/per-user/($env.USER)/bin"
          "/run/current-system/sw/bin"
          "/nix/var/nix/profiles/default/bin"
          "/usr/local/bin"
        ]
        | uniq
      )
      if "REX_BIN_DIR" in $env {
        $env.PATH = ($env.PATH | prepend $env.REX_BIN_DIR | uniq)
      }
    '';
    extraConfig = ''
      def --env work [] {
        let dir = (workspace | str trim)
        if ($dir | is-not-empty) { cd $dir }
      }

      # Without SDKROOT, blood calls the xcrun shim, which opens the Command Line Tools prompt.
      def --wrapped blood [...args] {
        with-env { SDKROOT: "${pkgs.apple-sdk.sdkroot}" } { ^blood ...$args }
      }
    '';
    extraLogin = "gpgconf --launch gpg-agent";
  };
}
