{ pkgs, ... }: {
  imports = [
    ./millennium.nix
  ];

  environment.systemPackages = with pkgs; [
    mangohud
  ];

  programs.steam = {
    enable = true;
    extest.enable = true;
    extraPackages = with pkgs; [
      # Needed to update the steam controller's firmware
      hidapi
    ];
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];

    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = false;
    localNetworkGameTransfers.openFirewall = true;
  };
}
