class Versatiles < Formula
	desc "A toolbox for converting, checking and serving map tiles in various formats."
	homepage "https://github.com/versatiles-org/versatiles-rs"
	version "5.18.1"
	license "MIT"

	on_arm do
		url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.18.1/versatiles-macos-aarch64.tar.gz"
		sha256 "c767023e37529a7981ed193c87046f869894a09d1afddd502e574cf446350f6b"
	end

	on_intel do
		url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.18.1/versatiles-macos-x86_64.tar.gz"
		sha256 "67dfeda838633e0904a115b94af2fb2efea403f929bd4b1338721a891317be23"
	end

	def install
		bin.install "versatiles"
	end
end
