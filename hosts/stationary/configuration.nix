{ ... }:

{
    imports = [
        ../../modules/nixos/common.nix
        ../../modules/nixos/ssh-access.nix
        ../../modules/nixos/maintenance.nix
        ../../modules/nixos/desktop.nix
        ../../modules/nixos/plasma.nix
        ../../modules/nixos/gaming.nix
        ../../modules/nixos/jovian.nix
        ../../modules/nixos/ai.nix
    ];

    nixpkgs.hostPlatform = "x86_64-linux";

    networking.hostName = "andreas-stationar";

    services.xserver.xkb = {
        layout = "se";
        variant = "";
    };

    console.keyMap = "sv-latin1";

    users.users.hardo = {
        isNormalUser = true;
        description = "Andreas Hård";
        extraGroups = [
            "networkmanager"
            "wheel"
        ];
        openssh.authorizedKeys.keyFiles = [
            ../../keys/ssh/andreas-laptop.pub
        ];
    };

    programs.firefox.enable = true;

    nixpkgs.config.allowUnfree = true;

    hardware.amdgpu.initrd.enable = true;

    system.stateVersion = "26.11";
}
