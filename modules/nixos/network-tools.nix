{ pkgs, ... }:

{
    environment.systemPackages = with pkgs; [
        nmap
        arp-scan
        bind
        whois
        netcat-openbsd
        wakeonlan
    ];
}
