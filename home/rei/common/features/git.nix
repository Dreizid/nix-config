{
  pkgs,
  configVars,
  lib,
  ...
}:

{
  programs = {
    git = {
      enable = true;

      settings = {
        user = {
          name = configVars.githubUsername;
          email = configVars.githubEmail;
        };

        extraConfig = {
          init.defaultBranch = "main";
        };
      };
      ignores = [
        ".direnv"
        ".zsh_history_local"
      ];
    };
  };
}
