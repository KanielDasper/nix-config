# This is your system's configuration file.
# Use this to configure your system environment (it replaces /etc/nixos/configuration.nix)
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  # You can import other NixOS modules here
  imports = [
    # Import your generated (nixos-generate-config) hardware configuration
    ./hardware-configuration.nix
  ];

  nixpkgs = {
    overlays = [ ];
    config = {
      allowUnfree = true;
    };
  };
  boot = {
    loader.grub = {
      enable = true;
      device = "/dev/nvme0n1";
      useOSProber = true;
    };
    kernel.sysctl = {
      "vm.max_map_count" = 2147483642;
    };
  };

  nix = {
    settings = {
      # Enable flakes and new 'nix' command
      experimental-features = [ "nix-command flakes" ];
      # Opinionated: disable global registry
      flake-registry = "";
    };
    channel.enable = false;
  };

  # FIXME: Add the rest of your current configuration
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

  hardware = {
    bluetooth.enable = true;
    graphics.enable = true;
    graphics.enable32Bit = true;
    nvidia = {
      modesetting.enable = true;
      powerManagement.enable = true;
      nvidiaSettings = true;
      open = true; # Listed here https://github.com/NVIDIA/open-gpu-kernel-modules
    };
  };

  programs = {
    firefox.enable = true;
    nix-ld.enable = true;
    gamemode.enable = true;
    steam = {
      enable = true;
      gamescopeSession.enable = true;
    };
    zsh = {
      enable = true;
      syntaxHighlighting.enable = true;
    };
  };

  services = {
    xserver.videoDrivers = [ "nvidia" ];
    keyd = {
      enable = true;
      keyboards = {
        default = {
          ids = [ "*" ];
          settings = {
            main = {
              capslock = "layer(control)";
              "`" = "macro(G-4)";
            };
          };
        };
      };
    };
    hardware.openrgb.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    desktopManager.plasma6.enable = true;
    displayManager.sddm = {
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
  };

  fonts.packages = with pkgs; [
    nerd-fonts.iosevka
  ];
  environment = {
    etc."libinput/local-overrides.quirks".text = ''
      [Serial Keyboards]
      MatchUdevType=keyboard
      MatchName=keyd virtual keyboard
      AttrKeyboardIntegration=internal
    '';
    localBinInPath = true;
    plasma6.excludePackages = with pkgs.kdePackages; [
      ark
      kate
      kmail
      konsole
      kontact
      elisa
      merkuro
      kwallet
      kwalletmanager
      okular
      qrca
    ];
    systemPackages = with pkgs; [
      uv
      git
      nixd
      nixfmt
      wget
      neovim
      discord
      ghostty
      protonup-qt
      thunderbird
      zathura
      ripgrep
      tmux
      openrgb
      keyd
    ];
  };
  # FIXME: Finished adding rest of the current configuration

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
  };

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
