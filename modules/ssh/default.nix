{ ... }:
{
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    let
      cfg = config.my.services.ssh;
    in
    {
      options.my.services.ssh.enable = lib.mkEnableOption "OpenSSH server & client";

      config = lib.mkIf cfg.enable {
        services.openssh = {
          enable = true;
          settings = {
            PasswordAuthentication = lib.mkDefault false;
            KbdInteractiveAuthentication = false;
            PermitRootLogin = "prohibit-password";
          };
        };
        networking.firewall.allowedTCPPorts = [ 22 ];

        hm.programs.ssh = {
          enable = true;
          enableDefaultConfig = false;
          settings."*".IdentityAgent = "~/.bitwarden-ssh-agent.sock";
        };
      };
    };
}
