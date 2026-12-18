cask "recondesk" do
  version "1.0.1"
  sha256 "9e94ef1d18cd0cc001154c5debb5290909b8af0122085d64642e4771f502ae2c"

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
