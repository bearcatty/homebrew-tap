cask "vaultpane" do
  version "1.0.2"
  sha256 "0cf49487dbcbfdfd2c1d10b6ea79d4e04e692e373d236787e608e0276ed04c8c"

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
