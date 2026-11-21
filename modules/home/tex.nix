{
  config,
  lib,
  pkgs,
  ...
}: {
  home.packages = lib.mkIf config.variables.texlive [pkgs.texliveFull];
}
