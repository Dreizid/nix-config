{ pkgs,
  ... 
}:

{
  imports = [
    ./zsh.nix
    ./eza.nix
    ./zoxide.nix
    ./fd.nix
    ./oh-my-posh.nix
    ./tmux.nix
    ./glow.nix
  ];
  
  home.packages = with pkgs; [
    ripgrep
    fzf
    bat
  ];
}
