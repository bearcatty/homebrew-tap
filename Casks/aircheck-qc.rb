cask "aircheck-qc" do
  version "1.1.0"
  sha256 "b4735f69590467e690948af5e1cd9d67a8eb73cb443fac22d4bfb23f20146f39"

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

  depends_on macos: ">= :sonoma"

  app "AirCheckQC.app"

  zap trash: [
    "~/Library/Application Support/AirCheckQC",
    "~/Library/Caches/com.aircheckqc.mac.direct",
    "~/Library/Preferences/com.aircheckqc.mac.direct.plist",
  ]
end
