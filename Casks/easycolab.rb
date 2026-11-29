cask "easycolab" do
  version "1.1.1"
  sha256 "363ecb60af8e626e5eb22c4586781f0558ae131697c24633512498e66905a1ec"

  url "https://github.com/wy51ai/easycolab/releases/download/#{version}/EasyColab-macOS.zip"
  name "EasyColab"
  desc "Google Colab 云端大显存多模态 AI 创作工作台,macOS SwiftUI 原生客户端"
  homepage "https://github.com/wy51ai/easycolab"

  livecheck do
    url :url
    strategy :github_releases
  end

  depends_on macos: :ventura

  app "EasyColab.app"

  zap trash: [
    "~/Library/Caches/app.easycolab.studio.macos",
    "~/Library/Preferences/app.easycolab.studio.macos.plist",
    "~/Library/Saved Application State/app.easycolab.studio.macos.savedState",
  ]
end
