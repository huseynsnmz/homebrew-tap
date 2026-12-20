cask "halflight" do
  version "0.1.1"
  sha256 "c2acabf355677e379291e023bd9c6e2af635f2f394adc80bbdd62a4db2c021e1"

  url "https://github.com/huseynsnmz/halflight/releases/download/v#{version}/Halflight-#{version}-arm64.dmg"
  name "Halflight"
  desc "Viewer for video, pictures and music"
  homepage "https://github.com/huseynsnmz/halflight"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Halflight.app"
  binary "#{appdir}/Halflight.app/Contents/MacOS/halflight-cli", target: "halflight"

  zap trash: [
    "~/Library/Application Support/dev.halflight.Halflight",
    "~/Library/Caches/dev.halflight.Halflight",
    "~/Library/Preferences/dev.halflight.Halflight.plist",
  ]

  caveats <<~EOS
    Halflight isn't signed with an Apple developer certificate, so macOS stops it the first time.
    Open it once, then go to System Settings > Privacy & Security and click Open Anyway.
  EOS
end
