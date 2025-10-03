{ ... }:
{
  services.httpd = {
    enable = true;
    adminAddr = "kilic@novuslab.locl";
  };
  networking.firewall.allowedTCPPorts = [ 80 ];
  system.stateVersion = "25.05";
}
