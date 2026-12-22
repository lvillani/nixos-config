{ inputs, pkgs, ... }:
{
  imports = [ inputs.self.nixosModules.base ];

  i18n.extraLocaleSettings.LC_ADDRESS = "it_IT.UTF-8";
  i18n.extraLocaleSettings.LC_IDENTIFICATION = "it_IT.UTF-8";
  i18n.extraLocaleSettings.LC_MEASUREMENT = "it_IT.UTF-8";
  i18n.extraLocaleSettings.LC_MONETARY = "it_IT.UTF-8";
  i18n.extraLocaleSettings.LC_NAME = "it_IT.UTF-8";
  i18n.extraLocaleSettings.LC_NUMERIC = "it_IT.UTF-8";
  i18n.extraLocaleSettings.LC_PAPER = "it_IT.UTF-8";
  i18n.extraLocaleSettings.LC_TELEPHONE = "it_IT.UTF-8";
  i18n.extraLocaleSettings.LC_TIME = "it_IT.UTF-8";

  networking.networkmanager.enable = true;

  services.desktopManager.gnome.enable = true;

  services.displayManager.gdm.enable = true;

  services.displayManager.autoLogin.enable = true;
  services.displayManager.autoLogin.user = "user";

  # Keep GNOME Shell only, without the application suites.
  services.gnome.core-apps.enable = false;
  services.gnome.core-developer-tools.enable = false;
  services.gnome.games.enable = false;
  environment.gnome.excludePackages = with pkgs; [
    gnome-tour
    gnome-user-docs
  ];

  # Re-add selected GNOME apps, because core-apps is disabled.
  environment.systemPackages = with pkgs; [
    gnome-calculator
    gnome-characters
    gnome-console
    gnome-disk-utility
    loupe # Image viewer
    nautilus # File manager
    papers # Document viewer
  ];

  services.pipewire.alsa.enable = true;
  services.pipewire.enable = true;
  services.pipewire.pulse.enable = true;

  users.users.user.extraGroups = [ "networkmanager" ];
}
