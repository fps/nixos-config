{ config, lib, pkgs, ... }:
{
  config = {
    boot.loader.timeout = 1;

    networking.networkmanager.enable = lib.mkDefault true;
    networking.networkmanager.plugins = [ pkgs.networkmanager-openconnect ];
    networking.useDHCP = lib.mkDefault false;

    services.openssh.enable = lib.mkDefault true;
    services.openssh.settings.X11Forwarding = lib.mkDefault true;

    boot.tmp.cleanOnBoot = lib.mkDefault true;

    system.copySystemConfiguration = lib.mkDefault true;

    environment.systemPackages = with pkgs; [
      zerovpn 
      vim
      helix
      git 
      htop 
      iotop 
      killall 
      psmisc 
      vim 
      man-pages 
      man-pages-posix 
      bash-completion 
      tmux
      cpufrequtils
      lm_sensors
      iw
      iptables
      cifs-utils
      file
      linuxPackages.cpupower
      abduco
    ];

    programs.bash = {
    	interactiveShellInit = ''
    		shopt -s histappend
    	'';
    };
    

    nix.settings.tarball-ttl = 60;
    nixpkgs.config.allowUnfree = lib.mkDefault true;

    services.fstrim.enable = lib.mkDefault true;

    # services.avahi.enable = true;

    # services.pipewire.enable = lib.mkForce false;

    zerovpn.serverName = "nionos";
    zerovpn.serverHost = "zerovpn.dfdx.eu";

    networking.firewall.logRefusedConnections = lib.mkDefault false;
  };
}
