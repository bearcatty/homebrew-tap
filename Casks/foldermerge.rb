cask "foldermerge" do
  version "1.2.1"
  sha256 "7cb85a39001b19969cc55d77aa3c6bb647b8b4d22ebc468e19dbf7d3040138bb"

  url "https://foldermerge.app/downloads/FolderMerge-#{version}.dmg"
  name "FolderMerge"
  desc "Offline Excel (.xlsx), CSV, TSV, and JSONL folder merger with schema aliasing"
  homepage "https://foldermerge.app/"

  livecheck do
    url "https://foldermerge.app/appcast.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "FolderMerge.app"

  zap trash: [
    "~/Library/Application Support/FolderMerge",
    "~/Library/Caches/com.foldermerge.app",
    "~/Library/Preferences/com.foldermerge.app.plist",
  ]
end
