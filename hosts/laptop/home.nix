{ config, pkgs, ... }:

{
imports =
    [
        ../../modules/home/shell.nix
        ../../modules/home/git.nix
        ../../modules/home/desktop-apps.nix
	../../modules/home/neovim.nix
    ];

    home.username = "hardo";
    home.homeDirectory = "/home/hardo";

    home.sessionVariables = {
        # EDITOR = "nvim";
    };

    # Don't change unless you know why!
    home.stateVersion = "25.11";
}
