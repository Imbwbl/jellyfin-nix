{ ... }:

{
  imports = [ ];
  
  hardware.enableAllFirmware = true;

  users.groups.media = {};

  users.users.media = {
    isNormalUser = true;
    home = "/media/";
    homeMode = "0775";
    createHome = true;
  };

  systemd.tmpfiles.rules = [
    "d /media/shows 0775 media media - -"
    "d /media/movies 0775 media media - -"
    "d /media/downloads 0775 media media - -"
  ];

  users.users.jellyfin.extraGroups = [ "media" ];
  users.users.sonarr.extraGroups = [ "media" ];
  users.users.radarr.extraGroups = [ "media" ];
  users.users.qbittorrent.extraGroups = [ "media" ];


  services.jellyfin = {
    enable = true;
    openFirewall = true;
  };

  services.radarr = {
    enable = true;
    openFirewall = true;
  };

  services.sonarr = {
    enable = true;
    openFirewall = true;
  };

  services.prowlarr = {
    enable = true;
    openFirewall = true;
  };

  services.jellyseerr = {
    enable = true;
    openFirewall = true;
  };

  services.qbittorrent = {
    enable = true;
    webuiPort = 8080;
    openFirewall = true;
    serverConfig = {
      Preferences = {
        WebUI = {
          Username = "jellyfin";
          Password_PBKDF2 = "@ByteArray(ZkYAk+p7e5DtKj4suIHNWw==:qThxPXxTrpaws4yiOnAXPlvhYgSJqSZMA4fAWKnfJJtKzqGrHiFQAl8NhVpSo+DzUWzzmd8A66hPNGHsQf7eYg==)";
        };
        Bittorrent = {
          MaxRatio = 0;
          MaxRatioAction = 0;
	};
      };
      BitTorrent = {
	Session = {
	  DefaultSavePath = "/media/downloads";
	};
      };
    };
  };
} 
