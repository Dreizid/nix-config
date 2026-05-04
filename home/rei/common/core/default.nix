# home-manager configs that should be present in all machines
{
  inputs,
  lib,
  configVars,
  pkgs,
  ...
}:

{
  imports = [

  ];

  # Define a safe default in case these are not defined in home/{username}/{machine}.nix
  home = {
    username = lib.mkDefault configVars.username;
    homeDirectory = lib.mkDefault "/home/${configVars.username}";
    stateVersion = lib.mkDefault "25.11";

    sessionVariables = {
      EDITOR = "vim";
    };
  };

  home.packages = builtins.attrValues {
    inherit (pkgs)
      ripgrep
      unzip
      wget
      zip
      ;
  };
}
