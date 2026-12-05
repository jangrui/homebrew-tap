cask "cfpilot" do
  version "0.73.1"
  sha256 "db0eda0cd0d8629860d66c6cf1ce7dbd75007132322faa477981052b8195592a"

  url "https://github.com/xmwengxing/CFPilot/releases/download/v#{version}/cfpilot-#{version}-macos-universal.dmg"
  name "CFPilot"
  desc "Cloudflare Workers 代理微内核与真连接优选面板,一键部署 VLESS/Trojan/XHTTP"
  homepage "https://github.com/xmwengxing/CFPilot"

  livecheck do
    url :url
    strategy :github_releases
    regex(/^v?(\d+(?:\.\d+)+(?:-beta(?:\.\d+)?)?)$/i)
  end

  depends_on macos: :monterey

  app "CFPilot.app"

  zap trash: [
    "~/.cfpilot",
    "~/Library/Caches/com.xmwengxing.cfpilot",
    "~/Library/Preferences/com.xmwengxing.cfpilot.plist",
    "~/Library/Saved Application State/com.xmwengxing.cfpilot.savedState",
    "~/Library/WebKit/com.xmwengxing.cfpilot",
  ]
end
