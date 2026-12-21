{ inputs, lib, ... }:
{
  # https://docs.noctalia.dev/v5/
  flake-file.inputs.noctalia.url = "github:noctalia-dev/noctalia/cachix";

  flake-file.nixConfig = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];

  };

  den.aspects.wayland._.noctalia = {
    nixos =
      { pkgs, ... }:
      {
        programs.noctalia.enable = true;
        programs.noctalia.systemd.enable = true;

        environment.systemPackages = [
          inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];

        services = {
          power-profiles-daemon.enable = true; # power profiles
          upower.enable = true; # battery
          # networkmanager and bluetooth already enabled in nixos-base
        };
      };

    homeManager = {
      imports = [ inputs.noctalia.homeModules.default ];

      # repository avatars/wallpapers
      home.file."Pictures/nixconfig-avatars".source = ../../avatars;
      home.file."Pictures/Wallpapers/nixconfig-wallpapers".source = ../../wallpapers;

      programs.noctalia = {
        enable = true;
        settings = builtins.readFile ./config.toml;
      };
    };
  };
}
