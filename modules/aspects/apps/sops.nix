{
  inputs,
  self,
  ...
}:
{
  flake-file.inputs = {
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";
  };

  den.aspects.sops = {
    nixos = {
      imports = [
        inputs.sops-nix.nixosModules.sops
      ];

      sops = {
        defaultSopsFormat = "yaml";
        defaultSopsFile = self + /secrets/secrets.yaml;
        age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
      };
    };

    homeManager =
      { config, ... }:
      {
        imports = [
          inputs.sops-nix.homeManagerModules.sops
        ];

        sops = {
          defaultSopsFormat = "yaml";
          defaultSopsFile = self + /secrets/secrets.yaml;
          age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";

          secrets.opencode_go_api_key = { };
        };
      };
  };
}
