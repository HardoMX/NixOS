{ pkgs, ... }:

{
    home.packages = with pkgs; [
        python3
        uv
        (python3Packages.python-lsp-server.overridePythonAttrs (old: {
            dependencies =
                old.dependencies
                ++ (with old.optional-dependencies; autopep8 ++ pycodestyle ++ pyflakes ++ pydocstyle ++ mccabe);
        }))
    ];
}
