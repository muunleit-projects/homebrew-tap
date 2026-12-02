cask "thetap" do
  version "1.0.0"
  sha256 "14d538a28e7d007287b4d8163cdc093f9d0fd3b4453349af589ccda3fe1a8d6c"

  url "https://github.com/muunleit-projects/TheTap/releases/download/v#{version}/TheTap-#{version}.zip"
  name "TheTap"
  desc "Menüleisten-App, die veraltete Homebrew-Pakete meldet"
  homepage "https://github.com/muunleit-projects/TheTap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "TheTap.app"

  uninstall quit: "io.github.muunleit-projects.thetap"

  zap trash: [
    "~/Library/Logs/TheTap",
    "~/Library/Preferences/io.github.muunleit-projects.thetap.plist",
  ]

  caveats <<~EOS
    TheTap ist ad hoc signiert und nicht notarisiert. macOS blockiert die App
    beim ersten Start. Freigabe: Systemeinstellungen → Datenschutz & Sicherheit
    → „Dennoch öffnen“.
  EOS
end
