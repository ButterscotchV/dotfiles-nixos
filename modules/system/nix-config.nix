{ ... }:

{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  # nix.gc = {
  #   automatic = true;
  #   dates = "weekly";
  #   options = "--delete-older-than 7d";
  # };
  nix.optimise = {
    automatic = true;
    dates = [ "06:30" ];
  };
  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    # Sets NH_OS_FLAKE
    flake = "/home/butterscotch/dotfiles/";
  };
}
