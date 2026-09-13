class Lemonaid < Formula
  desc "Capability-scoped local agent bridge for Lemonaid"
  homepage "https://github.com/raine/lemonaid-agent-bridge"
  version "0.1.4"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.4/lemonaid-darwin-arm64.tar.gz"
    sha256 "07cda9f77cfff6501c880142e913d47454c3a4c2cf9efa910c42fbc0f6ded1b8"
  end

  on_linux do
    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.4/lemonaid-linux-amd64.tar.gz"
    sha256 "2b406ef401f2764f4788ad32fefcc255c7604570f64e5e8c9a7614abaf87a138"
  end

  def install
    bin.install "lemonaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lemonaid --version")
  end
end
