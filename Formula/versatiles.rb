class Versatiles < Formula
	desc "A toolbox for converting, checking and serving map tiles in various formats."
	homepage "https://github.com/versatiles-org/versatiles-rs"
	version ""
	license "MIT"

	on_arm do
		url "https://github.com/versatiles-org/versatiles-rs/releases/download//versatiles-macos-aarch64.tar.gz"
		sha256 "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
	end

	on_intel do
		url "https://github.com/versatiles-org/versatiles-rs/releases/download//versatiles-macos-x86_64.tar.gz"
		sha256 "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
	end

	def install
		bin.install "versatiles"
	end
end
