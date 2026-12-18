cask "prefixlens" do
  version "1.1.0"
  sha256 "c7cdefadd6db049208e5928e51f6902da9760224578dfb5fbc714885393aa7e4"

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

  depends_on macos: ">= :sonoma"

  app "PrefixLens.app"

  zap trash: [
    "~/Library/Application Support/PrefixLens",
    "~/Library/Caches/com.prefixlens.mac.direct",
    "~/Library/Preferences/com.prefixlens.mac.direct.plist",
  ]
end
