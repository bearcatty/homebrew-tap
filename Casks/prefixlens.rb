cask "prefixlens" do
  version "1.2.4"
  sha256 "4b63e15cd7a97e9d5b9f29739de629b51f15fd64c992cc28d012116295be9711"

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
