cask "foldermerge" do
  version "1.1.0"
  sha256 "712d20fc654ecd73f45f8757a2b822756c5a952b84910e1fd3e58225488cbb36"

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
