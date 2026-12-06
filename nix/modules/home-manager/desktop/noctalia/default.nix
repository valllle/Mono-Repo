{
  inputs,
  pkgs,
  userName,
  ...
}:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;

    settings = {
      # This may also be a string or path to a .toml file.
      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Catppuccin";
      };

      bar = {
        default = {
          enabled = true;
          position = "top";

          thickness = 38;
          compositor_blur = false;
          radius = 0;
          margin_ends = 0;
          auto_hide = false;
          reserve_space = true;

          start = [
            "launcher"
            "workspaces"
          ];

          center = [
            "active_window"
          ];

          end = [
            "volume"
            "network"
            "bluetooth"
            "battery"
            "tray"
            "clock"
            "notifications"
            "control-center"
          ];
        };
      };

      nightlight = {
        enabled = true;
        temperature = 4000;
      };

      wallpaper = {
        enabled = true;
        default.path = "/home/${userName}/Pictures/hyprBG.jpg";
      };

      shell = {
        clock = {
          format = "HH:mm";
        };

        settings_show_advanced = true;
      };

      lockscreen = {
        enabled = true;
        grace_period_seconds = 0;
        lock_before_suspend = true;

        blurred_desktop = true;
        blur_intensity = 0.6;
        tint_intensity = 0.3;
        transition_duration = 1000;
      };
    };
  };
}
