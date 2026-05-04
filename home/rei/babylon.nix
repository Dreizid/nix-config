# home-manager configuration for 'babylon' (nixos-wsl)
{
  configVars,
  ...
}:

{
  imports = [
    ./common/core
    ./common/features/cli
    ./common/features/scripts
    ./common/features/nvim.nix
    ./common/features/git.nix
    ./common/features/lazygit.nix
    ./common/features/dev
  ];

  home = {
    stateVersion = "25.11";
    username = configVars.username;
    homeDirectory = "/home/${configVars.username}";
  };

  programs.home-manager.enable = true;
}
