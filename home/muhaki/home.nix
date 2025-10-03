{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.username = lib.mkDefault "muhaki";
  home.homeDirectory = lib.mkDefault "/home/${config.home.username}";

  home.stateVersion = "24.11";

  home.packages = with pkgs; [
    kitty
    wofi
    vscode
    firefox
  ];

  home.file = { };

  home.sessionVariables = {
    # EDITOR = "vim";
  };

  programs.home-manager.enable = true;
}
