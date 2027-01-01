# Secrets
Secrets are managed using SOPS with age encryption. This allows safe storing of SSH keys and other secrets inside the public git repo.

- Age identity: The private key used for decryption.
- Age recipient: The public key used for encryption

## Age identity
The age identity must be stored in `/var/lib/sops-nix/key.txt`. It must be owned by root with permissions `0600`.

This file should be backed up to a password manager, and must never be commited to git. 

### Creating a new identity
```bash
nix-shell -p age sops
sudo install -d -m 0700 /var/lib/sops-nix
sudo "$(command -v age-keygen)" -o /var/lib/sops-nix/key.txt
sudo chmod 0600 /var/lib/sops-nix/key.txt
```

Only generate a new key when provisioning a new host or intentionally replacing an existing identity.

### Retrieve the recipient
```bash
sudo "$(command -v age-keygen)" -y /var/lib/sops-nix/key.txt
```


## Adding a secret using SOPS
### Encrypt the file
```bash
nix-shell -p age sops
recipient=$(sudo "$(command -v age-keygen)" -y /var/lib/sops-nix/key.txt)

sops encrypt --age "$recipient" --input-type binary --output-type json "<original file>" > hosts/<host>/<filename>.enc.json
```
Using binary input type preserves the full file byte for byte.

### Declare the secret
In the host configuration or an imported module:
```nix
sops.secrets."<secret-name>" = {
    sopsFile = ./<filename>.enc.json;
    format = "binary";
    mode = "0400";
};
```

`sopsFile` is relative to the file containing the declaration. 

If a secret needs to be accessed by a specific user and not just root:
```nix
owner = "<user>";
```

Reference the decrypted file from another NixOS config using:
```nix
config.sops.secrets."<secret-name>".path
```

### Deploy and verify
Stage the encrypted file and config files. Rebuild NixOS and then verify the decrypted file against the original:
```bash
sudo cmp "<original-file>" /run/secrets/<secret-name>
```
Exit status 0 confirms the files are the same.

## Recovery
Recover encrypted secrets by restoring the age identity from the password manager to: `/var/lib/sops-nix/key.txt`

Also ensure correct ownership and permissions:
```bash
sudo chown root:root /var/lib/sops-nix/key.txt
sudo chmod 0600 /var/lib/sops-nix/key.txt
```

Then rebuild NixOS.
