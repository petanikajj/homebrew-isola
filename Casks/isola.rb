cask "isola" do
  version "0.4.2"
  sha256 "1ff2a23888ca305b5e42e816e7801a8636f0ab092f665b9c93f6c472b1bf1e84"

  url "https://github.com/petanikajj/Isola/releases/download/v#{version}/Isola-#{version}.zip"
  name "Isola"
  desc "Dynamic island for the MacBook notch"
  homepage "https://github.com/petanikajj/Isola"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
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
