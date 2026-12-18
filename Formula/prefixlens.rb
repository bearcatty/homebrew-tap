class Prefixlens < Formula
  desc "Zero-MITM LLM prompt cache debugger, Shadow Replay simulator, and CI gate"
  homepage "https://prefixlens.com"
  url "https://github.com/bearcatty/prefixlens/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "04ebf6bf239729a5d29facc24532c5ef0189d0608acfd691698b6893a2a62117"
  license "MIT"

  depends_on xcode: ["16.0", :build]
  depends_on macos: :sonoma

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "prefixlens"
    bin.install ".build/release/prefixlens"
  end

  test do
    assert_match "prefixlens #{version}", shell_output("#{bin}/prefixlens --version")
  end
end
