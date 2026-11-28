class Vade < Formula
  desc "Markdown knowledge base of the shell commands your coding agents run"
  homepage "https://github.com/BernardoGiordano/vade"
  url "https://github.com/BernardoGiordano/vade/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"

  uses_from_macos "sqlite"

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_equal "vade #{version}\n", shell_output("#{bin}/vade --version")

    token = "ghp_#{"a" * 36}"
    line = shell_output("#{bin}/vade sig 'GITHUB_TOKEN=#{token} git rebase --onto main HEAD~3'")
    assert_match "git:rebase:--onto", line
    refute_match token, line
  end
end
