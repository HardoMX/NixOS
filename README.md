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
