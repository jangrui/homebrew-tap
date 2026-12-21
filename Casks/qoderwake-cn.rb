cask "qoderwake-cn" do
  arch arm: "arm64", intel: "amd64"

  version "1.3.5-cn"
  sha256 arm:   "3376b57fa0d2e39a7e4793e0a5f9b8f51f052444e7341c3338c6a179dd7510bc",
         intel: "75c02b5c7250ca542d43630bc48b319aa1d10395941c236a7a8cc4e7fb5d637f"

  url "https://ide.qoder.com.cn/qoderwake-cn/installers/#{version}/qoderwake-cn_#{version}_darwin_#{arch}.dmg"
  name "QoderWake CN"
  desc "全天在线的数字员工,自主完成工作"
  homepage "https://qoder.com.cn/"

  livecheck do
    url "https://ide.qoder.com.cn/qoderwake-cn/channels/manifest.json"
    strategy :json do |json|
      json["latest"]
    end
  end

  depends_on macos: :ventura

  app "QoderWake CN.app"

  zap trash: [
    "~/Library/Application Support/QoderWake CN",
    "~/Library/Caches/com.qoder.QoderWakeCN.MenuBar",
    "~/Library/HTTPStorages/com.qoder.QoderWakeCN.MenuBar",
    "~/Library/Preferences/com.qoder.QoderWakeCN.MenuBar.plist",
  ]
end
