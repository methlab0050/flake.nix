{inputs, ...}: {
  imports = [
    inputs.wsf.nixosModules.default
    inputs.xross.nixosModules.default
  ];
  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = ["*"];
        settings = {
          main = {
            capslock = "layer(control)";
          };
        };
      };
    };
  };

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  programs.wsf.enable = true;
  programs.xross.enable = true;

  # /etc/pam.d/quickshell, for quickshell's lock screen
  security.pam.services.quickshell = {};

  # gcr-ssh-agent only tells the systemd user manager about its socket; GNOME
  # imports that, TTY logins and other compositors don't.
  # environment.extraInit = ''
  #   if [ -z "$SSH_AUTH_SOCK" ] && [ -n "$XDG_RUNTIME_DIR" ]; then
  #     export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
  #   fi
  # '';
}
