cask "pastewash" do
  version "1.0.2"
  sha256 "5d7c29b8e74bbfde28908564ea3ea4ed4579065da37e0864714f6e900aaa4948"

  url "https://pastewash.app/downloads/PasteWash-#{version}.dmg"
  name "PasteWash"
  desc "Menu bar clipboard sanitizer for AI markdown and tracking params"
  homepage "https://pastewash.app/"

  livecheck do
    url "https://pastewash.app/appcast.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "PasteWash.app"

  zap trash: [
    "~/Library/Application Support/PasteWash",
    "~/Library/Caches/com.pastewash.mac",
    "~/Library/Preferences/com.pastewash.mac.plist",
  ]
end
