cask "recondesk" do
  version "1.0.0"
  sha256 "ad926b08e78b7a8d2227d271437024f060e0e25073ebbe27408ed0e133a4d781"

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

  depends_on macos: ">= :sonoma"

  app "ReconDesk.app"

  zap trash: [
    "~/Library/Application Support/ReconDesk",
    "~/Library/Caches/com.recondesk.app",
    "~/Library/Preferences/com.recondesk.app.plist",
  ]
end
