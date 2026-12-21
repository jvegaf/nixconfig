{
  den,
  lib,
  __findFile,
  ...
}:
{
  # ASUS AMD Gaming Desktop
  den.hosts.x86_64-linux.kangaroo = {
    users.th3g3ntl3man.classes = [ "homeManager" ];
  };

  den.aspects.kangaroo = {
    includes = [
      den.aspects.kangaroo-computer
      den.aspects.kangaroo-disko
    ];

    provides.th3g3ntl3man = {
      includes = [
        <pkt/desktop-apps>
        <pkt/dev-tools>
        <pkt/nixos-base>
        # <pkt/niri>
        # <pkt/noctalia>
        # <pkt/noctalia-greeter>
        <pkt/ly>
        <wayland>
        <pkt/terminal>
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
        users.users.root.initialHashedPassword = lib.mkForce "$6$VdmHd0tV.cMZDMFC$CtdGlVaV/hPaZsIUoNqLNgOwmoYtEdqubc4FU3117Vz34LXl74uF6KOydC64LjOamMSd3X1a5AdI53mZOtRZv1";

        environment = {
          systemPackages = with pkgs; [

          ];

          variables = {
            POWERDEVIL_NO_DDCUTIL = "1";
          };
        };

        nixpkgs.config.permittedInsecurePackages = [

        ];

        # Startup applications
        systemd.user.services.startup-network-apps = {
          description = "Launch GUI apps after network is online";

          after = [
            "graphical-session.target"
            "network-online.target"
          ];
          wants = [ "network-online.target" ];
          partOf = [ "graphical-session.target" ];
          wantedBy = [ "niri.service" ];

          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
            ExecStart = pkgs.writeShellScript "launch-apps" ''
              /run/current-system/sw/bin/systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP

              count=0
              while ! /run/current-system/sw/bin/ping -c 1 -W 1 1.1.1.1 >/dev/null 2>&1; do
                sleep 1
                count=$((count + 1))
                if [ $count -ge 30 ]; then
                  echo "Network offline or timed out. Aborting startup apps."
                  exit 1
                fi
              done

              /etc/profiles/per-user/th3g3ntl3man/bin/Telegram &
              /etc/profiles/per-user/th3g3ntl3man/bin/discord &
              /etc/profiles/per-user/th3g3ntl3man/bin/discordptb &
              /etc/profiles/per-user/th3g3ntl3man/bin/discordcanary &
              /etc/profiles/per-user/th3g3ntl3man/bin/signal-desktop &
              /etc/profiles/per-user/th3g3ntl3man/bin/cider-2 &
              /etc/profiles/per-user/th3g3ntl3man/bin/thunderbird &
            '';
          };
        };
      };
  };
}
