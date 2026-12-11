{ config, pkgs, ... }:

{
imports =
    [
        ../../modules/home/shell.nix
        ../../modules/home/git.nix
        ../../modules/home/desktop-apps.nix
	../../modules/home/neovim.nix
	../../modules/home/languages/python.nix
	../../modules/home/languages/lua.nix
	../../modules/home/languages/nix.nix
    ];

    home.username = "hardo";
    home.homeDirectory = "/home/hardo";

    home.sessionVariables = {
        # EDITOR = "nvim";
    };

    # Don't change unless you know why!
    home.stateVersion = "25.11";
}
