class AgentSocketShell < Formula
  desc "Lets an AI agent run commands on your computer."
  homepage "https://teeny-app-store.app.teenyapp.com/app/agent-socket-shell"
  url "https://teeny-app-store.app.teenyapp.com/get/agent-socket-shell/terminal/5bb3426c-24c7-4221-a598-d5f7a09184c5"
  version "0.2.0"
  sha256 "07af77841291b3480df1db14d8cd790850934e60a6451b5375fb668214968900"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end
end
