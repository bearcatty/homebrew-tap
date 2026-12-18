cask "sheetpeek" do
  version "1.1.0"
  sha256 "b571746f83618ebbc8c60031c4f9615fa5540cc07b34a734a7609acf7bebabc7"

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

  depends_on macos: ">= :sonoma"

  app "SheetPeek.app"

  zap trash: [
    "~/Library/Application Support/SheetPeek",
    "~/Library/Caches/com.sheetpeek.mac",
    "~/Library/Preferences/com.sheetpeek.mac.plist",
  ]
end
