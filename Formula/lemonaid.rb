class Lemonaid < Formula
  desc "Capability-scoped local agent bridge for Lemonaid"
  homepage "https://github.com/raine/lemonaid-agent-bridge"
  version "0.1.3"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.3/lemonaid-darwin-arm64.tar.gz"
    sha256 "9194a486f7bae4bd8146cd92277e64533bb451f135adfe7f0ebcc13f0e58d099"
  end

  on_linux do
    url "https://github.com/raine/lemonaid-agent-bridge/releases/download/v0.1.3/lemonaid-linux-amd64.tar.gz"
    sha256 "c3987d5f813eeb446ea6b371fba3f8aafa9247a7f8835ba0ae12ccaacbe9011c"
  end

  def install
    bin.install "lemonaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lemonaid --version")
  end
end
