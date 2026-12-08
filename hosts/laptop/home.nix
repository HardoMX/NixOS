{ config, pkgs, ... }:

{
imports =
    [
        ../../modules/home/shell.nix
        ../../modules/home/git.nix
        ../../modules/home/desktop-apps.nix
    ];

    home.username = "hardo";
    home.homeDirectory = "/home/hardo";

    home.sessionVariables = {
        # EDITOR = "nvim";
    };


    programs.neovim = {
        enable = true;

        viAlias = true;
        vimAlias = true;
        vimdiffAlias = true;

	defaultEditor = true;

        # extraConfig = lib.fileContents 
    };

    # Don't change unless you know why!
    home.stateVersion = "25.11";
}
