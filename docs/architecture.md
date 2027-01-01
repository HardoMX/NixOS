# Architecture
## Repository layout
- `flake.nix` defines the machines and their inputs.
- `hosts/` contains host-specific configurations that import modules to set up pre-defined settings.
- `modules/nixos/` contains system settings and services.
- `modules/home/` contains user-specific settings and services, like git and NeoVim.
- `modules/home/languages/` contains settings for each language, including the languages themselves and their development tools.
- `keys/ssh/` contains public keys for SSH access between hosts.

## Hosts
| Host | Architecture | Package set | System state | Primary use |
| ---- | ------------ | ----------- | ------------ | ----------- |
| `andreas-laptop` | x86_64-linux | Stable 26.11 | 25.11 | Primary development and administration. |
| `andreas-stationar` | x86_64-linux | Unstable 26.11 | 26.11 | Gaming, entertainment, and AI inference. |

## Flake inputs
| Input | Branch | Use |
| ----- | ------ | --- |
| `nixpkgs` | nixos-26.11 | Main package repo |
| `home-manager` | release-26.11 | User-specific packages |
| `nixpkgs-unstable` | nixos-unstable | Bleeding-edge package repo |
| `home-manager-unstable` | Default branch | Bleeding-edge user-specific packages |
| `jovian` | Default branch | Gaming-specific configurations |
| `sops-nix` | Default branch | Encryption and secrets management |
| `nvim-config` | 1.12 | NeoVim configuration |
| `shell-config` | main | Bash and OMP configuration |

### Input relationships
```text
nixpkgs
    home-manager
    sops-nix

nixpkgs-unstable
    home-manager-unstable
    jovian
```

## Modules
Modules are reusable between hosts and contain general configurations for programs, settings, and functionality. Each host imports the modules they need.

There are NixOS modules and Home-Manager modules. The difference is if a module is user-specific (Home-Manager) or system-wide (NixOS)

## External configuration repos
- [NeoVim](https://github.com/HardoMX/nvim)
- [Shells](https://github.com/HardoMX/Shells)
These repos are used to centralise larger configurations for distro-agnostic programs t allow cross-distro use.

## Special decisions
- Stability is prioritised whenever possible.
- Unstable channels are used for the gaming PC to support Jovian.
- Vim is a global default editor, and hosts has system-specific overrides with NeoVim.
