cask "pastewash" do
  version "1.0.1"
  sha256 "ed02e38470f2395450283d2fb89007c69aa532f2583687a9da5425a4dc4e4573"

  url "https://pastewash.app/downloads/PasteWash-#{version}.dmg"
  name "PasteWash"
  desc "Menu bar clipboard sanitizer for AI markdown and tracking params"
  homepage "https://pastewash.app/"

  livecheck do
    url "https://pastewash.app/appcast.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "PasteWash.app"

  zap trash: [
    "~/Library/Application Support/PasteWash",
    "~/Library/Caches/com.pastewash.mac",
    "~/Library/Preferences/com.pastewash.mac.plist",
  ]
end
