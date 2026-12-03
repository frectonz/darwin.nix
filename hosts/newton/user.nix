{ pkgs, ... }:
{
  users.users.frectonz = {
    name = "frectonz";
    home = "/Users/frectonz";
    shell = pkgs.nushell;
  };

  environment.shells = [ pkgs.nushell ];
  environment.systemPackages = [ pkgs.nushell ];
}
