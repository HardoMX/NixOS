{ pkgs, nvim-config, ... }:

{
    programs.neovim = {
        enable = true;
        defaultEditor = true;

        sideloadInitLua = true;

        viAlias = true;
        vimAlias = true;
        vimdiffAlias = true;
    };

    xdg.configFile."nvim" = {
        source = nvim-config;
        recursive = true;
    };

    programs.neovim.extraPackages = with pkgs; [
        git
        gcc
        gnumake
        tree-sitter
        curl
        gnutar
        gzip
        unzip
        ripgrep
        fd
    ];
}
