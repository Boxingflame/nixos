{ lib, ... }:

{
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 3d";
  };

  nixpkgs = {
    config = {
      allowUnfree = true;
      problems.handlers = {
        "gtk+".broken = "warn";
      };
    };
    hostPlatform = lib.mkDefault "x86_64-linux";
  };
}