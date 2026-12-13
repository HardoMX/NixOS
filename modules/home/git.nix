{ ... }:

{
    programs.git = {
        enable = true;
        settings = {
            init.defaultBranch = "main";
            user = {
                name = "HardoMX";
                email = "andreas@andreashard.tech";
            };
        };
    };
    programs.gh = {
        enable = true;
        gitCredentialHelper.enable = true;
    };
    xdg.configFile."gh/config.yml".enable = false;
}
