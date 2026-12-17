# Tower — hardware and system only.
{ lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./storage.nix
    ./ugreen-wifi.nix
  ];

  networking.hostName = "cleboost-brain";

  # Intel I211 — primary Ethernet when cable is plugged in
  networking.firewall.trustedInterfaces = [ "enp5s0" ];

  # Titan X Pascal → legacy 580 branch (6xx driver rejects the card)

  boot.kernelParams = [
    "pcie_aspm.policy=performance"
  ];

  boot.kernelModules = lib.mkAfter [ "kvm-amd" ];

  my = {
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
      vesktop.enable = true;
      zapfast.enable = true;
    };
    gaming = {
      mangohud.enable = true;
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
        godot.enable = true;
        idea.enable = true;
        kicad.enable = true;
        termius.enable = true;
        webstorm.enable = true;
        zed.enable = true;
      };
    };
    desktop = {
      hyprland.enable = true;
      keyring.enable = true;
      luciole.enable = true;
      noctalia = {
        enable = true;
        profile = "tour";
      };
      noctalia-greeter.enable = true;
      session.enable = true;
      theme.enable = true;
      wireplumber.enable = true;
    };
    hardware = {
      cpu-amd.enable = true;
      keychron.enable = true;
      nvidia-desktop.enable = true;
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
