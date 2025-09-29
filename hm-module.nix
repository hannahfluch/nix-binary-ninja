{ self, ... }:
{ config, lib, ... }:
let
  cfg = config.programs.binary-ninja;
in
{
  imports = [
    ./options.nix
  ];

  config = lib.mkIf cfg.enable {
    # nixpkgs.overlays = [ self.overlays.default ]; => problematic if `useGlobalPkgs` is used
    home.packages = [ cfg.package ];
  };
}
