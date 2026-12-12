# Building configuration for system
On a new system, after having added it to the flake, run:
```bash
sudo nixos-rebuild boot --flake .#<flake name>
reboot
```

After this, you should be able to just run:
```bash
sudo nixos-rebuild switch --flake .
```
from the project root. This is because NixOS matches the flake to the current hostname. For this to work, your flake name and hostname must match.

If you change the flake or hostname, you must run the full command once to update, then you can go back to running the short version.


# Setting up SSH
To autorize a new client, commit its `.pub` file under `keys/ssh`. Add its path to `users.users.hardo.openssh.authorizedKeys.keyFiles` on the destination host, and rebuild that host. To revoke access, remove that path and rebuild every host that trusts it.

## Recovering the laptop SSH Key
Restore the laptop's age identity from password manager to `/var/lib/sops-nix/key.txt`, owned by root with mode `0600`.

Rebuild NixOS. SOPS decrypts the SSH private key to `/run/secrets/laptop-ssh-key`.
