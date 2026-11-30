cask "ego-lite" do
  arch arm: "arm64", intel: "x64"

  version "0.6.4.23"
  sha256 arm:   "96314905555c966c1bf23da2604998b40e1f0a39eabf12fdde8109dc1fc3c2bf",
         intel: "cf2992f472b7a52379ecb94f14457061651a2428b010dca2546045260464188b"

  url "https://cdn.ego.app/setup/macos/#{arch}/egolite.dmg"
  name "ego lite"
  desc "为 AI Agent 打造的浏览器自动化浏览器,共享已登录状态,提供 ego-browser 命令"
  homepage "https://lite.ego.app/"

  # 固定地址,版本号来自 CDN 响应头
  livecheck do
    url :url
    strategy :header_match do |headers|
      headers["x-amz-meta-omaha-version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "ego lite.app"

  uninstall quit: "com.citrolabs.ego.lite"

  zap trash: [
    "~/.local/bin/ego-browser",
    "~/Library/Application Support/ego lite",
    "~/Library/Caches/com.citrolabs.ego.lite",
    "~/Library/HTTPStorages/com.citrolabs.ego.lite",
    "~/Library/Preferences/com.citrolabs.ego.lite.plist",
    "~/Library/Saved Application State/com.citrolabs.ego.lite.savedState",
  ]
end
