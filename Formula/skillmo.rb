class Skillmo < Formula
  desc "Node.js CLI tool for managing writing skills with AI agent integration"
  homepage "https://github.com/jonzarecki/skillmo"
  url "https://github.com/jonzarecki/skillmo/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "d5558cd419c8d46bdc958064cb97f963d1ea793866414c025906ec15033512ed"
  license "MIT"
  head "https://github.com/jonzarecki/skillmo.git", branch: "main"

  depends_on "node@20"

  def install
    system "npm", "install", *std_npm_args
    system "npm", "run", "build"

    libexec.install Dir["**/*"]
    
    (bin/"skillmo").write <<~EOS
      #!/bin/bash
      export NODE_ENV=production
      exec #{Formula["node@20"].opt_bin}/node #{libexec}/node_modules/.bin/skillmo "$@"
    EOS
  end

  test do
    assert_match "skillmo v0.3.0", shell_output("#{bin}/skillmo --version 2>&1", 0)
  end
end