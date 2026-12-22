{ inputs, ... }:
{
  pkt.neovim-plugins = {
    imports = [ inputs.nixvim.homeModules.nixvim ];

    homeManager = { pkgs, ... }: {
      programs.nixvim = {

        extraPlugins = with pkgs.vimPlugins; [
          vim-easy-align
        ];

        keymaps = [
          {
            mode = "x";
            key = "ga";
            action = "<Plug>(EasyAlign)";
            options.silent = true;
          }
        ];
      };
    };
  };
}
