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

          # nautilus
          # sushi
          # parole
          wl-color-picker
          wl-clipboard
          qrencode
          warp
        ];
      };
  };
}
