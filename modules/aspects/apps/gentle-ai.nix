{
  inputs,
  lib,
  __findFile,
  ...
}:
{
  flake-file.inputs = {
    gentle-ai-nix.url = "github:0xErwin1/gentle-ai-nix";
    gentle-ai-nix.inputs.nixpkgs.follows = "nixpkgs";
  };

  den.aspects.gentle-ai = {

    homeManager = { config, ... }: {

      imports = [ inputs.gentle-ai-nix.homeManagerModules.default ];

      programs.gentle-ai = {
        enable = true;

        install.channel = "beta";

        desktop = {
          enable = true;

          # The desktop's SET UP panel downloads these on demand; declaring them
          # keeps a switch from depending on a network fetch at first launch.
          setup.diagramRenderer.enable = true;

          # Vim-shaped keys, and the one default that had to go: `ctrl-w` closes a
          # pane globally, but every shell and vim reads it as "delete the previous
          # word", so it is unbound here and closing moved to `ctrl-shift-x`.
          keymap = {
            bindings = [
              {
                keys = "ctrl-w";
                action = null;
              }
              {
                keys = "ctrl-shift-x";
                action = "ClosePane";
              }
              {
                keys = "ctrl-shift-h";
                action = "FocusPrevPane";
              }
              {
                keys = "ctrl-shift-l";
                action = "FocusNextPane";
              }
              {
                keys = "ctrl-shift-j";
                action = "NextTab";
              }
              {
                keys = "ctrl-shift-k";
                action = "PrevTab";
              }
            ];
          };
        };
        providers = {
          pi = {
            enable = true;
            launcher.enable = true;
            release = "main";
            packages = {
              # "pi-claude-bridge" = "npm:pi-claude-bridge";
              # The desktop's Docs screen offers this one from its SET UP panel; the
              # same source declared here installs it on switch instead.
              "gentle-architecture-docs" = "git:github.com/ismaelosuna7824/gentle-architecture-docs";
            };
            # provisionPackages = true;
            #
            # # The install commands name packages without naming versions, so their
            # # text never changes while what npm resolves them to does. Stamped by
            # # that text they run once, which froze gentle-pi at the version the
            # # first activation happened to install.
            # provisionRefresh = true;
            #
            # # gentle-pi's postinstall downloads its private, package-pinned Gentle AI
            # # binary and extracts it with /usr/bin/tar or /bin/tar by absolute path.
            # # NixOS lacks those host paths, so normal provisioning defers that lifecycle
            # # to the compatibility repair below; the global CLI is not an equivalent.
            # provisionEnvironment.GENTLE_PI_SKIP_GENTLE_AI_INSTALL = "1";
            settings.theme = "Gentleman-Cute";
            # gentle-shell provides the compact codemode tool; loading Pi's built-in
            # implementation as well emits an extension collision at startup.
            # settings.extensions = [ "-builtin:codemode" ];

          };
        };

        components = {
          skills.enable = true;
          persona.enable = true;
          permissions.enable = true;
          sdd.enable = false;
          engram.enable = true;
        };

        communityTools.codegraph.enable = true;

        persona = "Gentleman";
        review.mode = "on";
        # sdd.mode = "single";

      };

      home.shellAliases = {
        gs = "gentle-shell";
        gsd = "gentle-shell-gpui";
      };
    };
  };
}
