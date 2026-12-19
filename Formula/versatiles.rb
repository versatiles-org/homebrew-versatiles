class Versatiles < Formula
	desc "A toolbox for converting, checking and serving map tiles in various formats."
	homepage "https://github.com/versatiles-org/versatiles-rs"
	version "5.19.0"
	license "MIT"

	on_arm do
		url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.19.0/versatiles-macos-aarch64.tar.gz"
		sha256 "f3bd437ccb51255965fd8675d4e746c82bba19db08ad80e884b8748f82186a93"
	end

	on_intel do
		url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.19.0/versatiles-macos-x86_64.tar.gz"
		sha256 "33842f4c15431e867f094f634720aba9c37625f3a6e5a921b502e26f206e67f5"
	end

	def install
		bin.install "versatiles"
	end
end
