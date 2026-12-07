{ inputs, ... }:
{
  nix.registry = {
    nixpkgs = {
      flake = inputs.nixpkgs;
    };
    nixpkgs-unstable = {
      flake = inputs.nixpkgs-unstable;
    };
    # Aliases to the above
    n = {
      to = {
        type = "indirect";
        id = "nixpkgs";
      };
    };
    nu = {
      to = {
        type = "indirect";
        id = "nixpkgs-unstable";
      };
    };
  };
}
