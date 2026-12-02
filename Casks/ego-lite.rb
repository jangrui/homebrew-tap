cask "ego-lite" do
  arch arm: "arm64", intel: "x64"

  version "0.6.4.28"
  sha256 arm:   "0c8057691db0607700626e505b4aafeffb3641ed21415784e0f4a93dd0c8bc83",
         intel: "59c8fe028085614628dfd78fbfda7e1bcac7e3ab8d18a008af2f45c14ab8476d"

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
