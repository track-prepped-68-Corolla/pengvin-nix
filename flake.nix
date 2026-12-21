{
  description = "NixOS packaging for PengVIn: the package, menu entries and a programs.pengvin module";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # PengVIn is shared over Radicle. Nix fetches it through a seed node's
    # git-over-HTTPS endpoint, so building needs no `rad` binary.
    pengvin = {
      url = "git+https://iris.radicle.network/z2K8fticzSEZb5PF9YDFk2GHY3V3b.git";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      pengvin,
    }:
    let
      # Upstream builds for x86_64-linux only.
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system} = {
        inherit (pengvin.packages.${system}) pengvin;
        pengvin-desktop = pkgs.callPackage ./nix/desktop.nix { src = pengvin; };
        pengvin-udev-rules = pkgs.callPackage ./nix/udev-rules.nix { src = pengvin; };
        default = self.packages.${system}.pengvin;
      };

      nixosModules = {
        pengvin = import ./nix/module.nix self;
        default = self.nixosModules.pengvin;
      };

      formatter.${system} = pkgs.nixfmt;
    };
}
