{
  pkt.rustdesk = {
    homeManager =
      {
        pkgs,
        ...
      }:
      {
        home.packages = with pkgs; [
          rustdesk-flutter
        ];

      };
  };
}
