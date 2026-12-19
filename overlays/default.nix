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

  solidcraft = import ../packages/solidcraft.nix { pkgs = final; };

  # The bundled Copilot runtime dlopen()s libssl.so.3 by soname, but it has no DT_NEEDED
  # entry and NixOS has no /usr/lib. Without this, Copilot fails with "no supported OS
  # OpenSSL runtime" and MCP servers cannot start. Upstream fix:
  # https://github.com/NixOS/nixpkgs/pull/591155
  vscode = prev.vscode.overrideAttrs (old: {
    postFixup =
      (old.postFixup or "")
      + prev.lib.optionalString prev.stdenv.hostPlatform.isLinux ''
        runtimeNode="$out/lib/vscode/resources/app/node_modules.asar.unpacked/@microsoft/copilot-sdk-linux-x64/prebuilds/linux-x64/runtime.node"
        if [ -e "$runtimeNode" ]; then
          patchelf --add-needed ${prev.lib.getLib prev.openssl}/lib/libssl.so.3 "$runtimeNode"
        fi
      '';
  });
}
