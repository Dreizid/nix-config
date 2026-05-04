{
  inputs,
  system,
  pkgs,
  configVars,
  ...
}:

{
  # Load all sibling .nix files from hosts/common/core
  imports = [
    inputs.home-manager.nixosModules.home-manager
    ./git.nix
  ];

  home-manager.extraSpecialArgs = { inherit inputs configVars system; };

  time.timeZone = "Asia/Manila";

  nix = {
    optimise.automatic = true;
    # Nix garbage collection to delete anything older than 7d every week
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };

    settings = {
      # Enable nix flakes
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };

  };

  environment.systemPackages = [
    pkgs.vim
    pkgs.git
    pkgs.unzip
  ];

}
