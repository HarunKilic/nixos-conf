{ config, ... }:
{
  imports = [
    ../common
    ./dotfiles
    ../features/cli
    ../features/desktop
    ./home.nix
  ];

  features = {
    cli = {
      fish.enable = true;
      fzf.enable = true;
      neofetch.enable = true;
    };

    desktop = {
      hyprland.enable = true;
      wayland.enable = true;
      fonts.enable = true;
    };
  };

  wayland.windowManager.hyprland = {
    settings = {
      monitor = [
        "HDMI-A-1,1440x1280@60.0,3280x1080,1.0"
        "HDMI-A-1,transform,1"
        "DP-2,1920x1080@144,0x0,1.0"
        "DP-3,2560x1440@144,720x1080,1.0"
      ];

      workspace = [
        "1,monitor:DP-3,default:true"
        "2,monitor:DP-2,default:true"
        "3,monitor:HDMI-A-1,default:true"
      ];
    };
  };
}
