class Aibox < Formula
  desc "Persistent Docker sandboxes for Claude Code"
  homepage "https://github.com/blitzdotdev/aibox"
  url "https://github.com/blitzdotdev/aibox/archive/refs/tags/v0.6.0.tar.gz"
  sha256 ""
  license "MIT"

  depends_on "docker" => :recommended

  def install
    # Stamp ONLY the assignment. The script has two more __CLI_VERSION__
    # occurrences that are runtime dev-build sentinels; replacing those too
    # makes every install identify as "dev" (wrong image tag, no updates).
    inreplace "bin/aibox", 'CLI_VERSION="__CLI_VERSION__"', "CLI_VERSION=\"#{version}\""
    bin.install "bin/aibox"
  end

  test do
    assert_match "aibox", shell_output("#{bin}/aibox help")
  end
end
