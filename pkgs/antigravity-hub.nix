{
  stdenv,
  antigravity-hub,
  fetchurl,
}:

let
  version = "2.43.1";
  buildId = "4643048328658944";

  urlMap = {
    x86_64-linux = "https://storage.googleapis.com/antigravity-public/antigravity-hub/${version}-${buildId}/linux-x64/Antigravity.tar.gz";
  };

  hashes = {
    x86_64-linux = "sha256-Ku1ZvFvoxQ32s7dQC6ebhz3M132AhgbofOVPGXHM5Eo=";
  };
in
antigravity-hub.overrideAttrs (old: {
  inherit version;
  src = fetchurl {
    url =
      urlMap.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
    hash =
      hashes.${stdenv.hostPlatform.system}
        or (throw "Missing hash for system: ${stdenv.hostPlatform.system}");
  };

  postInstall = (old.postInstall or "") + ''
    if [ ! -e "$out/share/antigravity/antigravity" ] && [ -e "$out/share/antigravity/antigravity-app" ]; then
      ln -s antigravity-app "$out/share/antigravity/antigravity"
    fi
  '';
})
