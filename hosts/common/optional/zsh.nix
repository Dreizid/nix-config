{ pkgs, configVars, ... }:

{
  programs.zsh = {
    enable = true;
  };
  users.users.${configVars.username}.shell = pkgs.zsh;
}
