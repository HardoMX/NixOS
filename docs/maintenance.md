# Maintenance
## Updating a system
Run all commands from the repository root.

Update the flake inputs:
```bash
nix flake update
```
You can also update individual flake inputs by adding their names after `update`, for example:
```bash
nix flake update nixpkgs home-manager
```
This would update Nixpkgs and Home Manager, but no other flake inputs.

Build and inspect an update
```bash
nixos-rebuild build --flake .
nix store diff-closures /run/current-system ./result
```
To then switch to the update, either run `sudo nixos-rebuild switch --flake .` to update in-place, or `sudo nixos-rebuild boot --flake .` to update on next reboot. Updating on next reboot also loads an updated kernel, if updated.

Commit `flake.lock` after a successful update to save the state for all systems.

## Configuration validation
To evaluate a host configuration without building it, run:
```bash
nix eval --raw .#nixosConfigurations.<host>.config.system.build.toplevel.drvPath
```

To build without activating the new generation and compare it with the running one, run:
```bash
nixos-rebuild build --flake .
nix store diff-closures /run/current-system ./result
```

## Automatic maintenance
- System generations older than 30 days are pruned every week.
- The bootloader retains the 10 latest generations.
- Nix store optimisation runs weekly.

### Manual maintenance
```bash
sudo systemctl start nix-gc.service
sudo systemctl start nix-optimise.service
```
