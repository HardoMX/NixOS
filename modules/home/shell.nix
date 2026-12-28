{ pkgs, shell-config, ... }:

{
    home.packages = with pkgs; [
        fastfetch
    ];

    programs.oh-my-posh = {
        enable = true;
        enableBashIntegration = false;
    };

    programs.bash = {
        enable = true;
        enableCompletion = true;

        initExtra = ''
            source "${shell-config}/bash/bash.sh"
        '';

        shellAliases = {
            grep = "grep --color=auto";
        };
    };

    programs.lsd = {
        enable = true;
        enableBashIntegration = true;
    };
}
