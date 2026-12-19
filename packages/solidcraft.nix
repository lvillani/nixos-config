{ pkgs, ... }:
let
  inherit (pkgs) lib stdenv;
  version = "0.68.0";
in
stdenv.mkDerivation {
  pname = "solidcraft";
  inherit version;

  src = pkgs.fetchurl {
    url = "https://github.com/tangency-labs/solidcraft/releases/download/v${version}/solidcraft-${version}-macos-aarch64.dmg";
    hash = "sha256-Wn9fFL67hif7A5dL72S6OdMIA4CzaaJR/rU3UNUPE6g=";
  };

  nativeBuildInputs = [
    pkgs.undmg
    pkgs.makeWrapper
  ];

  dontBuild = true;
  dontConfigure = true;
  dontStrip = true;

  unpackPhase = ''
    runHook preUnpack
    undmg "$src"
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/libexec" "$out/Applications/SolidCraft.app/Contents/MacOS" \
      "$out/Applications/SolidCraft.app/Contents/Resources" \
      "$out/bin" "$out/share/solidcraft"
    cp -R SolidCraft.app "$out/libexec/SolidCraft.app"
    install -m644 ${./solidcraft.sb} "$out/share/solidcraft/solidcraft.sb"

    app="$out/libexec/SolidCraft.app"
    wrapper_app="$out/Applications/SolidCraft.app"
    profile="$out/share/solidcraft/solidcraft.sb"
    sandbox_flags="-f $profile -D HOME=\"\$HOME\" -D APP=\"$app\""

    # Make the bundle in Applications a small launcher for Spotlight and
    # LaunchServices. It starts the sandboxed app in libexec.
    cp "$app/Contents/Info.plist" "$wrapper_app/Contents/Info.plist"
    cp "$app/Contents/PkgInfo" "$wrapper_app/Contents/PkgInfo"
    cp "$app/Contents/Resources/"*.icns "$app/Contents/Resources/Assets.car" \
      "$wrapper_app/Contents/Resources/"
    cp -R "$app/Contents/Resources/Licenses" "$wrapper_app/Contents/Resources/Licenses"

    makeWrapper /usr/bin/sandbox-exec "$wrapper_app/Contents/MacOS/SolidCraft" \
      --add-flags "$sandbox_flags \"$app/Contents/MacOS/SolidCraft\""
    makeWrapper /usr/bin/sandbox-exec "$out/bin/solidcraft" \
      --add-flags "$sandbox_flags \"$app/Contents/MacOS/SolidCraft\""
    makeWrapper /usr/bin/sandbox-exec "$out/bin/solidcraft-cli" \
      --add-flags "$sandbox_flags \"$app/Contents/MacOS/solidcraft-cli\""
    runHook postInstall
  '';

  meta = {
    description = "Rust-native parametric 3D CAD app";
    homepage = "https://github.com/tangency-labs/solidcraft";
    changelog = "https://github.com/tangency-labs/solidcraft/releases/tag/v${version}";
    license = with lib.licenses; [
      mit
      asl20
    ];
    mainProgram = "solidcraft";
    platforms = [ "aarch64-darwin" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
}
