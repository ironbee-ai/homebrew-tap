class Cas < Formula
  desc "Account switcher for Claude Code: limits at a glance, sessions that move"
  homepage "https://github.com/ironbee-ai/claude-account-switcher"
  url "https://github.com/ironbee-ai/claude-account-switcher/releases/download/v0.1.5/cas-0.1.5-macos-universal.tar.gz"
  sha256 "7fb7733480355030348ca358e3198f687e1ddae8202968e8d02c988354b4e2be"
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
