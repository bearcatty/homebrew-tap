cask "vaultpane" do
  version "1.0.1"
  sha256 "7a639abff53810e8e19e476192c383d5ebbe2575f59738a45ee4c2cb0080656e"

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

  depends_on macos: ">= :sonoma"

  app "VaultPane.app"

  zap trash: [
    "~/Library/Application Support/VaultPane",
    "~/Library/Caches/com.vaultpane.mac",
    "~/Library/Preferences/com.vaultpane.mac.plist",
  ]
end
