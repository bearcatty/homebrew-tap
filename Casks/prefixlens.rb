cask "prefixlens" do
  version "1.1.1"
  sha256 "f7024f8c420e4c2029d62c69043c858afbbeddb5d1eb30ff3cf2cbb5f5aead61"

  url "https://prefixlens.com/downloads/PrefixLens-#{version}.dmg"
  name "PrefixLens"
  desc "Zero-MITM LLM prompt cache debugger, prefix diff viewer, and cost ledger"
  homepage "https://prefixlens.com/"

  livecheck do
    url "https://prefixlens.com/appcast.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "PrefixLens.app"

  zap trash: [
    "~/Library/Application Support/PrefixLens",
    "~/Library/Caches/com.prefixlens.mac.direct",
    "~/Library/Preferences/com.prefixlens.mac.direct.plist",
  ]
end
