cask "thetap" do
  version "1.0.1"
  sha256 "d72289f2813d816b16221c4300ca8553c7128395ed64bdd147fc0e832cf58e38"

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
