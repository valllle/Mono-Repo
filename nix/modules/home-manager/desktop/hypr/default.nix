{
  config,
  lib,
  pkgs,
  userName,
  nonProd,
  ...
}:

let
  mainMod = "SUPER";

  cursorTheme =
    if nonProd then "catppuccin-macchiato-pink-cursors" else "catppuccin-macchiato-blue-cursors";
in
{
  home.packages =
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
    ];

  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = true;
    configType = "lua";

    settings = {
      # Monitor
      monitor = [
        {
          output = "";
          mode = "preferred";
          position = "auto";
          scale = "auto";
        }
      ];

      # Input
      config = {
        input = {
          kb_layout = "de";
        };

        general = {
          gaps_in = 0;
          gaps_out = 0;
          border_size = 2;
          col = {
            active_border = {
              colors = [
                "rgba(8aadf4cc)"
                "rgba(8aadf4cc)"
              ];
              angle = 45;
            };
            inactive_border = "rgba(181926ff)";
          };

          layout = "master";
        };

        decoration = {
          rounding = 0;
        };

        animations = {
          enabled = false;
        };
      };
    };

    extraConfig = ''
      -- Variables
      local mainMod = "${mainMod}"

      -- Startup
      hl.on("hyprland.start", function()
          hl.exec_cmd("noctalia")
          hl.exec_cmd("hyprctl setcursor ${cursorTheme} 24")
      end)

      -- Application shortcuts
      hl.bind(mainMod .. " + RETURN",
          hl.dsp.exec_cmd("ghostty"))

      hl.bind(mainMod .. " + X",
          hl.dsp.exec_cmd("brave"))

      hl.bind(mainMod .. " + Y",
          hl.dsp.exec_cmd("discord"))

      hl.bind(mainMod .. " + E",
          hl.dsp.exec_cmd("emacsclient --create-frame"))

      hl.bind(mainMod .. " + N",
          hl.dsp.exec_cmd("doom +everywhere"))

      hl.bind(mainMod .. " + F",
          hl.dsp.exec_cmd("nautilus"))

      -- Window management
      hl.bind(mainMod .. " + Q",
          hl.dsp.window.close())

      hl.bind(mainMod .. " + SHIFT + Q",
          hl.dsp.exit())

      hl.bind(mainMod .. " + G",
          hl.dsp.window.fullscreen({ action = "toggle" }))

      -- Noctalia
      hl.bind(mainMod .. " + V",
          hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))

      hl.bind(mainMod .. " + W",
          hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))

      hl.bind(mainMod .. " + S",
          hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"))

      hl.bind(mainMod .. " + SHIFT + S",
          hl.dsp.exec_cmd("noctalia msg screenshot-region --annotate"))

      hl.bind(mainMod .. " + COMMA",
          hl.dsp.exec_cmd("noctalia msg settings-toggle"))

      hl.bind(mainMod .. " + L",
          hl.dsp.exec_cmd("noctalia msg session lock"))

      -- Floating workspace window cycling
      hl.bind(mainMod .. " + TAB", function()
          hl.dispatch(hl.dsp.window.cycle_next())
          hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
      end)

      -- Focus navigation
      hl.bind(mainMod .. " + LEFT",
          hl.dsp.focus({ direction = "left" }))

      hl.bind(mainMod .. " + RIGHT",
          hl.dsp.focus({ direction = "right" }))

      hl.bind(mainMod .. " + UP",
          hl.dsp.focus({ direction = "up" }))

      hl.bind(mainMod .. " + DOWN",
          hl.dsp.focus({ direction = "down" }))

      -- Workspace switching
      for i = 1, 6 do
          local workspace = i

          hl.bind(mainMod .. " + " .. i,
              hl.dsp.focus({ workspace = workspace }))

          hl.bind(mainMod .. " + SHIFT + " .. i,
              hl.dsp.window.move({ workspace = workspace }))
      end

      -- Scroll through workspaces
      hl.bind(mainMod .. " + mouse_down",
          hl.dsp.focus({ workspace = "e+1" }),
          { mouse = true })

      hl.bind(mainMod .. " + mouse_up",
          hl.dsp.focus({ workspace = "e-1" }),
          { mouse = true })

      -- Mouse window management
      hl.bind(mainMod .. " + mouse:272",
          hl.dsp.window.drag(),
          { mouse = true })

      hl.bind(mainMod .. " + mouse:273",
          hl.dsp.window.resize(),
          { mouse = true })
    '';
  };
}
