{
  flake,
  lib,
  ...
}:
let
  flakeInputs = lib.filterAttrs (_: lib.isType "flake") flake.inputs;
in
{
  imports = [
    flake.inputs.determinate.darwinModules.default
  ];

  determinateNix = {
    enable = true;
    shellCompletions.enable = false;
    registry = lib.mapAttrs (_: f: { flake = f; }) flakeInputs;
    customSettings = {
      extra-experimental-features = "fetch-closure";
      sandbox = true;
      nix-path = lib.mapAttrsToList (n: _: "${n}=flake:${n}") flakeInputs;
      connect-timeout = 10;
      http-connections = 25;
      download-attempts = 5;
      trusted-users = [
        "root"
        "frectonz"
      ];
    };
  };
}
