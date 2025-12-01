class Buddy < Formula
  desc "Friendly transport → agent → actions runner"
  homepage "https://github.com/joelklabo/buddy"
  url "https://github.com/joelklabo/buddy/archive/refs/heads/main.tar.gz"
  sha256 "b42642929eef08405f9e0fcd4daddeb9034bf91c6a49cd1d6c7f0ad2e2b91b7f"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "./cmd/runner"
  end

  test do
    system "#{bin}/buddy", "--version"
  end
end
