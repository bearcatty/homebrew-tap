cask "sheetpeek" do
  version "1.2.3"
  sha256 "ba896540d7e7991056b33e903630fb92f412ed9d6438dccdbbcb0e1a6ade1505"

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
