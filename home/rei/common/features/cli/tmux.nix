{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    mouse = true;
    shortcut = "a";

    baseIndex = 1;
    keyMode = "vi";
    terminal = "tmux-256color";

    plugins = with pkgs.tmuxPlugins; [
      vim-tmux-navigator
      urlview
      tokyo-night-tmux
      tmux-thumbs
    ];

    extraConfig = ''
      bind -n C-f run-shell tmux-sessionizer
      set -as terminal-features ",alacritty:RGB"
    '';
  };
}
