class Cas < Formula
  desc "Account switcher for Claude Code: limits at a glance, sessions that move"
  homepage "https://github.com/ironbee-ai/claude-account-switcher"
  url "https://github.com/ironbee-ai/claude-account-switcher/releases/download/v0.1.0/cas-0.1.0-macos-universal.tar.gz"
  sha256 "06b6bb291550a6c550ea9936915246f1e78956a2bbc895e5479615687e2784d5"
  license "MIT"

  depends_on :macos

  def install
    bin.install "cas", "cas-menubar"
  end

  def caveats
    <<~EOS
      To finish, run these two once:
        cas setup
        cas menubar on

      After an upgrade, run `cas menubar on` again so the menu bar app
      restarts on the new version.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cas --version")
  end
end
