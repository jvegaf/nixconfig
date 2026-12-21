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

    homeManager = {

      imports = [ inputs.gentle-ai-nix.homeManagerModules.default ];

      programs.gentle-ai = {
        enable = true;

        providers = {
          pi = {
            enable = true;
            launcher.enable = true;
            release = "main";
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
        # sdd.mode = "single";
      };

      home.shellAliases = {
        gs = "gentle-shell";
      };
    };
  };
}
