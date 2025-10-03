{
  config,
  pkgs,
  inputs,
  ...
}:
{
  users.users.muhaki = {
    initialHashedPassword = "$y$j9T$oZfCYBk6jTAwaeSL3mFvT/$xuB5Fk5lMU4nq54Xe/ux/3pXDfXpjm4cVAzBtft1RV3";
    isNormalUser = true;
    description = "muhaki";
    extraGroups = [
      "wheel"
      "networkmanager"
      "libvirtd"
      "flatpak"
      "audio"
      "video"
      "plugdev"
      "input"
      "kvm"
      "qemu-libvirtd"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJDOegbFihr8ov3H0XVWJ5aV/yMau4fsfI3p1EXS+YhU kilic@DESKTOP-SPQS82O"
    ];

    packages = [ inputs.home-manager.packages.${pkgs.system}.default ];
  };

  home-manager.users.muhaki = import ../../../home/muhaki/${config.networking.hostName}.nix;
}
