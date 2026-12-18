cask "dumpscrub" do
  version "1.0.1"
  sha256 "d6b52c2990d1fa6b5670a36f6b408bdd59e90fb1795eae20b0283887a325a555"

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
