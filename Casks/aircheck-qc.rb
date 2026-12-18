cask "aircheck-qc" do
  version "1.2.0"
  sha256 "55e155d759409b4be755f7dde52a5129c6887fd051fd3966039c414879be9789"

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
