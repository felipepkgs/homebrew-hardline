cask "hardline" do
  version "0.1.4"
  sha256 "efda4d755aa700857e95a86fa5a030a43650bccbdf5aba1569195b82acdb31fd"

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
