cask "mac-fan-studio" do
  version "1.9.2"
  sha256 "de9ab6a6581c9b60940c3dd8c5d2bd07007b3e94d7ce1d014df064cd7f1e02ed"

  url "https://github.com/macfanstudio/macfanstudio.github.io/releases/download/v#{version}/Mac-Fan-Studio-#{version}.dmg"
  name "Mac Fan Studio"
  desc "Monitor temperatures and manage cooling profiles on supported Macs"
  homepage "https://macfanstudio.github.io/"

  livecheck do
    url "https://macfanstudio.github.io/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Mac Fan Studio.app"

  zap trash: [
    "~/Library/Application Support/local.okan.MacFanStudio",
    "~/Library/Caches/local.okan.MacFanStudio",
    "~/Library/Preferences/local.okan.MacFanStudio.plist",
    "~/Library/Saved Application State/local.okan.MacFanStudio.savedState",
  ]
end
