cask "dumpscrub" do
  version "1.1.0"
  sha256 "c93d8b7c5313a76b6d552380f1ed2328056c8bb0f7fb1f89fb816184c8e50db0"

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
