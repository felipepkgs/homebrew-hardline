cask "hardline" do
  version "0.1.0"
  sha256 "e457779f67d38b8885ffc09f91a8ebb2369f8413cd70c8343a19ca33e774bd15"

  url "https://github.com/felipepkgs/hardline/releases/download/v#{version}/Hardline.app.zip"
  name "Hardline"
  desc "Lightweight BitTorrent client with a persistent queue"
  homepage "https://felipepkgs.github.io/hardline/"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Hardline.app"

  # The app is ad-hoc signed; remove quarantine because there is no notarization.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Hardline.app"]
  end

  zap trash: [
    "~/Library/Application Support/dev.hardline.desktop",
    "~/Library/Preferences/dev.hardline.desktop.plist",
  ]
end
