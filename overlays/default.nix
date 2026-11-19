{ inputs }:
final: prev:
let
  system = prev.stdenv.hostPlatform.system;
in
{
  unstable = import inputs.nixpkgs-unstable {
    inherit system;
    inherit (prev) config;
  };

  pi-coding-agent = final.unstable.pi-coding-agent;

  vscode = final.unstable.vscode;
}
