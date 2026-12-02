cask "stingray" do
  version "0.15.1"
  sha256 "7d8e1c202be8909a7672c6b63edc8a17c75c4170f10b6234bffd686df5068935"

  url "https://github.com/shanuflash/stingray/releases/download/v#{version}/Stingray-#{version}.dmg"
  name "Stingray"
  desc "Browser with Arc's sidebar on de-Googled Chromium"
  homepage "https://github.com/shanuflash/stingray"

  livecheck do
    url "https://github.com/shanuflash/stingray/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Stingray.app"

  uninstall quit: "dev.shanus.ray"

  zap trash: [
    "~/Library/Application Support/Ray",
    "~/Library/Caches/dev.shanus.ray",
    "~/Library/Caches/Ray",
    "~/Library/HTTPStorages/dev.shanus.ray",
    "~/Library/Preferences/dev.shanus.ray.plist",
    "~/Library/Saved Application State/dev.shanus.ray.savedState",
  ]

  caveats <<~EOS
    Stingray isn't notarized by Apple, so macOS blocks its first open:
      macOS 14: right-click Stingray in Applications, then Open.
      macOS 15 and later: open Stingray once, then
        System Settings › Privacy & Security › Open Anyway.
    Stingray updates itself after that.
  EOS
end
