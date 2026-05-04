{ inputs, system, ... }:

{
  home.packages = [ inputs.nvim.packages.${system}.default ];
}
