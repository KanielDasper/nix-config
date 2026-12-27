{ config, pkgs, ... }:

{
  services.xserver.enable = true;
  services.desktopManager.plasma6.enable = true;
  services.displayManager.sddm = {
    enable = true;
    theme = "breeze";
    wayland.enable = true;
    enableHidpi = true;
    settings = {
      Autologin = {
        Session = "plasma.desktop";
        User = "dan-nix";
      };
    };
  };
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    akonadi
    elisa
    kate
    kmail
    konsole
    ktnef
    merkuro
    okular
    qrca
  ];
}
