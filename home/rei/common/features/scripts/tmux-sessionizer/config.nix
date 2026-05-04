{ configVars, config, ... }:
let
  expandedPaths = paths: map (p: "${config.home.homeDirectory}/${p}") paths;
  toBashArray = list: "(" + (builtins.concatStringsSep " " (map (item: ''"${item}"'') list)) + ")";
in
{
  xdg.configFile = {
    "tmux-sessionizer/tmux-sessionizer.conf" = {
      text = ''
        TS_SEARCH_PATHS=${toBashArray (expandedPaths configVars.sessionizer.searchPaths)}
      '';
    };
  };
}
