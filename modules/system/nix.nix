{...}: {
  nix.settings = {
    # Enable Nix experimental features
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Tack has its own cache
    extra-substituters = ["https://cache.manic.systems"];
    extra-trusted-public-keys = [
      "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
    ];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Enable nh helper
  programs.nh.enable = true;

  # Enable tack
  programs.tack.enable = true;

  # Enable nix-ld to run prebuilt binaries
  programs.nix-ld.enable = true;
  # programs.nix-ld.libraries = with pkgs; [
  # ];

  # Enable other distro-independent binary providers
  services.flatpak.enable = true;
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
}
