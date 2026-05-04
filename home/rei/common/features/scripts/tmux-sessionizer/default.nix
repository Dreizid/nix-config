{ pkgs, ... }:
let
  bin = builtins.readFile ./tmux-sessionizer;
  dependencies = with pkgs; [ tmux fzf fd ];
in
{
  imports = [ ./config.nix ];
  home.packages = [
    (pkgs.writeShellScriptBin "tmux-sessionizer" ''
      # Inject the depencies into the PATH just for this script
      export PATH="${pkgs.lib.makeBinPath dependencies}:$PATH"
      ${bin}
    '')
  ];  
}
