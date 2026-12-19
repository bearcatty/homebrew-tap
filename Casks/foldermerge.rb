cask "foldermerge" do
  version "1.2.0"
  sha256 "8241986af6f11d87ded95c83045d6dbcd2eaba3402f6b5118fced175244d8351"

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
