# Development
## Environment
The development environment is managed with Home-Manager and home modules.

General development tools are configured as normal `modules/home/` modules. Language-specific tooling is set up in language-specific files in `modules/home/languages/`. Every one of these modules needs to be imported individually.

## NeoVim
NeoVim is the primary code editor. Its configuration lives at https://github.com/HardoMX/nvim and is managed as nvim-config.

To edit the configuration on NixOS, clone the repo as a normal repo (not in .config). After making any changes, push them and then update the nvim flake.

### Testing local NeoVim changes
To test a change without pushing the change to GitHub and updating the flake, run:
```bash
sudo nixos-rebuild test --flake .#<host> --override-input nvim-config path:<path to nvim repo> --no-write-lock-file
```

### Language servers
Tools that need installation are managed in the language-specific Home Manage modules, not using Mason in NeoVim.

Configuration of tools is managed by NeoVim.

## Shell
Bash is the primary shell. Its configuration lives at https://github.com/HardoMX/Shells and is managed as shell-config. Oh-My-Posh is used to set the prompt to show more information.

Changes to the configuration is done the same as NeoVim. 

### Direnv
Direnv is used to automatically enter virtual environments and set up project-specific shell settings and variables. Because bash is managed through an external repo, bash integration has been turned off in the direnv configuration, instead setting it up in the bashrc, and initialising it **after** Oh-My-Posh.

## Language tooling
Language-specific packages are defined in `modules/home/languages/`.

| Language | Packages |
| -------- | ----- |
| Bash | bash-language-server, shellcheck, shfmt |
| Go | go, gopls |
| Lua | lua, lua-language-server |
| Nix | nixd, nixfmt |
| Python | python3, uv, python-lsp-server |
| HTML | vscode-langservers-extracted |
| CSS | css-variables-language-server |
| YAML | yaml-language-server |
| Markdown | marksman |
| Dockerfile | dockerfile-language-server |

## Project environments
Use project-native dependency management (like pip, npm) rather than Nix development shells.

### Python
Use uv for project creation, dependency management, and virtual environments.

python-lsp-server has some overrides set in `modules/home/languages/python.nix` to include:
- autopep8
- pycodestyle
- pyflakes
- pydocstyle
- mccabe

Without these, formatting and linting may not work. 
