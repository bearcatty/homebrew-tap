cask "aircheck-qc" do
  version "1.2.1"
  sha256 "3adb43f4523009a913135a693eb282161521806be442beaa21975afd4c44c42f"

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
