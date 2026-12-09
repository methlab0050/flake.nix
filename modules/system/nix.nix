{...}: {
  nix.settings = {
    # Enable Nix experimental features
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Prebuilt devenv binaries
    extra-substituters = ["https://devenv.cachix.org"];
    extra-trusted-public-keys = [
      "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw="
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
