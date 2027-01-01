# Recovery
## System rollback
Roll back to previous system generation:
```bash
sudo nixos-rebuild switch --rollback
```
Or rollback using the list of generations in the bootloader menu.

Rolling back a generation does not revert changes to the repo configuration, user files, or application data.

## Backups
Dedicated backup infrastructure does not yet exist.

Encrypted secrets are stored in git using encryption with SOPS. Secrets are also backed up in a password manager. 
