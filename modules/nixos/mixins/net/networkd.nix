{ pkgs, lib, ... }:

{
  networking.networkmanager.enable = false;
  systemd.network.enable = true;
  systemd.network.networks = {
    "90-lan" = {
      matchConfig.Type = "ether !wlan";
      networkConfig = {
        DHCP = "ipv4";
        DNSOverTLS = "no";
        IPv6LinkLocalAddressGenerationMode = "stable-privacy";
        IPv6PrivacyExtensions = "yes";
        IPv6AcceptRA = "yes";
        IPv4ReversePathFilter = "strict";
        MulticastDNS = lib.mkDefault false;
      };
    };
    # "20-wifi" = {
    #   matchConfig.Type = "wlan";
    #   matchConfig.WLANInterfaceType = "station";
    #   networkConfig = {
    #     DHCP = "ipv4";
    #     DNSOverTLS = "no";
    #     IPv6LinkLocalAddressGenerationMode = "stable-privacy";
    #     IPv6PrivacyExtensions = "yes";
    #     IPv6AcceptRA = "yes";
    #     IPv4ReversePathFilter = "strict";
    #     IgnoreCarrierLoss = "10s";
    #     MulticastDNS = false;
    #   };
    #   dhcpV4Config = {
    #     Anonymize = "yes";
    #   };
    # };
  };
  systemd.network.wait-online.anyInterface = true;
  # iwd development has stalled
  # networking.wireless.iwd.enable = true;
  # networking.wireless.iwd.settings = {
  #   General = {
  #     EnableNetworkConfiguration = false;
  #     AddressRandomization = "network";
  #     AddressRandomizationRange = "full";
  #     ManagementFrameProtection = 1;
  #   };
  #   Network = {
  #     EnableIPv6 = false;
  #   };
  #   DriverQuirks = {
  #     PowerSaveDisable = "ath10k*,ath12k*";
  #     # ath12k
  #     ForcePae = "ath12k*";
  #   };
  # };
  # environment.systemPackages = [ pkgs.iw ];
}
