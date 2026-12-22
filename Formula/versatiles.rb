class Versatiles < Formula
  desc "Toolbox for converting, checking and serving map tiles in various formats"
  homepage "https://github.com/versatiles-org/versatiles-rs"
  version "5.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.20.0/versatiles-macos-aarch64.tar.gz"
      sha256 "360ea4fde6636700fc30ed65f2a1e21bb92bb04d266552b51d22b6328c23d911"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.20.0/versatiles-macos-x86_64.tar.gz"
      sha256 "f285a1009e655f0c398c4d26d448ff89c4c28a73c38d7a5bed0307b1024d1b21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.20.0/versatiles-linux-musl-aarch64.tar.gz"
      sha256 "bbeba72e4967dc5dc1413c9a33dabd03c7e5c526908c0a09a1be4cf0b585261d"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.20.0/versatiles-linux-musl-x86_64.tar.gz"
      sha256 "b36212cef245d926e9d01fec7faed78319baa2694408b3e967ce5d361af446fb"
    end
  end

  def install
    bin.install "versatiles"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/versatiles --version")
  end
end
