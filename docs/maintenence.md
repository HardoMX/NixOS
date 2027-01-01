# Maintenance
## Updating a system
Run all commands from the repository root.

Update the flakes:
```bash
nix flake update
```
You can also update individual flakes by adding their names after `update`, for example:
```bash
nix flake update nixpkgs home-manager
```
This would update Nix and Home Manager, but no other flakes.

Build and inspect an update
```bash
nixos-rebuild build -flake .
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

## Building configuration for a new system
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

### Setting up SSH
To autorize a new client, commit its `.pub` file under `keys/ssh`. Add its path to `users.users.hardo.openssh.authorizedKeys.keyFiles` on the destination host, and rebuild that host. To revoke access, remove that path and rebuild every host that trusts it.

## Recovering the laptop SSH Key
Restore the laptop's age identity from password manager to `/var/lib/sops-nix/key.txt`, owned by root with mode `0600`.

Rebuild NixOS. SOPS decrypts the SSH private key to `/run/secrets/laptop-ssh-key`.


### Adding a new SOPS secret
Keep the original unencrypted file outside of the repo. Run all commands from the repo root.

1. Encrypt the file
```bash
nix-shell -p age sops
recipient=$(sudo "$(command -v age-keygen)" -y /var/lib/sops-nix/key.txt)
sops encrypt --age "$recipient" --input-type binary --output-type json "<path to original file>" > hosts/<host>/<filename>.enc.json
```
`recipient` is the public age key. Binary input preserves the entire file, including line breaks. The `.enc.json` file is the encrypted copy that goes into git.

2. Declare the secret
In `hos6s/<host>/configuration.nix`, or in a module imported by that host:
```nix
sops.secrets."<filename>" = {
    sopsFile = "./<filename>.enc.json";
    format = "binary";
    mode = 0400;
};
```
the `sopsFile` path is relative to the module containing the declaration. By default, root owns the decrypted file. `owner = "<user>";` if the user needs to read it, as with the SSH key.

When a service needs the filename, use `config.sops.secrets."<filename>.oath`. This should resolve to `/run/secrets/<filename>`

3. Activate and rebuild
```bash
git add <files you've changed, including the path to the encrypted file>
sudo nixosrebuild switch --flake .
sudo cmp <path to original file> /run/secrets/<filename>
```
`cmp` is successful if it prints nothing, which confirms that the deployed file matches the original byte for byte.

The encrypted file is now safe to commit to git.

## VPN
The laptop's VPN is configured in `hosts/laptop/apartment-vpn.nix`. SOPS decrypts `apartment-wg.enc.json`, and NetworkManager makes the profile available on demand. 
