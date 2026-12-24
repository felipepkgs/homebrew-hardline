cask "hardline" do
  version "0.1.8"
  sha256 "010cadb6eaae6e449aaf6d83088b3fe256813e6edd75318aa9747b0eddeaf947"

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
