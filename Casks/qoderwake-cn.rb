cask "qoderwake-cn" do
  arch arm: "arm64", intel: "amd64"

  version "1.3.0-cn"
  sha256 arm:   "bae1786b4b54ab9559cee7652a9e7bb80424d94bf543e1bd9b13a49daad378c9",
         intel: "06b79f36c43ad31a79069ce50a6049fdd99738d9d0911052ddbaacf0fc6ae5a5"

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
