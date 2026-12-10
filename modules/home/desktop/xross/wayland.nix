{
  pkgs,
  inputs,
  ...
}: let
  slurp = pkgs.slurp.overrideAttrs (old: {
    version = let
      d = inputs.slurp.lastModifiedDate;
    in "1.5.0-unstable-${pkgs.lib.substring 0 4 d}-${pkgs.lib.substring 4 2 d}-${pkgs.lib.substring 6 2 d}";
    src = inputs.slurp;
    meta =
      old.meta
      // {
        description = "Select a region in a Wayland compositor (methlab0050 fork)";
        homepage = "https://github.com/methlab0050/slurp";
      };
  });
in {
  home.packages = with pkgs; [
    inputs.quickshell.packages.${system}.default
    swaybg

    brightnessctl
    # wireplumber

    swayidle
    wl-clipboard
    inputs.wl-copyfile.packages.${system}.default
    grim
    slurp
  ];
}
