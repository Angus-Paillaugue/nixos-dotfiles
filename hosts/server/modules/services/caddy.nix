{
  config,
  lib,
  pkgs,
  ...
}:

let
  mkService =
    {
      name,
      port,
      host ? "192.168.0.3",
      domain ? "home.paillaugue.fr",
      proto ? "http",
      extraConfig ? "",
    }:
    {
      downstream = "${proto}://${host}:${toString port}";
      upstream = "${name}.${domain}";
      inherit extraConfig name;
    };

  runningServices = map mkService [
    {
      name = "adguard";
      port = 8081;
    }
    {
      name = "ha";
      host = "192.168.0.2";
      port = 8123;
    }
    {
      name = "wikipedia";
      port = 8102;
    }
    {
      name = "homepage";
      port = 8088;
    }
    {
      name = "search";
      port = 8089;
    }
    {
      name = "navidrome";
      port = 4533;
    }
    {
      name = "jackett";
      port = 8093;
    }
    {
      name = "prowlarr";
      port = 8096;
    }
    {
      name = "jellyfin";
      port = 8080;
    }
    {
      name = "ntfy";
      port = 8079;
    }
    {
      name = "watcharr";
      port = 8099;
    }
    {
      name = "bazarr";
      port = 8092;
    }
    {
      name = "sonarr";
      port = 8090;
    }
    {
      name = "jellyseer";
      port = 8094;
    }
    {
      name = "transmission";
      port = 9091;
    }
    {
      name = "my-speed";
      port = 5216;
    }
    {
      name = "paperless";
      port = 8104;
    }
    {
      name = "vaultwarden";
      port = 8000;
    }
    {
      name = "immich";
      port = 8082;
    }
    {
      name = "radarr";
      port = 8091;
    }
    {
      name = "grafana";
      port = 8105;
    }
    {
      name = "prometheus";
      port = 9090;
    }
    {
      name = "radicale";
      port = 5233;
    }
    {
      name = "tisseo";
      port = 9106;
    }
    {
      name = "open-webui";
      port = 8095;
    }
    {
      name = "ollama";
      port = 11434;
    }
    {
      name = "auth";
      port = 9000;
    }
    {
      name = "calendar";
      port = 4173;
    }
    {
      name = "reitti";
      port = 8103;
    }
    {
      name = "chart-db";
      port = 8001;
    }
    {
      name = "gitea";
      port = 4323;
    }
    {
      name = "gitea-mirror";
      port = 4321;
    }
    {
      name = "dockge";
      port = 5001;
    }
    {
      name = "kurrier";
      port = 3003;
    }
    {
      name = "obsidian";
      port = 5984;
    }
    {
      name = "dine-map";
      port = 8085;
    }
    {
      name = "jellyfin-theme";
      port = 8002;
    }
    {
      name = "media-tracker";
      port = 8108;
    }
    {
      name = "syncthing";
      port = 8384;
    }
    {
      name = "aurral";
      port = 3001;
    }
    {
      name = "mylists";
      port = 10300;
    }
    {
      name = "sunshine";
      proto = "https";
      port = 47990;
      extraConfig = ''
        transport http {
          tls_insecure_skip_verify
        }
      '';
    }
    {
      name = "skyblock-calendar";
      port = 10301;
    }
  ];

  mkVirtualHost = service: {
    extraConfig = ''
      tls {
        dns cloudflare {env.CF_API_TOKEN}
      }

      reverse_proxy ${service.downstream}${lib.optionalString (service.extraConfig != "") " {\n${service.extraConfig}\n}"}
    '';
  };
in
{
  services.caddy = {
    enable = true;

    package = pkgs.caddy.withPlugins {
      plugins = [
        "github.com/caddy-dns/cloudflare@v0.2.4"
      ];
      hash = "sha256-rpvV/CHi6aqTqJbMtoSDuOUIENkhOdXwbOiXtOkJEmw=";
    };

    virtualHosts = builtins.listToAttrs (
      map (service: {
        name = service.upstream;
        value = mkVirtualHost service;
      }) runningServices
    );
  };

  sops = {
    secrets.cloudflare_api_token = {
      sopsFile = ../../../../secrets/server/caddy-cloudflare.yml;
      format = "yaml";
      key = "cloudflare_api_token";
    };
    templates."caddy-cloudflare.env".content = ''
      CF_API_TOKEN=${config.sops.placeholder.cloudflare_api_token}
    '';
  };

  systemd.services.caddy.serviceConfig.EnvironmentFile = config.sops.templates."caddy-cloudflare.env".path;

  networking.firewall = {
    allowedTCPPorts = [
      80
      443
    ];
    allowedUDPPorts = [ 443 ];
  };
}
