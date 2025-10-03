{ pkgs, ... }:
{
  imports = [
    # include NixOS-WSL modules
    #<nixos-wsl/modules>
  ];

  programs.nix-ld.enable = true;

  networking.hostName = "wsl";

  networking.networkmanager.enable = true;

  wsl = {
    enable = true;
    defaultUser = "muhaki";
    startMenuLaunchers = true;
  };

  environment.systemPackages = with pkgs; [
    git
    neovim
    wget

    neofetch
    nnn

    nixfmt-rfc-style
    # nixpkgs-fmt # nix code formatter for nixpkgs
    nixd # nix Language Server Protocal (LSP)
    #	vscode
  ];

  programs.fish = {
    enable = true;
  };


  system.stateVersion = "24.05"; # Did you read the comment?
}
