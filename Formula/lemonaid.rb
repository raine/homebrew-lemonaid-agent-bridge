class Lemonaid < Formula
  desc "Capability-scoped local agent bridge for Lemonaid"
  homepage "https://github.com/raine/lemonaid-agent-bridge"
  version "0.1.1"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.1/lemonaid-darwin-arm64.tar.gz"
    sha256 "72c8faa1df52cac78490c151301b2742bcc1322cad346ae4ffeca86feb9d1cd6"
  end

  on_linux do
    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.1/lemonaid-linux-amd64.tar.gz"
    sha256 "dab0b6355b32f14189851b1304b6312a0b77935d8c18f5f38e7a5453a0eeedc8"
  end

  def install
    bin.install "lemonaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lemonaid --version")
  end
end
