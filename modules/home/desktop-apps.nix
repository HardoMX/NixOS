{ pkgs, ... }:

{
    fonts.fontconfig.enable = true;

    home.packages = with pkgs; [
        fastfetch
	firefox-devedition
	nerd-fonts.jetbrains-mono
	obsidian
	gimp
	gimpPlugins.gmic
	discord
	darktable
	libreoffice-qt
	hunspell
	hunspellDicts.sv_SE
    ];
}
