cask "hardline" do
  version "0.1.1"
  sha256 "55765f1f26817e0c3c212cfcdb2e6548280d2b4ba89e40ac465fb8ab5523d1ac"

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
