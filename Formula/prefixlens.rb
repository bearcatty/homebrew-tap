class Prefixlens < Formula
  desc "Zero-MITM LLM prompt cache debugger, Shadow Replay simulator, and CI gate"
  homepage "https://prefixlens.com"
  url "https://github.com/bearcatty/prefixlens/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "6fb017b4decff86d734f5c43588ab7a6d60692f63cfeb4fec8ad19d2417dcd8a"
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
