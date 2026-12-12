{ config, pkgs, ... }:

{
    sops.secrets."apartment.conf" = {
        sopsFile = ./apartment-wg.enc.json;
        format = "binary";
        owner = "root";
        mode = "0400";
    };

    systemd.services.apartment-vpn-profile = {
        description = "Load the apartment WireGuard profile into NetworkManager";
        wantedBy = [ "NetworkManager.service" ];
        partOf = [ "NetworkManager.service" ];
        after = [
            "NetworkManager.service"
            "sops-install-secrets.service"
        ];

        path = [ pkgs.networkmanager ];
        restartTriggers = [ ./apartment-wg.enc.json ];

        serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
        };

        script = ''
            nmcli connection import --temporary type wireguard \
                file ${config.sops.secrets."apartment.conf".path}
            nmcli connection modify --temporary id apartment connection.autoconnect no
        '';

        preStop = ''
            nmcli connection delete id apartment
        '';
    };
}
