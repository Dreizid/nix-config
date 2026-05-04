# NixOS Config.
---
NixOS configuration files. WIP.

This configuration was heavily inspired by:
- [nocoolnametom/nix-config](https://github.com/nocoolnametom/nix-config/tree/main)
- [sjcobb2022/nixos-config](https://github.com/sjcobb2022/nixos-config)

## Structure
---
This configuration will focus on splitting the OS (`hosts`) from the user's home (`home`), this is to ensure my setup can still be transfered to any machine that has a nix package manager.
- `flake.nix`: Main flake
- `hosts`
  - Individual Host configurations. Each host has a configuration file that is referenced in the flake.
  - Each device can import individual features
  - `babylon`: System configurations specific to NixOS-WSL.
  - `common`
    - `users`
      - `rei`
- `home`
  - home-manager specific configurations. Each folder inside this represents a user.
  - Each user can define a machine from `host`.
  - `rei`: Personal configruation of my development environment.
    - `babylon`: My personal configuration when on NixOS-WSL.
    - `common`
      - Features that all configuration can use.
      - `core`
      - `features`
