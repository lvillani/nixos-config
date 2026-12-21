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

  # Pin headless server to 2.1.28. Upstream nixpkgs ships 2.1.25.
  # The factorio package selects its tarball from a `versions` table;
  # override only the headless/stable entries, both platforms.
  factorio-headless = prev.factorio-headless.override {
    versions = {
      x86_64-linux.headless.stable = {
        name = "factorio_headless_x64-2.1.28.tar.xz";
        version = "2.1.28";
        tarDirectory = "x64";
        url = "https://factorio.com/get-download/2.1.28/headless/linux64";
        sha256 = "5f207455970c4cfb9eee40c258c08122c7544a2b1f2bcf9d02bb94d901c33cbb";
        needsAuth = false;
      };
      aarch64-linux.headless.stable = {
        name = "factorio_headless_arm64-2.1.28.tar.xz";
        version = "2.1.28";
        tarDirectory = "arm64";
        url = "https://factorio.com/get-download/2.1.28/headless/linux-arm64";
        sha256 = "6bae145cd0b43396a913be4c62f8e0d6b5a9a15fc4b90f169c76f962e5840fab";
        needsAuth = false;
      };
    };
  };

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
