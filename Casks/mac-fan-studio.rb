cask "mac-fan-studio" do
  version "1.10"
  sha256 "f223f411f1f268ed622e25957c4144d713b0d703cf44c28be48255c0ae76797a"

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
