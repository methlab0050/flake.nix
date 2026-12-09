{
  inputs,
  pkgs,
  ...
}: {
  # Use the flake's own package (not the overlay) so it matches devenv.cachix.org
  home.packages = [
    inputs.devenv.packages.${pkgs.stdenv.hostPlatform.system}.devenv
  ];

  programs.direnv.enable = true;
}
