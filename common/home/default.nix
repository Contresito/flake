let
  # List all files in the specified subdirectory
  dirEntries = builtins.readDir ./.;

  # Filter and import all Nix files from the subdirectory, excluding default.nix
  fileImports = map (file: import (./. + "/${file}")) (
    builtins.filter (file: builtins.match ".*\\.nix" file != null && file != "default.nix") (
      builtins.attrNames dirEntries
    )
  );

  # Import all folders that have a default.nix inside
  folderImports = map (folder: import (./. + "/${folder}")) (
    builtins.filter (
      child: dirEntries.${child} == "directory" && builtins.pathExists (./. + "/${child}/default.nix")
    ) (builtins.attrNames dirEntries)
  );
in
{
  imports = fileImports ++ folderImports;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";

    users.arepita = {
      home.stateVersion = "25.11";
      xdg.userDirs.setSessionVariables = false;

      programs = {
        home-manager.enable = true;
        git = {
          enable = true;
          lfs.enable = true;

          settings = {
            user = {
              name = "Contresito";
              email = "contresito@gmail.com";
            };
          };
        };

        keepassxc.enable = true;
        keepassxc.settings.Browser.UpdateBinaryPath = false;

        ghostty = {
          enable = true;
          enableBashIntegration = true;

          settings = {
            # theme = "Catppuccin Macchiato";
            background-opacity = "0.95";
          };
        };

        fish = {
          enable = true;
          interactiveShellInit = ''
            set -g fish_greeting ""
            fastfetch --logo-type small
          '';
          shellAliases = {
            "ls" = "eza";
          };
        };
        starship = {
          enable = true;
          enableFishIntegration = true;
          presets = [
            "nerd-font-symbols"
          ];
        };
        fastfetch.enable = true;
        tirith = {
          enable = true;
          enableFishIntegration = true;
        };
        eza = {
          enable = true;
          enableFishIntegration = true;
        };
        fd.enable = true;
        tealdeer = {
          enable = true;
          settings.updates = {
            auto_update = true;
            auto_update_interval_hours = 24;
          };
        };
      };

    };
  };
}
