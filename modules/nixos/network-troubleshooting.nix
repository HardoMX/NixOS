{ pkgs, ... }:

{
    environment.systemPackages = with pkgs; [
        traceroute
        mtr
        tcpdump
        iperf3
        ethtool
        iw
        wireguard-tools
    ];
}
