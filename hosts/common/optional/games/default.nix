{ pkgs, ... }:
{
  imports = [
    ./gamemode.nix
    ./steam.nix
  ];

  environment.systemPackages = with pkgs; [
    lumafly
    lutris
    osu-lazer-bin
    prismlauncher
    r2modman
    shadps4
    shadps4-qtlauncher
    winetricks
  ];
}
