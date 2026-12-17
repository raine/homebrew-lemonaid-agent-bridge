class Lemonaid < Formula
  desc "Capability-scoped local agent bridge for Lemonaid"
  homepage "https://github.com/raine/lemonaid-agent-bridge"
  version "0.1.7"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.7/lemonaid-darwin-arm64.tar.gz"
    sha256 "24ce9899ff42beebe908e3d8a2a1806810b6c93f2c94e0f0337a37bb2e098420"
  end

  on_linux do
    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.7/lemonaid-linux-amd64.tar.gz"
    sha256 "554e46eec3126b340ff52bccfced8f66a9e26c9d7d0134555e9dd4631fd1415d"
  end

  def install
    bin.install "lemonaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lemonaid --version")
  end
end
