{
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    inputs.self.modules.nixos-and-darwin.shared
  ];

  environment.systemPackages = with pkgs; [
    appcleaner
    coconutbattery
  ];

  homebrew.brews = [ "mas" ];
  homebrew.enable = true;
  homebrew.onActivation.cleanup = "zap";

  networking.applicationFirewall.allowSigned = true;
  networking.applicationFirewall.allowSignedApp = false;
  networking.applicationFirewall.enable = true;

  nixpkgs.hostPlatform = lib.mkDefault "aarch64-darwin";

  security.pam.services.sudo_local.touchIdAuth = true;

  system.defaults.CustomSystemPreferences = {
    "com.apple.Safari" = {
      AutoFillCreditCardData = false;
      AutoFillFromAddressBook = false;
      AutoFillMiscellaneousForms = false;
      AutoFillPasswords = false;
      AutoOpenSafeDownloads = false;
      SearchProviderIdentifier = "com.duckduckgo";
      ShowFullURLInSmartSearchField = true;
    };
    "com.apple.TextEdit" = {
      RichText = false;
    };
  };

  system.defaults.CustomUserPreferences.NSGlobalDomain.NSAllowContinuousSpellChecking = false;

  system.defaults.NSGlobalDomain."com.apple.swipescrolldirection" = false;
  system.defaults.NSGlobalDomain.NSAutomaticPeriodSubstitutionEnabled = false;
  system.defaults.NSGlobalDomain.NSAutomaticSpellingCorrectionEnabled = false;

  system.defaults.dock.autohide = true;
  system.defaults.dock.autohide-delay = 0.0;
  system.defaults.dock.mru-spaces = false;

  system.defaults.finder._FXSortFoldersFirst = true;
  system.defaults.finder._FXSortFoldersFirstOnDesktop = true;
  system.defaults.finder.FXDefaultSearchScope = "SCcf"; # Search current folder
  system.defaults.finder.FXPreferredViewStyle = "clmv"; # Column view
  system.defaults.finder.NewWindowTarget = "Home"; # Home directory

  system.defaults.trackpad.Clicking = true;
  system.defaults.trackpad.TrackpadThreeFingerDrag = true;

  system.primaryUser = "user";

  users.users.user = {
    home = "/Users/user";
    shell = pkgs.fish;
  };
}
