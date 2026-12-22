cask "prefixlens" do
  version "1.2.2"
  sha256 "e0b04f225013482757a1d66b5e5a32094c9f3ee5ad04b869b930e118070611ff"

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
