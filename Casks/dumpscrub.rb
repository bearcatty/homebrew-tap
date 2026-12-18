cask "dumpscrub" do
  version "1.0.0"
  sha256 "7e93d42b9cfa4b09ad4a933b10ae63ed77c561f143deb0f6282ef312b8145466"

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

  depends_on macos: ">= :sonoma"

  app "DumpScrub.app"

  zap trash: [
    "~/Library/Application Support/DumpScrub",
    "~/Library/Caches/com.dumpscrub.app",
    "~/Library/Preferences/com.dumpscrub.app.plist",
  ]
end
