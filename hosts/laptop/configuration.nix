# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
    imports = [
        # Include the results of the hardware scan.
        ./hardware-configuration.nix
        ../../modules/nixos/common.nix
        ../../modules/nixos/ssh-access.nix
        ./apartment-vpn.nix
        ../../modules/nixos/desktop.nix
        # ../../modules/nixos/plasma.nix
        ../../modules/nixos/cosmic.nix
        ../../modules/nixos/docker.nix
        ../../modules/nixos/network-tools.nix
        # ../../modules/nixos/network-troubleshooting.nix
    ];

    # Bootloader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    networking.hostName = "andreas-laptop"; # Define your hostname.
    # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

    services.fprintd.enable = true;
    services.fprintd.tod.enable = true;
    services.fprintd.tod.driver = pkgs.libfprint-2-tod1-goodix;

    # Configure keymap in X11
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

    # Configure console keymap
    console.keyMap = "sv-latin1";

    # Enable CUPS to print documents.
    services.printing.enable = true;

    # Enable touchpad support (enabled default in most desktopManager).
    # services.xserver.libinput.enable = true;

    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.hardo = {
        isNormalUser = true;
        description = "Andreas Hård";
        extraGroups = [
            "networkmanager"
            "wheel"
            "docker"
        ];
        openssh.authorizedKeys.keyFiles = [
            ../../keys/ssh/andreas-laptop.pub
        ];
    };

    # Install firefox.
    programs.firefox.enable = true;

    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;

    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # programs.mtr.enable = true;
    # programs.gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };

    # List services that you want to enable:

    # Enable the OpenSSH daemon.
    # services.openssh.enable = true;

    # Open ports in the firewall.
    # networking.firewall.allowedTCPPorts = [ ... ];
    # networking.firewall.allowedUDPPorts = [ ... ];
    # Or disable the firewall altogether.
    # networking.firewall.enable = false;

    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing this value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    system.stateVersion = "25.11"; # Did you read the comment?

}
