cask "cfpilot" do
  version "0.83.1"
  sha256 "f19a83b9beb17ea31852d7a85c7dc2af8a559bb9388fbd8ced8bddd2cc81bfff"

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
