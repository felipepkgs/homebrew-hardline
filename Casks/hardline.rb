cask "hardline" do
  version "2.0.0"
  sha256 "74416b5f3e6d69dd993fb363f7761d77e9a3775f4846a738315060937f70295c"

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
