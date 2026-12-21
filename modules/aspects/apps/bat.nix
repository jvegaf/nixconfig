{
  # https://github.com/sharkdp/bat
  pkt.bat = {
    homeManager = {
      programs.bat.enable = true;

      home.shellAliases = {
        b = "bat";
      };
    };
  };
}
