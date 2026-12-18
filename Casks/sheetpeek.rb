cask "sheetpeek" do
  version "1.1.1"
  sha256 "6bfff8c9f5f01e66bb77f37f456bbf87ccffa7010e2795c80861b175664b7a3c"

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
