cask "prefixlens" do
  version "1.2.1"
  sha256 "ca670e8cd131f4e775168042d6fac14855cc775488d4639635e5e01ad5c13785"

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
