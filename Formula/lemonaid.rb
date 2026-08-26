class Lemonaid < Formula
  desc "Capability-scoped local agent bridge for Lemonaid"
  homepage "https://github.com/raine/lemonaid-agent-bridge"
  version "0.1.2"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.2/lemonaid-darwin-arm64.tar.gz"
    sha256 "a1e7ec5dbd1b38f3ed406ffc9ca62f95b0e1be2d7a2b1bb664e5f583822a12c5"
  end

  on_linux do
    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.2/lemonaid-linux-amd64.tar.gz"
    sha256 "f291744109c938f93703985149ea94fd28bd0dde9a8ec15f0aed81a7c41f0042"
  end

  def install
    bin.install "lemonaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lemonaid --version")
  end
end
