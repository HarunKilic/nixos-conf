## How Tos

### Modify configuration.yml on new machine

##### Add those lines:
```nix
{
    ...
    services.openssh.enable = true;
    nix.settings.experimental-features = ["nix-command" "flakes"];
    nix.settings.trusted-users = ["root" "muhaki"];
    ...
}
```
Then run:
```sh
sudo nixos-rebuild switch
```

### Add SSH Key to new machine
```sh
ssh-copy-id -i ~/.ssh/id_ed25519.pub muhaki@IP
```

Add add this line to your host machine in `~/.ssh/config`
```sh
Host MACHINE-NAME
HostName IP
User muhaki
IdentityFile ~/.ssh/id_ed25519
```