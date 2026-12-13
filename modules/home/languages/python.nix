{ pkgs, ... }:

{
    home.packages = with pkgs; [
        python3
        uv
        python3Packages.python-lsp-server
    ];
}
