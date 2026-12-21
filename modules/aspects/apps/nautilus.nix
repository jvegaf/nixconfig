{
  # https://apps.gnome.org/Nautilus/
  pkt.nautilus = {
    # https://wiki.nixos.org/wiki/Nautilus
    nixos =
      { pkgs, ... }:
      {
        environment = {
          pathsToLink = [ "share/thumbnailers" ];

          systemPackages = with pkgs; [
            libheif
            libheif.out
            nautilus
            sushi
          ];
        };

        services = {
          gvfs.enable = true;
          udisks2.enable = true;
        };

        programs.dconf = {
          enable = true;

          profiles.user.databases = [
            {
              settings = {
                "org/gnome/nautilus/preferences" = {
                  show-image-thumbnails = "always";
                };
              };
            }
          ];
        };
      };
  };
}
