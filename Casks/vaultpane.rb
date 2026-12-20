cask "vaultpane" do
  version "1.1.1"
  sha256 "a9f6f9b3d54e7d85e0b89888a6db6fdad482992de12baceb5894fdfe9e7b4f80"

  url "https://vaultpane.app/downloads/VaultPane-#{version}.dmg"
  name "VaultPane"
  desc "Native dual-pane S3, Cloudflare R2, Backblaze B2, and MinIO client"
  homepage "https://vaultpane.app/"

  livecheck do
    url "https://vaultpane.app/appcast.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "VaultPane.app"

  zap trash: [
    "~/Library/Application Support/VaultPane",
    "~/Library/Caches/com.vaultpane.mac",
    "~/Library/Preferences/com.vaultpane.mac.plist",
  ]
end
