class Chiavdf < Formula
  desc "VDF client binaries for hardware and software"
  homepage "https://github.com/Chia-Network/chiavdf"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/Chia-Network/chiavdf/releases/download/1.2.7/chiavdf-darwin-arm64.zip"
    sha256 "dd2089aebe13dd1f87f019cbaee608c5ade235903a2b78ce6b69c3110b4b0fa2"
  else
    url "https://github.com/Chia-Network/chiavdf/releases/download/1.2.7/chiavdf-darwin-amd64.zip"
    sha256 "aecbdd309705a5c3fd906e1303a2c39d22f82258790d76782df795b8e6bea8fa"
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
