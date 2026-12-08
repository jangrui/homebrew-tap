cask "qoderwake-cn" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.30-cn"
  sha256 arm:   "1cd115faf4838ccc7827fda90cc57df442c0a2c52930c1c873af20a6ae0993e1",
         intel: "2d6dea641bf1b11a8ecbf7d9842e7bdfc279947a30bb8ceaa6e2af9ec2825b60"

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
