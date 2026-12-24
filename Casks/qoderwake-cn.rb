cask "qoderwake-cn" do
  arch arm: "arm64", intel: "amd64"

  version "1.3.6-cn"
  sha256 arm:   "ae8b18bdf112778dbeda8e29cc84c55fd65c5fd3ce66273acb4a93afecb2d07b",
         intel: "d8dba831c79ebc84cbe5ec1ea0b6ec58a857b2c57dc30fc9f9e45230e0fd89af"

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
