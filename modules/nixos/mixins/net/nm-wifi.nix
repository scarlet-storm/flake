{ pkgs, ... }:

{
  networking.networkmanager = {
    enable = true;
    # iwd development has stalled
    ethernet.macAddress = "stable";
    wifi.backend = "wpa_supplicant";
    wifi.scanRandMacAddress = true;
    wifi.macAddress = "stable";
    wifi.powersave = false;
    connectionConfig = {
      "connection.llmnr" = 0;
      "connection.mdns" = 0;
      "connection.dns-over-tls" = 0;
      "connection.stable-id" = "\${CONNECTION}-\${BOOT}-\${DEVICE}";
      "ipv4.dhcp-client-id" = "stable";
      "ipv4.dhcp-send-hostname" = 0;
      "ipv6.ip6-privacy" = 2;
      "ipv6.addr-gen-mode" = "stable-privacy";
      "ipv6.dhcp-send-hostname" = 0;
      "ipv6.dhcp-duid" = "stable-uuid";
      "ipv6.dhcp-iaid" = "stable";
    };
    settings = {
      "connection-ethernet" = {
        "match-device" = "type:ethernet";
        "connection.stable-id" = "\${MAC}";
        "connection.mdns" = 2;
      };
    };
  };
  environment.systemPackages = [ pkgs.iw ];
}
