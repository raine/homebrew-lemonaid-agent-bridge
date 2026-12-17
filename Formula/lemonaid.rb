class Lemonaid < Formula
  desc "Capability-scoped local agent bridge for Lemonaid"
  homepage "https://github.com/raine/lemonaid-agent-bridge"
  version "0.1.6"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.6/lemonaid-darwin-arm64.tar.gz"
    sha256 "156e3d51672be385cd7a960320aba8c29cc1d5abd32c4a58bc9566124e506ed0"
  end

  on_linux do
    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.6/lemonaid-linux-amd64.tar.gz"
    sha256 "3296e6bb375620492f2f0d2d904f0a7358e311933ec234fe32448f045af5d4ed"
  end

  def install
    bin.install "lemonaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lemonaid --version")
  end
end
