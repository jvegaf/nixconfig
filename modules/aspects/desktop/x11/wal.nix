# Wallpaper configuration
{ den, inputs, ... }:
{
  den.aspects.x11._.wal.homeManager =
    { pkgs, config, ... }:
    {
      home.packages = [ pkgs.feh ];
      # repository avatars/wallpapers
      home.file."Pictures/nixconfig-avatars".source = ../avatars;
      home.file."Pictures/Wallpapers/nixconfig-wallpapers".source = ../wallpapers;
    };
}
