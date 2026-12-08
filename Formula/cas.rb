class Cas < Formula
  desc "Account switcher for Claude Code: limits at a glance, sessions that move"
  homepage "https://github.com/ironbee-ai/claude-account-switcher"
  url "https://github.com/ironbee-ai/claude-account-switcher/releases/download/v0.1.2/cas-0.1.2-macos-universal.tar.gz"
  sha256 "ac67aa991ce9ec0e14af2526360e78c36e3a921258245831b5cb56ce84dbdfa0"
  license "MIT"

  depends_on :macos

  def install
    bin.install "cas", "cas-menubar"
  end

  def caveats
    <<~EOS
      To finish, run this once:
        cas

      A window opens. Click Set Up, and the menu bar icon appears.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cas --version")
  end
end
