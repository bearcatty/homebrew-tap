cask "sheetpeek" do
  version "1.2.1"
  sha256 "dfdf905e4f526e75b501e6e78543f1483b31739752306b7c94ebe44e12bbd754"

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
