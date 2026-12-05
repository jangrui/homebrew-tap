cask "cfpilot" do
  version "0.73.0"
  sha256 "14df1b578e531f6632c0a5345c3dc4eb9a8411f67fe1bbd9a7307dc6889ac526"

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
