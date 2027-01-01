# Recovery
## System rollback
Role back to previous system generation:
```bash
sudo nixos-rebuild switch --rollback
```
Or rollback usign the list of generations in the bootloader menu.

## Booting a specific generation
Listavailable generations:
```bash
sudo nix-env --list-generations --profile /nix/var/nix/profiles/system
```

Activate specific generation:
```bash
sudo /nix/var/nix/profiles/system-<generation>-link/bin/switch-to-configuration switch
```

Rolling back a generation does not revert changes to the repo configuration, user files, or application data.

## Backups
Dedicated backup infrastructure does not yet exist. Once it does, entire disks will be able to be backed up and restored.

Encrypted secrets are stored in git using encryption with SOPS. Secrets are also backed up in a password manager. 
