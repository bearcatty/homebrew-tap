cask "dumpscrub" do
  version "1.1.1"
  sha256 "49bafdec5e45c7dfcf86733a6f681e03bb8b9c227cfa07de6383810d921ab108"

  url "https://dumpscrub.app/downloads/DumpScrub-#{version}.dmg"
  name "DumpScrub"
  desc "Offline streaming PII scrubber for Postgres, MySQL, SQLite, and CSV"
  homepage "https://dumpscrub.app/"

  livecheck do
    url "https://dumpscrub.app/appcast.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "DumpScrub.app"

  zap trash: [
    "~/Library/Application Support/DumpScrub",
    "~/Library/Caches/com.dumpscrub.app",
    "~/Library/Preferences/com.dumpscrub.app.plist",
  ]
end
