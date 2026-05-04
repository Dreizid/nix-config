{ inputs, configVars, ... }:

{
  imports = [
    inputs.nixos-wsl.nixosModules.default
    ../common/core
    ../common/optional/zsh.nix
    ../common/users/rei
  ];

  wsl = {
    enable = true;
    defaultUser = configVars.username;
    wslConf = {
    };
  };
  networking = {
    hostName = "babylon";
  };

  nixpkgs.hostPlatform = "x86_64-linux";
  system.stateVersion = "25.11";
}
