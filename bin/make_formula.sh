#!/usr/bin/env bash
#
# Regenerates Formula/versatiles.rb from the latest versatiles-rs release.
#
# Built like bin/make_formula_glyphs.sh: assets are looked up in the release and checksums come from
# the API's `digest` field, so nothing is downloaded.
#
# Linux gets the static musl builds, which run on any distribution Homebrew does, so there is no
# glibc version to get wrong.

set -euo pipefail
cd "$(dirname "$0")/.."

repo="versatiles-org/versatiles-rs"
api="https://api.github.com/repos/${repo}/releases/latest"

release=$(curl -sfL -H 'Accept: application/vnd.github+json' "$api")
tag=$(jq -r '.tag_name' <<<"$release")
[ -n "$tag" ] && [ "$tag" != "null" ] || { echo "no published release for $repo" >&2; exit 1; }
version="${tag#v}"

# Failing on a missing asset is the point: keeping the previous formula is better than publishing
# one with a missing platform or a stale checksum.
digest_of() {
	local sha
	sha=$(jq -r --arg n "$1" '.assets[] | select(.name == $n) | .digest | ltrimstr("sha256:")' <<<"$release")
	[ "${#sha}" -eq 64 ] || { echo "no usable sha256 for asset $1: ${sha:-none}" >&2; exit 1; }
	printf '%s' "$sha"
}

base="https://github.com/${repo}/releases/download/${tag}"
sha_mac_arm=$(digest_of "versatiles-macos-aarch64.tar.gz")
sha_mac_int=$(digest_of "versatiles-macos-x86_64.tar.gz")
sha_linux_arm=$(digest_of "versatiles-linux-musl-aarch64.tar.gz")
sha_linux_int=$(digest_of "versatiles-linux-musl-x86_64.tar.gz")

# The formula needs its explicit `version`: some Homebrew versions guess a wrong one from these asset
# names, such as "64" or "86.64" (4.6.20).
mkdir -p Formula
cat <<_EOT_ >Formula/versatiles.rb
class Versatiles < Formula
  desc "Toolbox for converting, checking and serving map tiles in various formats"
  homepage "https://github.com/${repo}"
  version "${version}"
  license "MIT"

  on_macos do
    on_arm do
      url "${base}/versatiles-macos-aarch64.tar.gz"
      sha256 "${sha_mac_arm}"
    end
    on_intel do
      url "${base}/versatiles-macos-x86_64.tar.gz"
      sha256 "${sha_mac_int}"
    end
  end

  on_linux do
    on_arm do
      url "${base}/versatiles-linux-musl-aarch64.tar.gz"
      sha256 "${sha_linux_arm}"
    end
    on_intel do
      url "${base}/versatiles-linux-musl-x86_64.tar.gz"
      sha256 "${sha_linux_int}"
    end
  end

  def install
    bin.install "versatiles"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/versatiles --version")
  end
end
_EOT_

echo "wrote Formula/versatiles.rb for ${version}"
