{pkgs, ...}: {
  home.packages = with pkgs; [
    adwaita-icon-theme
    inter
    nerd-fonts.caskaydia-mono
  ];

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      sansSerif = ["Inter"];
      monospace = ["CaskaydiaMono NFM"];
    };
  };

  gtk = {
    enable = true;
    iconTheme = {
      name = "Colloid";
      package = pkgs.colloid-icon-theme;
    };
  };

  qt = {
    enable = true;
    style.name = "adwaita-dark";
    platformTheme.name = "gtk3"; # This set the QT_QPA_PLATFORMTHEME
  };
}
