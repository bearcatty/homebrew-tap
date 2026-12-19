cask "pastewash" do
  version "1.1.1"
  sha256 "5d85a7e78edf49e303bcb2944ea742ff59cbd23ede37c85bc88cca0b82877a84"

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
