class Buddy < Formula
  desc "Friendly transport → agent → actions runner"
  homepage "https://github.com/joelklabo/buddy"
  url "https://github.com/joelklabo/buddy/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "599934a7bc7e048635119d01493b5c247e8cf1fbab1096c6a622b2c1a9223a43"
  version "0.3.0"
  head "https://github.com/joelklabo/buddy.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "./cmd/runner"
  end

  test do
    system "#{bin}/buddy", "--version"
  end
end
