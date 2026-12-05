{ inputs, config, ... }: {
  imports = [
    inputs.steam-presence.nixosModules.steam-presence
  ];

  sops.secrets = {
    steam_api_key = {
      sopsFile = ../../../../secrets/users/celeri/steam_api_key;
      format = "binary";
    };
    steam_user_id = {
      sopsFile = ../../../../secrets/users/celeri/steam_user_id;
      format = "binary";
    };
  };

  services.steam-presence = {
    enable = true;
    settings = {
      steam = {
        enabled = true;
        users = [
          {
            api_key_path = config.sops.secrets.steam_api_key.path;
            user_id_path = config.sops.secrets.steam_user_id.path;
          }
        ];
      };
    };
  };
}
