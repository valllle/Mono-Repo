{
  config,
  lib,
  pkgs,
  userName,
  nonProd,
  ...
}:

{
  home.packages = (
    with pkgs;
    [
      cliphist
      brave
      nautilus
      thunderbird
      wl-clipboard
    ]
    ++ lib.optionals nonProd [
      discord
      tor-browser
      signal-desktop
      element-desktop
      vlc
      catppuccin-cursors.macchiatoPink
    ]
    ++ lib.optionals (!nonProd) [
      openfortivpn
      catppuccin-cursors.macchiatoBlue
      remmina
      keepassxc
      firefox
    ]
  );

  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = true;
    configType = "hyprlang";
    settings = {
      # Monitor
      monitor = " , preferred, auto, auto";
      exec-once = [
        "noctalia"
      ];
      cursor =
        if nonProd then
          {
            exec-once = "hyprctl setcursor catppuccin-macchiato-pink-cursors 24";
          }
        else
          {
            exec-once = "hyprctl setcursor catppuccin-macchiato-blue-cursors 24";
          };

      # Set de layout at startup

      # Input config
      input.kb_layout = "de";

      general = {
        gaps_in = 0;
        gaps_out = 0;
        border_size = 2;
        "col.active_border" = "rgba(8aadf4cc) rgba(8aadf4cc) 45deg";
        "col.inactive_border" = "rgba(181926ff)";
        layout = "master";
      };

      decoration = {
        rounding = 0;
      };

      animations = {
        enabled = "no";
      };

      "$mainMod" = "SUPER";
      bind = [
        "$mainMod, G, fullscreen,"
        "$mainMod, RETURN, exec, ghostty"
        "$mainMod, x, exec, brave"
        "$mainMod, Q, killactive,"
        "$mainMod SHIFT, Q, exit,"
        "$mainMod, V, exec, noctalia msg panel-toggle clipboard"
        "$mainMod, w, exec, noctalia msg panel-toggle launcher"
        "$mainMod, S, exec, noctalia msg panel-toggle control-center"
        "$mainMod SHIFT, S, exec, noctalia msg screenshot-region --annotate"
        "$mainMod, comma, exec, noctalia msg settings-toggle"
        "$mainMod, L, exec, noctalia msg session lock"
        "$mainMod, y, exec, discord"
        "$mainMod, e, exec, emacsclient --create-frame"
        "$mainMod, n, exec, doom +everywhere"
        "$mainMod, f, exec, nautilus"
        # Functional keybinds
        ",XF86AudioMicMute,exec,pamixer --default-source -t"
        ",XF86MonBrightnessDown,exec,light -U 20"
        ",XF86MonBrightnessUp,exec,light -A 20"
        ",XF86AudioMute,exec,pamixer -t"
        ",XF86AudioLowerVolume,exec,pamixer -d 10"
        ",XF86AudioRaiseVolume,exec,pamixer -i 10"
        ",XF86AudioPlay,exec,playerctl play-pause"
        ",XF86AudioPause,exec,playerctl play-pause"

        # to switch between windows in a floating workspace
        "SUPER,Tab,cyclenext,"
        "SUPER,Tab,bringactivetotop,"

        # Move focus with mainMod + arrow keys
        "$mainMod, left, movefocus, l"
        "$mainMod, right, movefocus, r"
        "$mainMod, up, movefocus, u"
        "$mainMod, down, movefocus, d"

        # Switch workspaces with mainMod + [0-5]
        "$mainMod, 1, workspace, 1"
        "$mainMod, 2, workspace, 2"
        "$mainMod, 3, workspace, 3"
        "$mainMod, 4, workspace, 4"
        "$mainMod, 5, workspace, 5"
        "$mainMod, 6, workspace, 6"

        # Move active window to a workspace with mainMod + SHIFT + [0-5]
        "$mainMod SHIFT, 1, movetoworkspace, 1"
        "$mainMod SHIFT, 2, movetoworkspace, 2"
        "$mainMod SHIFT, 3, movetoworkspace, 3"
        "$mainMod SHIFT, 4, movetoworkspace, 4"
        "$mainMod SHIFT, 5, movetoworkspace, 5"
        "$mainMod SHIFT, 6, movetoworkspace, 6"

        # Scroll through existing workspaces with mainMod + scroll
        "$mainMod, mouse_down, workspace, e+1"
        "$mainMod, mouse_up, workspace, e-1"
      ];
      # Move/resize windows with mainMod + LMB/RMB and dragging
      bindm = [
        "$mainMod, mouse:272, movewindow"
        "$mainMod, mouse:273, resizewindow"
      ];
    };
  };

}
