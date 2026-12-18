cask "vaultpane" do
  version "1.1.0"
  sha256 "06a70fd245344e28608d50b349dcd64d30fc5fe55e800c4bfdba6621b759083b"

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
