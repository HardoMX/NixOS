{ pkgs, ... }:

{
    home.packages = with pkgs; [
        vscode-langservers-extracted
        css-variables-language-server
    ];
}
