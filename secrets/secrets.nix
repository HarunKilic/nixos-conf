let
  # Systems
  nixos-tiny-desktop = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFM4+1YDJP3H5Z1elXAeXfflaRW1N13nCqAGJ/TW6y/i";

  systems = [
    nixos-tiny-desktop
  ];

  # Users
  muhaki = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAWb1n9n/88lUXOUxTJZLOTSntgsuYK9UBu0IJhyEiix harunkilic@live.dk";

  users = [
    muhaki
  ];
in
{
  "secret1.age".publicKeys = [
    nixos-tiny-desktop
    muhaki
  ];
  "muhaki-secrets.age".publicKeys = users ++ systems;
}
