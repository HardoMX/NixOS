# Installation
## Initial installation
Boot into the NixOS installation media and partition disks.

Then generate the initial hardware configuration with:
```bash
sudo nixos-generate-config --root /mnt
```
Continue installing the system using the generated config.

## Existing host
Clone and enter the repo:
```bash
git clone https://github.com/HardoMX/NixOS
cd NixOS
```
If the hardware configuration has changed, regenerate it and place it in the correct host's directory:
```bash
sudo nixos-generate-config --show-hardware-config
```

Make sure to restore the host's age identity (encryption private key) before trying to get SOPS to work. See [Secrets.md](/docs/secrets.md)

Apply host configuration:
```bash
sudo nixos-rebuild boot --flake .#<host>
reboot
```

## New host
### Configuration
1. Create a directory under `hosts/`
2. Create `configuration.nix` and, if needed, `home.nix`
3. Add the generated `hardware-generation.nix`
4. Add required modules to `configuration.nix` and `home.nix`
5. Configure hostname, users, storage, and bootloader
6. Set the state versions for NixOS and Home-Manager
7. Add the host to `flake.nix`
8. If SOPS is required, provision a new age identity for the host
9. Configure SSH
10. Stage the new configuration files in git

Before switching to the config, evaluate it for errors using:
```bash
nix eval --raw .#nixosConfigurations.<hostname>.config.system.build.toplevel.drvPath
```

Then apply the config with a clean reboot:
```bash
sudo nixos-rebuild boot --flake .#<hostname>
reboot
```
