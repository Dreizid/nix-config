{
  description = "Home Manager configuration of rei";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvim.url = "path:/home/rei/nvf";
  };

  outputs =
    { nixpkgs, home-manager, ... }@inputs:
    let
      configVars = import ./vars;
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      specialArgs = { inherit inputs configVars system; };
    in
    {
      nixosConfigurations = {
        # Configuration for NixOS-WSL
        babylon = nixpkgs.lib.nixosSystem {
          inherit specialArgs;
          modules = [
            ./hosts/babylon
          ];
        };
      };

      homeConfigurations = {
        "rei" = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;

          # Specify your home configuration modules here, for example,
          # the path to your home.nix.
          extraSpecialArgs = specialArgs;
          modules = [
            ./home/rei/babylon.nix
          ];

          # Optionally use extraSpecialArgs
          # to pass through arguments to home.nix
        };
      };
    };
}
