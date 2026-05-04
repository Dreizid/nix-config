{
  lib,
  config,
  ...
}:
let
  inherit (lib) mkIf;
  hasPackage = pname: lib.any (p: p ? pname && p.pname == pname) config.home.packages;
  hasRipgrep = hasPackage "ripgrep";
  hasEza = hasPackage "eza";
  hasZoxide = hasPackage "zoxide";
  hasBat = hasPackage "bat";
  hasLazyGit = hasPackage "lazygit";
  hasGit = hasPackage "git";
in
{
  home.shell.enableZshIntegration = true;

  programs = {
    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      shellAliases = {
        gs = mkIf hasGit "git status";
        cd = mkIf hasZoxide "z";
        ls = mkIf hasEza "eza --icons --group-directories-first";
        ll = mkIf hasEza "eza -lh --icons --git";
        tree = mkIf hasEza "eza --tree";
        cat = mkIf hasBat "bat";
        grep = mkIf hasRipgrep "ripgrep";
        lg = mkIf hasLazyGit "lazygit";
        hms = "home-manager switch --flake .#rei && source ~/.zshrc";
      };
      initContent = ''
        bindkey -s ^f "tmux-sessionizer\n"
      '';
    };
  };
}
