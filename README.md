# pengvin-nix

NixOS packaging for [PengVIn](https://app.radicle.xyz/nodes/iris.radicle.network/rad:z2K8fticzSEZb5PF9YDFk2GHY3V3b),
which runs the Xbox Series version of the title natively on Linux over a patched RADV.

PengVIn is shared over Radicle. This flake fetches it through a seed node's
git-over-HTTPS endpoint, so building it needs no `rad` binary.

## Use

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    pengvin-nix = {
      url = "github:track-prepped-68-Corolla/pengvin-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
```

```nix
# a NixOS module
{ inputs, ... }:
{
  imports = [ inputs.pengvin-nix.nixosModules.default ];
  programs.pengvin.enable = true;
}
```

`programs.pengvin` installs:

- the `pengvin` package,
- menu entries and icons that call `pengvin` from PATH,
- upstream's DualSense and 8BitDo Ultimate 2 hidraw udev rules (`programs.pengvin.udevRules`, on by default).

## Outputs (x86_64-linux)

| Output | What it is |
|---|---|
| `packages.pengvin` (`default`) | Upstream's PengVIn package |
| `packages.pengvin-desktop` | Menu entries and icons |
| `packages.pengvin-udev-rules` | Controller udev rules |
| `nixosModules.default` | The `programs.pengvin` module |

## After installing

1. Open **PengVIn Launcher**, or run `pengvin gui`.
2. Point it at your dump of the Xbox Series title, or set `game = "/path/to/your/dump"` in its config. The Steam PC release is not what it runs.
3. Run its setup step, which builds the patched RADV into your home directory.

## Updating

Run `nix flake update pengvin` here, then `nix flake update pengvin-nix` in the consuming flake.
Don't use PengVIn's built-in Radicle updater on NixOS.
