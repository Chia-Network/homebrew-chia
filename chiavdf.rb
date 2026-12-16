class Chiavdf < Formula
  desc "VDF client binaries for hardware and software"
  homepage "https://github.com/Chia-Network/chiavdf"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/Chia-Network/chiavdf/releases/download/1.2.6/chiavdf-darwin-arm64.zip"
    sha256 "255db535adc1622f3068378c648a1f5d8d00bb6754fd5d29edecc39855e176f2"
  else
    url "https://github.com/Chia-Network/chiavdf/releases/download/1.2.6/chiavdf-darwin-amd64.zip"
    sha256 "73bc7b77e64ef889906cbc83fe18a1d6e4b59396e9e6fb1d4fe4117e49d3b663"
  end

  # Bundled binaries are Developer ID signed (Team JVJ6QQB8PJ) with hardened runtime, so
  # library validation rejects any dylib Homebrew rewrites and ad-hoc re-signs. Every dylib ID
  # and load is @rpath or a system path and the only rpath is @loader_path, so with
  # preserve_rpath Homebrew modifies (and re-signs) nothing. Keep the release bundle that way.
  preserve_rpath

  def install
    prefix.install "bin", "libexec"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vdf_client --version")
    assert_match version.to_s, shell_output("#{bin}/hw_vdf_client --version")
    assert_match "Usage:", shell_output("#{bin}/vdf_client 2>&1", 1)
    assert_match "Usage:", shell_output("#{bin}/hw_vdf_client --bogus 2>&1", 1)
  end
end
