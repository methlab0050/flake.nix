{pkgs, ...}: {
  home.packages = with pkgs; [
    sherlock-launcher
  ];

  imports = [
    ./portal.nix
    ./theme.nix
    ./wayland.nix
  ];
}
