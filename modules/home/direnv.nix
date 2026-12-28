{ ... }:

{
    programs.direnv = {
        enable = true;
        enableBashIntegration = false;
        nix-direnv.enable = false;
    };
}
