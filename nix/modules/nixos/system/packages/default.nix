{
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    libevdev
    wget
    curl
    neovim
    git
    ripgrep
    go
    gcc
  ];

  services.pcscd.enable = true;
  hardware.keyboard.zsa.enable = true;
}
