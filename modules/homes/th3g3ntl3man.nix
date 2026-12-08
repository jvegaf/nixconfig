{ den, __findFile, ... }:
{
  # General Home Setup for Non-GUI Systems
  den.homes.x86_64-linux.th3g3ntl3man = { };
  den.homes.aarch64-linux.th3g3ntl3man = { };

  den.default.homeManager.home.stateVersion = "26.11";
  den.default.includes = [ den.batteries.define-user ];

  den.aspects.th3g3ntl3man = {
    includes = [
      # <pkt/devenv>
      # <pkt/git>
      # <pkt/nix>
      # <pkt/ssh>
      # <pkt/terminal>
      # <pkt/lazygit>
      # <pkt/opencode>
      <pkt/ns>
      <pkt/helix>
    ];

    homeManager = { pkgs, ... }: {
      programs.fish.enable = true;
      home.packages = [ pkgs.htop ];
      programs.home-manager.enable = true;
    };
  };
}
