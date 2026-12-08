class Cas < Formula
  desc "Account switcher for Claude Code: limits at a glance, sessions that move"
  homepage "https://github.com/ironbee-ai/claude-account-switcher"
  url "https://github.com/ironbee-ai/claude-account-switcher/releases/download/v0.1.3/cas-0.1.3-macos-universal.tar.gz"
  sha256 "4543035b74b0172f9e34ce037e6050ec469d7e2e3dbee000c0e194400f5ea7ae"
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
