{ inputs, __findFile, ... }:
{
  flake-file.inputs = {
    mangowm.url = "github:mangowm/mango";
    mangowm.inputs.nixpkgs.follows = "nixpkgs";
  };
  den.aspects.wayland._.mango = {
    includes = [ <wayland/dms> ];
    nixos =
      { pkgs, ... }:
      {
        imports = [
          inputs.mangowm.nixosModules.mango
        ];

        xdg.portal = {
          enable = true;
          extraPortals = with pkgs; [ xdg-desktop-portal-gtk ];
        };

        programs.mango.enable = true;
      };
    homeManager =
      { pkgs, ... }:
      {
        imports = [
          inputs.mangowm.hmModules.mango
        ];

        wayland.windowManager.mango = {
          enable = true;
          systemd.enable = true;
          settings = {
            # Monitors
            # monitorrule = [
            #   # "name:eDP-1, width:2560, height:1440, refresh:60, x:0, y:10, vrr:1, scale:1.33"
            #   "name:eDP-1, width:1920, height:1080, refresh:60, x:0, y:10, vrr:1"
            #   # "name:HDMI-A-1, width:2560, height:1440, refresh:100, x:0, y:-1440, vrr:1"
            # ];

            # Keyboard
            repeat_rate = 25;
            repeat_delay = 600;
            xkb_rules_layout = "us";

            # Trackpad
            disable_trackpad = 0;
            tap_to_click = 1;
            tap_and_drag = 1;
            drag_lock = 1;
            trackpad_natural_scrolling = 1;
            swipe_min_threshold = 1;

            # Mouse
            mouse_natural_scrolling = 0;

            # Theme
            border_radius = 15;
            no_radius_when_single = 0;
            focused_opacity = 1.0;
            unfocused_opacity = 0.4;

            # Scroller Layout Setting
            scroller_structs = 0;
            scroller_default_proportion = 0.5;
            scroller_ignore_proportion_single = 0;
            scroller_default_proportion_single = 1.0;

            # Master-Stack Layout Setting
            new_is_master = 0;

            # Overview Setting
            hotarea_size = 10;
            enable_hotarea = 1;

            window_rule = [
              "appid=firefox, scroller_proportion=1"
              # "appid:FreeCAD, scroller_proportion:1"
              # "appid:kicad, scroller_proportion:1"
              # "appid:CrealityPrint, scroller_proportion:1"
              # "appid:dev.zed.Zed, scroller_proportion:1"
              # "appid:firefox, title:Picture-in-Picture, isfloating:1, unfocused_opacity:1"
              # "appid:org.gnome.Nautilus, isfloating:1"
              # "appid:1password, isfloating:1"
              # "appid:blueman-manager, isfloating:1"
              # "appid:nm-connection-editor, isfloating:1"
              # "appid:org.pulseaudio.pavucontrol, isfloating:1"
              # "appid:com.danklinux.dms, isfloating:1"
              # "appid:org.qbittorrent.qBittorrent, isfloating:1"
            ];
            # layouts
            tag_rule = [
              "id=*, layout_name=dwindle"
            ];

            # Keybindings
            mousebind = [
              "SUPER, btn_left, moveresize, curmove"
              "SUPER, btn_right, moveresize, curresize"
            ];

            gesturebind = [
              "none, right, 3, viewtoleft_have_client"
              "none, up, 3, toggleoverview"
              "none, down, 3, toggleoverview"
            ];

            bind = [
              # apps
              "SUPER, Return, spawn, kitty"
              "SUPER, D, spawn, dms ipc call spotlight toggle"
              "SUPER, C, spawn, dms ipc call settings focusOrToggle"
              "SUPER, comma, spawn, noctalia msg settings-toggle"
              "SUPER, B, spawn, firefox"
              "SUPER, E, spawn, nautilus"
              "SUPER+SHIFT, S, spawn, voxtype record-toggle"
              # "SUPER, V, spawn, vicinae vicinae://extensions/vicinae/clipboard/history"
              # "SUPER+SHIFT, W, spawn, vicinae vicinae://extensions/sovereign/awww-switcher/wpgrid"

              # WM
              "SUPER, Q, killclient"
              "SUPER, F, togglefakefullscreen"
              "SUPER+SHIFT, R, reload_config"
              "SUPER+SHIFT, F, togglefullscreen"
              "SUPER+SHIFT, T, togglefloating"

              "SUPER, Tab, toggleoverview"
              "SUPER, A, togglemaximizescreen"
              "ALT+SHIFT, minus, incgaps, -1"
              "ALT+SHIFT, equal, incgaps, 1"
              "ALT+SHIFT, R, togglegaps"

              # switch layout
              "SUPER+SHIFT, H, setlayout, tile"
              "SUPER+SHIFT, V, setlayout, vertical_tile"
              "SUPER+ALT, S, setlayout, scroller"

              # resize client
              "SUPER+CTRL, Up, resizewin, +0, -50"
              "SUPER+CTRL, Down, resizewin, +0, +50"
              "SUPER+CTRL, Left, resizewin, -50, +0"
              "SUPER+CTRL, Right, resizewin, +50, +0"

              # swap client
              "SUPER+SHIFT, Up, exchange_client, up"
              "SUPER+SHIFT, Down, exchange_client, down"
              "SUPER+SHIFT, Left, exchange_client, left"
              "SUPER+SHIFT, Right, exchange_client, right"

              # switch client focus
              # "SUPER, Tab, focusstack, next"
              "SUPER, Left, focusdir, left"
              "SUPER, Right, focusdir, right"
              "SUPER, Up, focusdir, up"
              "SUPER, Down, focusdir, down"

              # switch view
              "SUPER, 1, view, 1, 0"
              "SUPER, 2, view, 2, 0"
              "SUPER, 3, view, 3, 0"
              "SUPER, 4, view, 4, 0"
              "SUPER, 5, view, 5, 0"
              "SUPER, 6, view, 6, 0"

              # move client to the tag with focus
              "SUPER+SHIFT, 1, tagsilent, 1, 0"
              "SUPER+SHIFT, 2, tagsilent, 2, 0"
              "SUPER+SHIFT, 3, tagsilent, 3, 0"
              "SUPER+SHIFT, 4, tagsilent, 4, 0"
              "SUPER+SHIFT, 5, tagsilent, 5, 0"
              "SUPER+SHIFT, 6, tagsilent, 6, 0"

              # move client to the tag without focus
              "SUPER+ALT, 1, tag, 1, 0"
              "SUPER+ALT, 2, tag, 2, 0"
              "SUPER+ALT, 3, tag, 3, 0"
              "SUPER+ALT, 4, tag, 4, 0"
              "SUPER+ALT, 5, tag, 5, 0"
              "SUPER+ALT, 6, tag, 6, 0"
            ];

            # Window effect
            blur = 0;
            blur_layer = 0;
            blur_optimized = 1;
            blur_params_num_passes = 2;
            blur_params_radius = 5;
            blur_params_noise = 0.02;
            blur_params_brightness = 0.9;
            blur_params_contrast = 0.9;
            blur_params_saturation = 1.2;

            shadows = 1;
            layer_shadows = 1;
            shadow_only_floating = 1;
            shadows_size = 10;
            shadows_blur = 15;
            shadows_position_x = 0;
            shadows_position_y = 0;
            shadows_color = "0x000000ff";

            # Animation
            animations = 1;
            layer_animations = 1;
            animation_type_open = "slide";
            animation_type_close = "fade";
            animation_fade_in = 1;
            animation_fade_out = 1;
            tag_animation_direction = 1;
            zoom_initial_ratio = 0.3;
            zoom_end_ratio = 0.8;

            animation_duration_move = 100;
            animation_duration_open = 100;
            animation_duration_close = 100;
            animation_duration_tag = 200;
            animation_duration_focus = 0;

            animation_curve_open = "0.46, 1.0, 0.29, 1";
            animation_curve_move = "0.46, 1.0, 0.29, 1";
            animation_curve_tag = "0.46, 1.0, 0.29, 1";
            animation_curve_close = "0.08, 0.92, 0, 1";
            animation_curve_focus = "0.46, 1.0, 0.29, 1";

            # Appearance

            root_color = "0x201b14ff";
            border_color = "0x444444ff";
            focus_color = "0x8BAA9Bff";
            drop_color = "0x8FBA7C55";
            split_color = "0xEB441EFF";
            maximized_screen_color = "0xBABD2Cff";
            urgent_color = "0xad401fff";
            scratchpad_color = "0xc4939dff";
            global_color = "0x8d64cfff";
            overlay_color = "0x95C381ff";

            exec_once = [

              "wlr-randr --output eDP-1 --custom-mode 1920x1080@60"
              # "dms run"
              # "awww-daemon"
              # "kdeconnectd"
              # "kdeconnect-indicator"
              "dbus-update-activation-environment --systemd --all; systemctl --user reset-failed && systemctl --user start mango-session.target"
            ];
          };
        };

        home.shellAliases = {
          mngClients = ''
            mmsg get all-clients | jq -r '
              ["ID", "APP_ID", "TAG", "FLOAT", "FOCUS", "TITULO"],
              ["--", "------", "---", "-----", "-----", "------"],
              (.clients[] | [
                .id,
                .appid,
                (.tags | join(",")),
                .is_floating,
                .is_focused,
                .title
              ]) | @tsv' | column -ts $'\t'
          '';
        };
      };
  };
}
