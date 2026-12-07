{ config, pkgs, ... }:

{
    home.username = "hardo";
    home.homeDirectory = "/home/hardo";
    fonts.fontconfig.enable = true;

    home.sessionVariables = {
        # EDITOR = "nvim";
    };

    home.packages = with pkgs; [
        fastfetch
	firefox-devedition
	nerd-fonts.jetbrains-mono
	obsidian
	gimp
	gimpPlugins.gmic
	discord
	darktable
	libreoffice-qt-fresh
	hunspell
	hunspellDicts.sv_SE
    ];

    programs.oh-my-posh = {
        enable = true;
	enableBashIntegration = true;
	configFile = "https://raw.githubusercontent.com/HardoMX/Shells/refs/heads/main/oh-my-posh/theme.omp.json";
    };

    programs.git = {
        enable = true;
	settings = {
	    init.defaultBranch = "main";
	    user = {
	        name = "HardoMX";
		email = "andreas@andreashard.tech";
	    };
        };
    };
    programs.gh = {
    	enable = true;
	gitCredentialHelper.enable = true;
    };
    xdg.configFile."gh/config.yml".enable = false;

    programs.bash = {
        enable = true;
        enableCompletion = true;
        bashrcExtra = ''
            stty -ixon
            HISTSIZE= HISTFILESIZE=
        '';

        shellAliases = {
            grep = "grep --color=auto";
        };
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
