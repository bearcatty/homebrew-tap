cask "sheetpeek" do
  version "1.2.2"
  sha256 "de715777643544a47b1d895c0884fdc277264cebfdd57fdc2ba7d65c404496f9"

  url "https://sheetpeek.app/downloads/SheetPeek-#{version}.dmg"
  name "SheetPeek"
  desc "Offline 100K-row CSV, TSV, and JSONL viewer with local SQL and diff"
  homepage "https://sheetpeek.app/"

  livecheck do
    url "https://sheetpeek.app/appcast.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "SheetPeek.app"

  zap trash: [
    "~/Library/Application Support/SheetPeek",
    "~/Library/Caches/com.sheetpeek.mac",
    "~/Library/Preferences/com.sheetpeek.mac.plist",
  ]
end
