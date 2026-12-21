{
  den,
  lib,
  __findFile,
  ...
}:
{
  # ASUS AMD Gaming Desktop
  den.hosts.x86_64-linux.blade = {
    users.th3g3ntl3man.classes = [ "homeManager" ];
  };

  den.aspects.blade = {
    includes = [
      den.aspects.blade-computer
      den.aspects.blade-disko
    ];

    provides.th3g3ntl3man = {
      includes = [
        <pkt/desktop-apps>
        <pkt/openrazer>
        <pkt/dev-tools>
        <pkt/nixos-base>
        # <pkt/niri>
        # <pkt/noctalia>
        # <pkt/noctalia-greeter>
        <pkt/ly>
        <wayland>
        <pkt/terminal>
        <pkt/opencode>
      ];

      homeManager = {
        # useful for setting an icon when testing, but probably conflicts in real setups.
        # home.file.".face.icon".source = ./avatar.png;

        # explicitly set home.pointerCursor.enable
        # home.pointerCursor.enable = true;
      };
    };

    # Impromptu Configurations
    nixos =
      { pkgs, lib, ... }:
      {
        environment = {
          systemPackages = with pkgs; [

            nvtopPackages.full # Monitor de GPU

            brightnessctl
            smartmontools
            mesa-demos # Info OpenGL (glxinfo)
            # Utilidades sistema
            lm_sensors # Sensores de temperatura

            libva
            libva-utils

            # Utilidades sistema
            powertop # Análisis de energía
            linuxPackages.cpupower # Control CPU
          ];

          shellAliases = {
            freb = "sudo nixos-rebuild switch --flake ~/nixconfig#blade --log-format internal-json -v |& nom --json";
          };
          variables = {
            POWERDEVIL_NO_DDCUTIL = "1";
            # Necesario para NVIDIA + Wayland
            LIBVA_DRIVER_NAME = "nvidia";
            XDG_SESSION_TYPE = "wayland";
            GBM_BACKEND = "nvidia-drm";
            __GLX_VENDOR_LIBRARY_NAME = "nvidia";
            NVD_BACKEND = "direct";
            # AIDEV-NOTE: Para pantallas externas con NVIDIA
            WLR_NO_HARDWARE_CURSORS = "1";
          };
        };

        nixpkgs.config.permittedInsecurePackages = [

        ];
      };
  };
}
