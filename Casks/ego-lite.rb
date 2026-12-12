cask "ego-lite" do
  arch arm: "arm64", intel: "x64"

  version "0.6.5.30"
  sha256 arm:   "1c807f4f72482551fd2a61f5efaf9f525170b9927f6f7f096b331d2aa0f5d035",
         intel: "a2f8ef5448ee953c2a1737ffca90de9966d3bbdc242e74edb88af273fb33735b"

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
