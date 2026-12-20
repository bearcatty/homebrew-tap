cask "recondesk" do
  version "1.1.1"
  sha256 "cecbe65a8ecd5744c7622bfd5d32d714dccd7fb5784444712194b18789d76bbf"

  url "https://recondesk.app/downloads/ReconDesk-#{version}.dmg"
  name "ReconDesk"
  desc "Offline dual-ledger CSV reconciliation tool with payout matching"
  homepage "https://recondesk.app/"

  livecheck do
    url "https://recondesk.app/appcast.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "ReconDesk.app"

  zap trash: [
    "~/Library/Application Support/ReconDesk",
    "~/Library/Caches/com.recondesk.app",
    "~/Library/Preferences/com.recondesk.app.plist",
  ]
end
