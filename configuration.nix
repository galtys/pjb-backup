{ config, pkgs, ... }:
{
  imports = [
    ./vpsadminos.nix
  ];

  environment.systemPackages = with pkgs; [
    vim wget mc git
  ];
  networking.hostName = "pjb-backup";
  networking.domain = "duckdns.org";

  nix = {
    extraOptions = ''experimental-features = nix-command flakes'';
  };

  services.openssh = {
    enable = true;

    # Allow root login with password, needed for passwords set through vpsAdmin
    settings.PermitRootLogin = "yes";

    # Needed for public keys deployed through vpsAdmin, can be disabled if you
    # authorize your keys in configuration
    authorizedKeysInHomedir = true;
  };

  # Add your public keys
  #users.users.root.openssh.authorizedKeys.keys =
  #  [ "..." ];

  systemd.extraConfig = ''
    DefaultTimeoutStartSec=900s
  '';

  time.timeZone = "Europe/Amsterdam";

  system.stateVersion = "25.05";
}
