cask "vaultpane" do
  version "1.1.2"
  sha256 "e26b73a5f59accfbff84b1e60d73ef11a21563bb3510b9071f388f4213fa1ea8"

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
