# Laptop — hardware and system only.
{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  networking.hostName = "cleboost-sage";
  networking.firewall.trustedInterfaces = [ "wlp3s0" ];
  systemd.services.NetworkManager-wait-online.enable = false;

  documentation = {
    nixos.enable = false;
    man.cache.enable = false;
  };

  boot = {
    # Load amdgpu early so Plymouth renders immediately in initrd
    initrd.kernelModules = [ "amdgpu" ];
    loader = {
      timeout = 1;
      systemd-boot.editor = false;
    };
    consoleLogLevel = 0;

    # ASUS EC fan control (Noctalia plugin)
    kernelModules = [ "ec_sys" ];
    extraModprobeConfig = "options ec_sys write_support=1";
  };
  environment.systemPackages = [
    (pkgs.callPackage ../../pkgs/asus-fan-control-ec.nix { })
  ];
  security.sudo.extraRules = [
    {
      users = [ "cleboost" ];
      commands = [
        {
          command = "/run/current-system/sw/bin/asus-fan-control-ec";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

  # Aquamarine splits AQ_DRM_DEVICES on ':'. The by-path node contains colons,
  # so Hyprland gets a colon-free symlink to the AMD iGPU only.
  systemd.tmpfiles.rules = [
    "L+ /run/dri/amd-card - - - - /dev/dri/by-path/pci-0000:06:00.0-card"
  ];

  hardware.flipperzero.enable = true;

  my = {
    core.plymouth.enable = true;
    apps = {
      bitwarden.enable = true;
      blender.enable = true;
      blockbench.enable = true;
      chrome.enable = true;
      deckcraft.enable = true;
      discord.enable = true;
      media.enable = true;
      openscad.enable = true;
      qbittorrent.enable = true;
      rquickshare.enable = true;
      rustmius.enable = true;
      spotify.enable = false;
      spotifast.enable = true;
      termius.enable = true;
      zapfast.enable = true;
    };
    gaming = {
      beamngCheatMenu = {
        enable = true;
        installPaths = [
          "/mnt/games/SteamLibrary/steamapps/common/BeamNG.drive"
        ];
      };
      cordial.enable = true;
      mangohud.enable = true;
      sober.enable = true;
      steam.enable = true;
      tools.enable = true;
    };
    dev = {
      ia.enable = true;
      js.enable = true;
      platformio.enable = true;
      rust.enable = true;
      t3code.enable = true;
      tools.enable = true;
      ide = {
        idea.enable = true;
        zed.enable = true;
      };
    };
    desktop = {
      hyprland.enable = true;
      umbriel.enable = true;
      keyring.enable = true;
      luciole.enable = true;
      noctalia = {
        enable = true;
        profile = "laptop";
      };
      noctalia-greeter.enable = true;
      session.enable = true;
      theme.enable = true;
      wireplumber.enable = true;
    };
    hardware = {
      cpu-amd.enable = true;
      nvidia-hybrid.enable = true;
    };
    services = {
      docker.enable = true;
      ssh.enable = true;
    };
    terminal = {
      kitty.enable = true;
      shell.enable = true;
      starship.enable = true;
    };
  };
}
