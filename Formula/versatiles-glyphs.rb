class VersatilesGlyphs < Formula
  desc "Generate SDF glyphs from fonts for MapLibre"
  homepage "https://github.com/versatiles-org/versatiles-glyphs-rs"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-glyphs-rs/releases/download/v0.12.0/aarch64-apple-darwin.tar.gz"
      sha256 "2405df1b23f40ae193888a031d8c87287993c34ace32a172610469225d84d464"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-glyphs-rs/releases/download/v0.12.0/x86_64-apple-darwin.tar.gz"
      sha256 "b8258eda48a3029d5e81747cf673c22eb1b55ef90901c172e9d11d48095c93ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-glyphs-rs/releases/download/v0.12.0/aarch64-unknown-linux-musl.tar.gz"
      sha256 "e499722575518337b7629a02dc26422e66a316bedb691812d82afb6b3e61a39b"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-glyphs-rs/releases/download/v0.12.0/x86_64-unknown-linux-musl.tar.gz"
      sha256 "a229da7252f04684b1379c64ced0d75fdfe0bbce4e105f67c7d96ef890ce373d"
    end
  end

  def install
    bin.install "versatiles_glyphs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/versatiles_glyphs --version")
  end
end
