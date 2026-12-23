{ pkgs, ... }:

{
    hardware.graphics = {
        enable = true;
        enable32Bit = true;
    };

    hardware.xone.enable = true;

    programs.gamemode.enable = true;

    programs.nix-ld.enable = true;

    environment.systemPackages = with pkgs; [
        itch
        mangohud
        wineWow64Packages.staging
        winetricks
    ];
}
