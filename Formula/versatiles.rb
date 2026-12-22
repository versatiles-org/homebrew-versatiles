class Versatiles < Formula
  desc "Toolbox for converting, checking and serving map tiles in various formats"
  homepage "https://github.com/versatiles-org/versatiles-rs"
  version "5.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.19.0/versatiles-macos-aarch64.tar.gz"
      sha256 "f3bd437ccb51255965fd8675d4e746c82bba19db08ad80e884b8748f82186a93"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.19.0/versatiles-macos-x86_64.tar.gz"
      sha256 "33842f4c15431e867f094f634720aba9c37625f3a6e5a921b502e26f206e67f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.19.0/versatiles-linux-musl-aarch64.tar.gz"
      sha256 "e343695aad8aadc7a4d80b3d709dcf77ea79881d4e2fec7372ad854853ad114f"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.19.0/versatiles-linux-musl-x86_64.tar.gz"
      sha256 "84e54cc85f2eb405795ae3b048f67b3ed6bfcfba5f8bfb112d5d385de5407a03"
    end
  end

  def install
    bin.install "versatiles"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/versatiles --version")
  end
end
