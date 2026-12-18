cask "foldermerge" do
  version "1.0.1"
  sha256 "6ee07d682ee3272ec466224583d1fd5372b239bb4fb4891638a576cb5d207777"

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

  depends_on macos: :sonoma

  app "FolderMerge.app"

  zap trash: [
    "~/Library/Application Support/FolderMerge",
    "~/Library/Caches/com.foldermerge.app",
    "~/Library/Preferences/com.foldermerge.app.plist",
  ]
end
