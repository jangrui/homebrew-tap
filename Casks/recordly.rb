cask "recordly" do
  arch arm: "arm64", intel: "x64"

  version "2.0.0"
  sha256 arm:   "f677651004c7bf30830f9cd57aedf6d26cfb2ea46f46a661d7ed62fac4e58ea6",
         intel: "9221d0811865893190ee8ccb5adfd4abb4e1ac96a16fdfc965dd48a68aa28a26"

  url "https://github.com/webadderallorg/Recordly/releases/download/v#{version}/Recordly-#{arch}.dmg"
  name "Recordly"
  desc "面向创作者的屏幕录制工具,自动缩放、光标特效、背景与标注,免剪辑直出成品视频"
  homepage "https://recordly.dev/"

  livecheck do
    url :url
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: :monterey

  app "Recordly.app"

  uninstall quit: "dev.recordly.app"

  zap trash: [
    "~/Library/Application Support/Recordly",
    "~/Library/Caches/dev.recordly.app",
    "~/Library/Caches/dev.recordly.app.ShipIt",
    "~/Library/Caches/Recordly",
    "~/Library/HTTPStorages/dev.recordly.app",
    "~/Library/Logs/Recordly",
    "~/Library/Preferences/dev.recordly.app.plist",
    "~/Library/Saved Application State/dev.recordly.app.savedState",
    "~/Library/WebKit/dev.recordly.app",
  ]
end
