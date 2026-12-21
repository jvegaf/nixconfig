{
  den,
  inputs,
  __findFile,
  ...
}:
{
  den.aspects.wayland = {
    includes = [
      # <wayland/gnome>
      <wayland/mango>
      <pkt/nautilus>
      # <wayland/niri>
      # <wayland/kanshi>
    ];
    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          libwacom
          anyrun
          wofi
          fuzzel
          wluma

          parole
          wl-color-picker
          wl-clipboard
          qrencode
          warp
        ];
      };
  };
}
