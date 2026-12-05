class VersatilesGlyphs < Formula
  desc "Generate SDF glyphs from fonts for MapLibre"
  homepage "https://github.com/versatiles-org/versatiles-glyphs-rs"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-glyphs-rs/releases/download/v0.11.0/aarch64-apple-darwin.tar.gz"
      sha256 "b17131bb2bad43a1a0790e95fbaab44077e26d26bb3a145d159d7441fdec8c08"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-glyphs-rs/releases/download/v0.11.0/x86_64-apple-darwin.tar.gz"
      sha256 "32b81109e42d8223c0e74377bc4d5216cffa5e2f7b07068d7282576ef1e78668"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-glyphs-rs/releases/download/v0.11.0/aarch64-unknown-linux-musl.tar.gz"
      sha256 "dad2b363c71e40149165fbb99d5c9bcc3f1262fae85e77679820b15194c1406a"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-glyphs-rs/releases/download/v0.11.0/x86_64-unknown-linux-musl.tar.gz"
      sha256 "0cea280963fce0940b9841e96aad3bd940142cda604915780f24069df6cdc7b0"
    end
  end

  def install
    bin.install "versatiles_glyphs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/versatiles_glyphs --version")
  end
end
