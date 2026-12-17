# cleboost's NixOS dotfiles

NixOS & Home Manager configuration built with **flake-parts** and **import-tree** on **nixos-unstable**.

| Host | Channel | Role |
| --- | --- | --- |
| **cleboost-sage** | unstable | Laptop (AMD + NVIDIA PRIME, ASUS EC fans, Flipper Zero, …) |
| **cleboost-brain** | unstable | Desktop (Ryzen 5950X, Titan X Pascal) |

## Layout

```
flake.nix                 # flake inputs, desktop hosts & package outputs
hosts/<hostname>/         # per-machine hardware, storage & my.* toggles
modules/                  # dendritic NixOS + Home Manager modules (auto-imported via import-tree)
pkgs/                     # custom packages & out-of-tree drivers (aic8800, rakazo, …)
assets/                   # wallpapers & scripts
```

### `hosts/` — hardware & machine toggles

Each machine enables features through `my.*` options in `hosts/<hostname>/default.nix`:

```
hosts/cleboost-brain/
  default.nix               # my.* toggles, firewall, hostname
  hardware-configuration.nix
  storage.nix               # extra drives (/mnt/games, /mnt/data)
  ugreen-wifi.nix           # UGREEN Wi-Fi dongle (aic8800)

hosts/cleboost-sage/
  default.nix               # my.* toggles, AMD/NVIDIA PRIME, ASUS EC fans, Flipper
  hardware-configuration.nix
```

### `modules/` — NixOS + Home Manager modules

| Directory | Namespace | Scope |
| --- | --- | --- |
| `modules/core/` | `my.core.*` | Nix settings, `nh`, base system, kernel, fonts, Plymouth |
| `modules/apps/` | `my.apps.*` | Chrome, Bitwarden, Discord/Vesktop, qBittorrent, ZapFast, Spotifast, media, 3D |
| `modules/desktop/` | `my.desktop.*` | Hyprland (Lua), Noctalia + greeter, Luciole, keyring, theme, WirePlumber, session |
| `modules/dev/` | `my.dev.*` | AI tools, IDEs (Zed, JetBrains, Godot, KiCad, Termius), Rust, JS, PlatformIO, T3 Code |
| `modules/gaming/` | `my.gaming.*` | Steam, Gamemode, Ananicy, MangoHud, gaming tools |
| `modules/hardware/` | `my.hardware.*` | AMD CPU, NVIDIA desktop/hybrid, Keychron |
| `modules/terminal/` | `my.terminal.*` | Kitty, Fish, Starship, Fastfetch, CLI tools |
| `modules/{docker,ssh}.nix` | `my.services.*` | Docker, OpenSSH |

New paths must be **git-tracked** before `nix build` / `nh os switch`.

## Commands

```bash
# Switch (from repo)
nh os switch

# Dry-run
nix build .#nixosConfigurations.cleboost-brain.config.system.build.toplevel --dry-run

# Lint & format checks (CI)
find . -name '*.nix' -not -name 'hardware-configuration.nix' -print0 | xargs -0 nix run .#formatter.x86_64-linux -- --check
nix shell nixpkgs#deadnix -c deadnix --fail --no-lambda-arg --no-lambda-pattern-names .
nix shell nixpkgs#statix -c statix check .
```
