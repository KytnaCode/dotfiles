(final: prev: {
  filen-desktop = prev.filen-desktop.override {
    electron = final.electron_44-bin.overrideAttrs (
      _: let
        version = "43.9.1";

        tags = {
          x86_64-linux = "linux-x64";
          armv7l-linux = "linux-armv7l";
          aarch64-linux = "linux-arm64";
          aarch64-darwin = "darwin-arm64";
        };
        tag = tags.${final.stdenv.hostPlatform.system};
      in {
        src = final.fetchurl {
          url = "https://github.com/electron/electron/releases/download/v${version}/electron-v${version}-${tag}.zip";
          hash = "sha256-5TPx5cVEQ1nxOgHQ9iKwPrNgXoFT/nXe7FKVEYQcWRs=";
        };
      }
    );
  };
})
