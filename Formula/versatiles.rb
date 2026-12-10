class Versatiles < Formula
	desc "A toolbox for converting, checking and serving map tiles in various formats."
	homepage "https://github.com/versatiles-org/versatiles-rs"
	version "5.17.1"
	license "MIT"

	on_arm do
		url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.17.1/versatiles-macos-aarch64.tar.gz"
		sha256 "ce743f2fd7acd04af6471eef1281ac13e3a8364620ce88c6ab293650346c3f55"
	end

	on_intel do
		url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.17.1/versatiles-macos-x86_64.tar.gz"
		sha256 "70ec5e7bf29ca495819f1c3045af2462fab233b1402457c5f073bce378e8de4a"
	end

	def install
		bin.install "versatiles"
	end
end
