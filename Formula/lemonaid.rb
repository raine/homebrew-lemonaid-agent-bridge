class Lemonaid < Formula
  desc "Capability-scoped local agent bridge for Lemonaid"
  homepage "https://github.com/raine/lemonaid-agent-bridge"
  version "0.1.0"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.0/lemonaid-darwin-arm64.tar.gz"
    sha256 "123e82a47f0f5a02bf61575064a4d9f44af9b9680556bc742bce76523e500914"
  end

  on_linux do
    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.0/lemonaid-linux-amd64.tar.gz"
    sha256 "e171e7588850b0fc76517b7b268191d5e84a33e1a9c6de7eb1f0753bc8f5f480"
  end

  def install
    bin.install "lemonaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lemonaid --version")
  end
end
