{ pkgs, ... }:

{
    environment.systemPackages = with pkgs; [
        rocmPackages.rocminfo
        rocmPackages.rocm-smi
    ];
}
