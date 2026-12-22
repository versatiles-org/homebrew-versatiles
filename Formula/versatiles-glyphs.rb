class VersatilesGlyphs < Formula
  desc "Generate SDF glyphs from fonts for MapLibre"
  homepage "https://github.com/versatiles-org/versatiles-glyphs-rs"
  version "0.13.0"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-glyphs-rs/releases/download/v0.13.0/aarch64-apple-darwin.tar.gz"
      sha256 "00e09136c70769e4133640983cb7738d11b7f15868b46a4e59dddfbaa669bfab"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-glyphs-rs/releases/download/v0.13.0/x86_64-apple-darwin.tar.gz"
      sha256 "37b8c23380c7e0e50c84f3deb896cd81cf614c0f55bf502912559f0428a7de8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-glyphs-rs/releases/download/v0.13.0/aarch64-unknown-linux-musl.tar.gz"
      sha256 "b62b08e0f446e6ffecc7342c4188da71ac2b129973f754d029c6059731301a5e"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-glyphs-rs/releases/download/v0.13.0/x86_64-unknown-linux-musl.tar.gz"
      sha256 "89fece849289ef1b401bf6f6191f08eb5787125778ad58b5ce1b414748ec3862"
    end
  end

  def install
    bin.install "versatiles_glyphs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/versatiles_glyphs --version")
  end
end
