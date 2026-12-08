class Cas < Formula
  desc "Account switcher for Claude Code: limits at a glance, sessions that move"
  homepage "https://github.com/ironbee-ai/claude-account-switcher"
  url "https://github.com/ironbee-ai/claude-account-switcher/releases/download/v0.1.4/cas-0.1.4-macos-universal.tar.gz"
  sha256 "ef014a902c3330d1faa37676954427042f95de117f8463e7b32b04e4fe3725c0"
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
