cask "pastewash" do
  version "1.1.0"
  sha256 "9a6be035b73b215486ced521635175ea59ad2e1d921bc4c3c65d42fd2a969175"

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
