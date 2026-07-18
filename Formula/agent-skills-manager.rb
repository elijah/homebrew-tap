class AgentSkillsManager < Formula
  desc "Manage all your AI agent skills from a single dashboard"
  homepage "https://github.com/umutbozdag/agent-skills-manager"
  url "https://github.com/umutbozdag/agent-skills-manager/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3aa0ad01b1afd986642fc83985cd0d2da8efc11790aacaa8bbb240c7f05fc6f6"
  license "MIT"
  head "https://github.com/umutbozdag/agent-skills-manager.git", branch: "main"

  depends_on "node@20"

  def install
    system "npm", "install", *std_npm_args
    system "npm", "run", "build"

    libexec.install Dir["*"]
    (bin/"agent-skills-manager").write <<~EOS
      #!/bin/bash
      export NODE_ENV=production
      exec #{Formula["node@20"].opt_bin}/node #{libexec}/node_modules/next/dist/bin/next start #{libexec} "$@"
    EOS
  end

  def caveats
    <<~EOS
      To start the Agent Skills Manager dashboard:
        agent-skills-manager

      This will start the server on http://localhost:3000
    EOS
  end

  test do
    assert_match "Agent Skills Manager", shell_output("#{bin}/agent-skills-manager --help 2>&1", 0)
  end
end