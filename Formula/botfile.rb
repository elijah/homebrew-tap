# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://docs.brew.sh/rubydoc/Formula
# PLEASE REMOVE ALL GENERATED COMMENTS BEFORE SUBMITTING YOUR PULL REQUEST!
class Botfile < Formula
  desc "Botfile manages AI agent skills and instructions via symlinks"
  homepage "https://botfile.org"
  license "Apache-2.0"
  head "https://codeberg.org/botfile/botfile"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/botfile"
  end

  test do
    system bin/"botfile", "plan"
  end
end
