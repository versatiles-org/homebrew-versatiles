class Versatiles < Formula
	desc "A toolbox for converting, checking and serving map tiles in various formats."
	homepage "https://github.com/versatiles-org/versatiles-rs"
	version "5.17.0"
	license "MIT"

	on_arm do
		url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.17.0/versatiles-macos-aarch64.tar.gz"
		sha256 "7a57963226a11de6601910c7fb27a6d79ef944c95d593eb496bd275792fbb38f"
	end

	on_intel do
		url "https://github.com/versatiles-org/versatiles-rs/releases/download/v5.17.0/versatiles-macos-x86_64.tar.gz"
		sha256 "e0266375e2c0a64e53766b71f6f829bf159b38be7f492e25208ebcc509219653"
	end

	def install
		bin.install "versatiles"
	end
end
