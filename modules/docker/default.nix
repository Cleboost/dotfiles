_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      username,
      ...
    }:
    let
      cfg = config.my.services.docker;
    in
    {
      options.my.services.docker.enable = lib.mkEnableOption "Docker";

      config = lib.mkIf cfg.enable {
        virtualisation.docker = {
          enable = true;
          enableOnBoot = false;
          autoPrune = {
            enable = true;
            dates = "weekly";
          };
        };

        users.users.${username}.extraGroups = [ "docker" ];
        environment.systemPackages = [ pkgs.docker-compose ];
      };
    };
}
