# Networking
## SSH
The laptop is the primary administration machine and does not run an SSH server.

Incoming SSH is configured in `modules/nixos/ssh-access.nix`. It limits authentication to:
- Public key authentication only.
- Password authentication disabled.
- Keyboard-interactive authentication disabled.
- Root login disabled.

### Adding SSH access
Add the public key to the target host:
```nix
openssh.authorizedKeys.keyFiles = [
    ../../keys/ssh/<public-key>
];
```
The path may need to be adjusted to the relative path to the configuration file.

### Connecting
```bash
ssh <hostname>
```
Since the same username is used on all devices, no `<user>@` is necessary. And instead of using aliases in SSH, the hostname can be used for simple connecting. 

## VPN
There is remote access capabilities to the apartment LAN using WireGuard. The Wire>Guard profile is stored in `hosts/laptop/apartment-wg.enc.json`, which is decrypted to `/run/secrets/apartment.conf`.

The profile is added to Network Manager using a custom systemd service `apartment-vpn-profile.service`. This is defined in `hosts/laptop/apartment-vpn.nix`, and the connection added to Network Manager is called `apartment`.

## Network administration
There are two modules available for network troubleshooting:
- `modules/nixos/network-tools.nix`
- `moduels/nixos/network-troubleshooting.nix`
`modules/nixos/network-tools.nix` contains tools for troubleshooting other hosts, networks, and systems, while `modules/nixos/network-troubleshooting.nix` contains tools for troubleshooting the local host. THe latter should only be added to hosts when necessary, and the former should only be installed on administrative machines.
