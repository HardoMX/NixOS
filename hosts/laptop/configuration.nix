{ pkgs, ... }:

{
    imports = [
        ./hardware-configuration.nix
        ../../modules/nixos/common.nix
        # ../../modules/nixos/ssh-access.nix INFO: This is commented out to disable remote access TO the laptop. It keeps the laptop able to connect to other hosts.
        ./apartment-vpn.nix
        ../../modules/nixos/desktop.nix
        # ../../modules/nixos/plasma.nix
        ../../modules/nixos/cosmic.nix
        ../../modules/nixos/docker.nix
        ../../modules/nixos/network-tools.nix
        # ../../modules/nixos/network-troubleshooting.nix
        ../../modules/nixos/maintenance.nix
    ];

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.loader.systemd-boot.configurationLimit = 10;

    networking.hostName = "andreas-laptop"; # Define your hostname.

    services.fprintd.enable = true;
    services.fprintd.tod.enable = true;
    services.fprintd.tod.driver = pkgs.libfprint-2-tod1-goodix;

    services.xserver.xkb = {
        layout = "se";
        variant = "";
    };

    sops = {
        age.keyFile = "/var/lib/sops-nix/key.txt";
        secrets."laptop-ssh-key" = {
            sopsFile = ./ssh-key.enc.json;
            format = "binary";
            owner = "hardo";
            mode = "0400";
        };
    };

    console.keyMap = "sv-latin1";

    services.printing.enable = true;

    users.users.hardo = {
        isNormalUser = true;
        description = "Andreas Hård";
        extraGroups = [
            "networkmanager"
            "wheel"
            "docker"
        ];
        # openssh.authorizedKeys.keyFiles = [ INFO: This is also removed to disable remote access TO the laptop.
        #     ../../keys/ssh/andreas-laptop.pub
        # ];
    };

    nixpkgs.config.allowUnfree = true;

    # Initial NixOS installation version.
    system.stateVersion = "25.11";

}
