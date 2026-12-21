# X11 desktop module - converted to den aspects
{
  den,
  inputs,
  __findFile,
  ...
}:
{
  den.aspects.x11 = {
    includes = [
      <x11/i3>
      <x11/dunst>
      <x11/rofi>
      <x11/picom>
      <x11/wal>
      <stylix>
    ];
    nixos =
      { pkgs, ... }:
      {
        services = {
          xserver = {
            enable = true;
            windowManager.i3.enable = true;
            # videoDrivers = [ "nvidia" ];
          };
        };
      };
    homeManager =
      { pkgs, lib, ... }:
      {
        home.packages = with pkgs; [
          pavucontrol
          gpick
        ];

        xsession.initExtra = ''
          systemctl --user start graphical-session.target
          ${lib.getExe pkgs.xset} r rate 200 40
        '';
      };
  };
}
