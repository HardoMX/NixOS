{ pkgs, ... }:

{
    home.packages = with pkgs; [
        fastfetch
    ];

    programs.oh-my-posh = {
        enable = true;
        enableBashIntegration = true;
        configFile = "https://raw.githubusercontent.com/HardoMX/Shells/refs/heads/main/oh-my-posh/theme.omp.json";
    };

    programs.bash = {
        enable = true;
        enableCompletion = true;

        bashrcExtra = ''
                    if [[ -t 0 ]]; then
            	        stty -ixon
                    fi
            	    HISTSIZE= HISTFILESIZE=
            	'';

        shellAliases = {
            grep = "grep --color=auto";
        };
    };
}
