{
  pkgs,
  userName,
  ...
}:

{
  home.packages = (
    with pkgs;
    [
      mpc
      pamixer
    ]
  );

  services.mpd = {
    enable = true;
    musicDirectory = "/home/${userName}/Music";
    extraConfig = ''
      audio_output {
        type "pipewire"
        name "My PipeWire Output"
      }
    '';
  };
  programs.mpv.enable = true;
}
