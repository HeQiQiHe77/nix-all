# nix-all module for home-manager
# Provides declarative global package management

{ config, lib, pkgs, ... }:

let
  bunCfg = config.bun;
  recordCfg = config.record;
  
  # Import manager libraries
  bunLib = import ../managers/bun { inherit lib; };
  recordLib = import ../managers/record { inherit lib; };
  
  # Generate activation scripts
  bunActivationScript = bunLib.mkActivationScript {
    globalPackages = bunCfg.globalPackages;
    lockFile = bunCfg.lockFile;
    cleanup = bunCfg.cleanup;
    bunPath = bunCfg.bunPath;
  };
  
  recordActivationScript = recordLib.mkActivationScript {
    appStore = recordCfg.appStore;
    browserExtensions = recordCfg.browserExtensions;
    systemSettings = recordCfg.systemSettings;
    manual = recordCfg.manual;
  };

in
{
  # ============== BUN OPTIONS ==============
  options.bun = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable Bun global package management";
    };

    globalPackages = lib.mkOption {
      type = lib.types.listOf (lib.types.either 
        lib.types.str 
        (lib.types.submodule {
          options = {
            name = lib.mkOption { type = lib.types.str; };
            version = lib.mkOption { 
              type = lib.types.nullOr lib.types.str; 
              default = null; 
            };
          };
        })
      );
      default = [];
      description = "List of Bun packages to install globally";
      example = lib.literalExpression ''
        [
          "typescript"
          { name = "biome"; version = "1.5.0"; }
        ]
      '';
    };

    lockFile = lib.mkOption {
      type = lib.types.nullOr lib.types.path;
      default = null;
      description = "Path to lockfile for version pinning";
    };

    cleanup = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Remove global packages not in configuration";
    };

    bunPath = lib.mkOption {
      type = lib.types.str;
      default = "bun";
      description = "Path to bun executable";
    };
  };

  # ============== RECORD OPTIONS ==============
  options.record = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable manual installation record tracking";
    };

    appStore = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [];
      description = "Apps installed from App Store";
      example = [ "Raycast" "Things 3" "Fantastical" ];
    };

    browserExtensions = lib.mkOption {
      type = lib.types.listOf (lib.types.either
        lib.types.str
        (lib.types.submodule {
          options = {
            name = lib.mkOption { type = lib.types.str; };
            browser = lib.mkOption {
              type = lib.types.nullOr lib.types.str;
              default = null;
            };
          };
        })
      );
      default = [];
      description = "Browser extensions installed manually";
      example = lib.literalExpression ''
        [
          { name = "1Password"; browser = "Arc"; }
          "uBlock Origin"
        ]
      '';
    };

    systemSettings = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [];
      description = "System settings configured manually";
      example = [ "Keyboard > Key Repeat: Fast" "Trackpad > Tap to Click: On" ];
    };

    manual = lib.mkOption {
      type = lib.types.listOf (lib.types.either
        lib.types.str
        (lib.types.submodule {
          options = {
            name = lib.mkOption { type = lib.types.str; };
            url = lib.mkOption {
              type = lib.types.nullOr lib.types.str;
              default = null;
            };
            note = lib.mkOption {
              type = lib.types.nullOr lib.types.str;
              default = null;
            };
          };
        })
      );
      default = [];
      description = "Other manually installed items";
      example = lib.literalExpression ''
        [
          { name = "Docker Desktop"; url = "https://docker.com"; note = "Manual update required"; }
        ]
      '';
    };
  };

  # ============== CONFIG ==============
  config = lib.mkMerge [
    (lib.mkIf bunCfg.enable {
      home.activation.nix-all-bun = lib.hm.dag.entryAfter ["writeBoundary"] ''
        # nix-all:bun - Sync global Bun packages
        ${bunActivationScript}
      '';
    })
    (lib.mkIf recordCfg.enable {
      home.activation.nix-all-record = lib.hm.dag.entryAfter ["writeBoundary"] ''
        # nix-all:record - Manual installation reminder
        ${recordActivationScript}
      '';
    })
  ];
}
