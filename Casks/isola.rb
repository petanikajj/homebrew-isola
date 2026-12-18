cask "isola" do
  version "0.5.0"
  sha256 "f71d7ab48989e31bf07ba144c1fedcf0f495ac52ceaf6557808378f84d697a41"

  url "https://github.com/petanikajj/Isola/releases/download/v#{version}/Isola-#{version}.zip"
  name "Isola"
  desc "Dynamic island for the MacBook notch"
  homepage "https://github.com/petanikajj/Isola"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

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
