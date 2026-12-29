class Versatiles < Formula
  desc "Toolbox for converting, checking and serving map tiles in various formats"
  homepage "https://github.com/versatiles-org/versatiles-rs"
  version "5.21.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.21.1/versatiles-macos-aarch64.tar.gz"
      sha256 "1b2b165d3576d97c005e8c1f0ee30136de4f9f83b0b4c059038310517acf115c"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.21.1/versatiles-macos-x86_64.tar.gz"
      sha256 "f6982834c9edd9a9d6849dda451417a198b3094b1567f587e01d31b480fdaf7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.21.1/versatiles-linux-musl-aarch64.tar.gz"
      sha256 "5b5f308a7613b86ca15b40d22a84e9709b89329570f505e216219fa87dc59aed"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.21.1/versatiles-linux-musl-x86_64.tar.gz"
      sha256 "f5e27b9452f3ef6a1659373deb2e8e1a8b279c3a39c6241a86a4acad0970bdc4"
    end
  end

  def install
    bin.install "versatiles"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/versatiles --version")
  end
end
