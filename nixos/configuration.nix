{ pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../modules/kde.nix
    ../modules/keyd.nix
    ../modules/zsh.nix
  ];
  nix.settings.experimental-features = [ "nix-command flakes" ];
  nix.channel.enable = false;

  nixpkgs.config.allowUnfree = true;

  boot.loader.grub = {
    enable = true;
    device = "/dev/nvme0n1";
    useOSProber = true;
  };
  boot.kernel.sysctl = {
    "vm.max_map_count" = 2147483642;
  };

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
  };

  hardware.bluetooth.enable = true;
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    nvidiaSettings = true;
    open = true; # Listed here https://github.com/NVIDIA/open-gpu-kernel-modules
  };

  time.timeZone = "Europe/Copenhagen";
  i18n.defaultLocale = "en_DK.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "da_DK.UTF-8";
    LC_IDENTIFICATION = "da_DK.UTF-8";
    LC_MEASUREMENT = "da_DK.UTF-8";
    LC_MONETARY = "da_DK.UTF-8";
    LC_NAME = "da_DK.UTF-8";
    LC_NUMERIC = "da_DK.UTF-8";
    LC_PAPER = "da_DK.UTF-8";
    LC_TELEPHONE = "da_DK.UTF-8";
    LC_TIME = "da_DK.UTF-8";
  };
  console.keyMap = "dk-latin1";


  programs = {
    firefox.enable = true;
    nix-ld.enable = true;
    gamemode.enable = true;
    steam = {
      enable = true;
      gamescopeSession.enable = true;
    };
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  environment.localBinInPath = true;
  environment.systemPackages = with pkgs; [
    uv
    vim
    wget
    curl
    discord
    ghostty
    protonup-qt
    thunderbird
    zathura
  ];
  fonts.packages = with pkgs.nerd-fonts; [
    iosevka
    jetbrains-mono
  ];

  users.users = {
    dan-nix = {
      isNormalUser = true;
      openssh.authorizedKeys.keys = [ ];
      description = "Nix Machine";
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
      shell = pkgs.zsh;
    };
  };
  system.stateVersion = "26.11";
}
