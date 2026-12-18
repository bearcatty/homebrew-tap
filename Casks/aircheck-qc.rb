cask "aircheck-qc" do
  version "1.1.1"
  sha256 "34991aa8f4f7b2d26955dba012e7e644c14722ae548814521ea904b35606bf12"

  url "https://aircheckqc.app/downloads/AirCheckQC-#{version}.dmg"
  name "AirCheck QC"
  desc "Offline master video QC for EBU R128, Netflix, and ATSC A/85 loudness"
  homepage "https://aircheckqc.app/"

  livecheck do
    url "https://aircheckqc.app/appcast.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "AirCheckQC.app"

  zap trash: [
    "~/Library/Application Support/AirCheckQC",
    "~/Library/Caches/com.aircheckqc.mac.direct",
    "~/Library/Preferences/com.aircheckqc.mac.direct.plist",
  ]
end
