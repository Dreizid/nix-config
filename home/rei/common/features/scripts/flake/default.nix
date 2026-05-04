{ pkgs, ... }:
let
  bin = builtins.readFile ./flake;
  dependencies = with pkgs; [ direnv ];
in
{
  home.packages = [
    (pkgs.writeShellScriptBin "flake" ''
      # Inject the depencies into the PATH just for this script
      export PATH="${pkgs.lib.makeBinPath dependencies}:$PATH"
      ${bin}
    '')
  ];
}
