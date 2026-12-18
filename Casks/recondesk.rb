cask "recondesk" do
  version "1.1.0"
  sha256 "5d16a4c2c5ca9996596e38d9b242accb6929af85d503c8c72e99940433d3aba2"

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
