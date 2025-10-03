{
  containers.httpd = {
    autoStart = true;
    ephemeral = true; # Destroy the container when it stops
    privateNetwork = true;
    hostAddress = "192.168.100.10";
    localAddress = "192.168.100.11";
    forwardPorts = [
      {
        containerPort = 80;
        hostPort = 80;
      }
    ];
    config =
      { ... }:
      {
        services.httpd = {
          enable = true;
          adminAddr = "kilic@novuslab.locl";
        };
        networking.firewall.allowedTCPPorts = [ 80 ];
        system.stateVersion = "25.05";
      };
    bindMounts = {
      "/root/data" = {
        hostPath = "/home/muhaki/data/";
        isReadOnly = false;
      };
    };
  };

  containers.httpd2 = {
    autoStart = true;
    ephemeral = true; # Destroy the container when it stops
    privateNetwork = true;
    hostAddress = "192.168.100.10";
    localAddress = "192.168.100.12";
    forwardPorts = [
      {
        containerPort = 80;
        hostPort = 8080;
      }
    ];
    config = import ./httpd-confg.nix;
    bindMounts = {
      "/root/data" = {
        hostPath = "/home/muhaki/data/";
        isReadOnly = false;
      };
    };
  };
}
