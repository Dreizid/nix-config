{ ... }:

{
  programs.oh-my-posh = {
    enable = true;
    enableZshIntegration = true;
    configFile = ./tonybaloney.omp.json;
  };
}
