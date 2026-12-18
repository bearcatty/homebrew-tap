cask "foldermerge" do
  version "1.0.0"
  sha256 "05396a94715d43e5fefb832f4006bd948816a594699a56fefa205d6b078e3ac4"

  url "https://foldermerge.app/downloads/FolderMerge-#{version}.dmg"
  name "FolderMerge"
  desc "Offline multi-CSV, TSV, and JSONL folder merger with schema aliasing"
  homepage "https://foldermerge.app/"

  livecheck do
    url "https://foldermerge.app/appcast.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "FolderMerge.app"

  zap trash: [
    "~/Library/Application Support/FolderMerge",
    "~/Library/Caches/com.foldermerge.app",
    "~/Library/Preferences/com.foldermerge.app.plist",
  ]
end
