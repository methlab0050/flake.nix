{
  pkgs,
  inputs,
  system,
  ...
}: {
  home.packages = with pkgs; [
    swaybg
    adwaita-icon-theme
    adwaita-fonts
    swayidle
    sherlock-launcher
    inputs.quickshell.packages.${system}.default

    # GNOME apps, installed explicitly so xross doesn't rely on the GNOME session
    nautilus
    loupe
    showtime
    decibels
    gnome-text-editor
    file-roller
    seahorse # GUI for gnome-keyring
  ];

  # Portals: GNOME's backend first, GTK's as the fallback, gnome-keyring for secrets.
  # Note: this points NIX_XDG_DESKTOP_PORTAL_DIR at the home profile for every
  # session, so all three backends are listed here (GNOME needs them too).
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
      gnome-keyring
    ];
    # Written to ~/.config/xdg-desktop-portal/xross-portals.conf
    config.xross = {
      default = ["gnome" "gtk"];
      "org.freedesktop.impl.portal.Secret" = ["gnome-keyring"];
    };
  };

  # Default fonts, matching GNOME's (Adwaita has no serif, so that stays DejaVu)
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      sansSerif = ["Adwaita Sans"];
      monospace = ["Adwaita Mono"];
    };
  };

  # Default apps for the xross session only (XDG_CURRENT_DESKTOP=xross);
  # types not listed here fall back to ~/.config/mimeapps.list
  home.file.".config/xross-mimeapps.list".source = ./xross-mimeapps.list;
}
