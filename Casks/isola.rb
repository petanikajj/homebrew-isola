cask "isola" do
  version "0.3.0"
  sha256 "005d3bdbed6475c97d13ed207d9fa06f6e61c12067fe0159fb0c5df3454763f5"

  url "https://github.com/ptdsx8sw6f-ux/Isola/releases/download/v#{version}/Isola-#{version}.zip"
  name "Isola"
  desc "Dynamic island for the MacBook notch"
  homepage "https://github.com/ptdsx8sw6f-ux/Isola"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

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
