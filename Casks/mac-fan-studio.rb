cask "mac-fan-studio" do
  version "1.9.1"
  sha256 "4cd94bd1b84069ea4d5f2698007713448f88aac1d0da7b97e4f6ba67cbed3e2d"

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
