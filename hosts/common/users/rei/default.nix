{ inputs, configVars, pkgs, config, ... }:

{
  users.users.${configVars.username} = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    uid = 1001;
    
    packages = [
      pkgs.home-manager
    ];
  };


  home-manager = {
    users.${configVars.username} = import ../../../../home/${configVars.username}/${config.networking.hostName}.nix;
  };
}
