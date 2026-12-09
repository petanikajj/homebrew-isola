cask "isola" do
  version "0.4.0"
  sha256 "235e03e67e8036238bb73232429cc9ce6db1c514165314051021a865f779f1b8"

  url "https://github.com/ptdsx8sw6f-ux/Isola/releases/download/v#{version}/Isola-#{version}.zip"
  name "Isola"
  desc "Dynamic island for the MacBook notch"
  homepage "https://github.com/ptdsx8sw6f-ux/Isola"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  auto_updates true

  app "Isola.app"

  uninstall quit: "app.isola.Isola"

  zap trash: [
    "~/Library/Application Support/Isola",
    "~/Library/Caches/app.isola.Isola",
    "~/Library/HTTPStorages/app.isola.Isola",
    "~/Library/Logs/Isola",
    "~/Library/Preferences/app.isola.Isola.plist",
  ]

  caveats <<~EOS
    Isola isn't notarized by Apple, so macOS stops it the first time it opens.
    Open System Settings → Privacy & Security and click "Open Anyway".
  EOS
end
