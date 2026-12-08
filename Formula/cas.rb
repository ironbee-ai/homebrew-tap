class Cas < Formula
  desc "Account switcher for Claude Code: limits at a glance, sessions that move"
  homepage "https://github.com/ironbee-ai/claude-account-switcher"
  url "https://github.com/ironbee-ai/claude-account-switcher/releases/download/v0.1.1/cas-0.1.1-macos-universal.tar.gz"
  sha256 "c7ab79b3fc620c2d87ad208e936e60973996f53b340dad6acd5784af40d0ed24"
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
