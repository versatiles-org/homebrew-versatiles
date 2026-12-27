class Versatiles < Formula
  desc "Toolbox for converting, checking and serving map tiles in various formats"
  homepage "https://github.com/versatiles-org/versatiles-rs"
  version "5.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.21.0/versatiles-macos-aarch64.tar.gz"
      sha256 "1cb86d8faf0a8b1d2808aeaaa84cc90524ece4ed03504d45b53592ce56a9e339"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.21.0/versatiles-macos-x86_64.tar.gz"
      sha256 "8d4fe9e22eeed52cf0abf594cfa039aba5f2dd7bb023d06378ddb6ded95b7417"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.21.0/versatiles-linux-musl-aarch64.tar.gz"
      sha256 "157f3c11a9ac423d8381476d3a96f4797e7c05e3abac03e3c404c94bdc277187"
    end
    on_intel do
      url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.21.0/versatiles-linux-musl-x86_64.tar.gz"
      sha256 "947089135945b847e0b8f7f4177e0c234a7eb25a489241dacfd48a0d3f7765fa"
    end
  end

  def install
    bin.install "versatiles"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/versatiles --version")
  end
end
