class AgentSocketShell < Formula
  desc "Lets an AI agent run commands on your computer."
  homepage "https://teeny-app-store.app.teenyapp.com/app/agent-socket-shell"
  url "https://teeny-app-store.app.teenyapp.com/get/agent-socket-shell/terminal/b081d965-0e9a-41ea-baa9-5c297d934c92"
  version "0.2.1"
  sha256 "27b47f10058d7c18e95bb02c35444ed1d82538a227def02b22c4ca4028106039"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end
end
