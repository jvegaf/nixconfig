{ inputs, ... }:
{
  pkt.neovim-plugins = {
    imports = [ inputs.nixvim.homeModules.nixvim ];

    homeManager = {
      programs.nixvim = {

        plugins.neo-tree = {
          enable = true;
          autoLoad = true;
          settings = {
            source_selector = {
              winbar = true;
            };
            sources = [
              "filesystem"
              "buffers"
              "git_status"
            ];
            close_if_last_window = true;
            popup_border_style = "rounded";
            use_popups_for_input = false;
            filesystem = {
              bind_to_cwd = true;
              follow_current_file.enabled = true;
              use_libuv_file_watcher = true;
              filtered_items = {
                visible = true;
                hide_dotfiles = false;
                hide_gitignored = false;
              };
            };
          };
        };

        keymaps = [
          {
            mode = "n";
            key = "<leader>e";
            action = ":Neotree toggle<CR>";
            options.silent = true;
          }
          {
            mode = "n";
            key = "<C-n>";
            action = ":Neotree filesystem reveal left<CR>";
            options.silent = true;
          }
          {
            mode = "n";
            key = "<leader>bf";
            action = ":Neotree buffers reveal right<CR>";
            options.silent = true;
          }
        ];
      };
    };
  };
}
