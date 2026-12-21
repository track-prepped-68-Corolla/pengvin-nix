self:
{
  lib,
  pkgs,
  config,
  ...
}:
let
  cfg = config.programs.pengvin;
  packages = self.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  options.programs.pengvin = {
    enable = lib.mkEnableOption "PengVIn, with its menu entries and controller udev rules";

    package = lib.mkOption {
      type = lib.types.package;
      default = packages.pengvin;
      defaultText = lib.literalExpression "pengvin-nix.packages.\${system}.pengvin";
      description = "The PengVIn package to install.";
    };

    udevRules = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Whether to install upstream's udev rules that let users drive DualSense and 8BitDo Ultimate 2 hidraw nodes (adaptive triggers, light bar, rumble).";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      cfg.package
      packages.pengvin-desktop
    ];

    services.udev.packages = lib.optional cfg.udevRules packages.pengvin-udev-rules;
  };
}
