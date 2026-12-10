cask "tencent-docs" do
  arch arm: "arm64", intel: "x64"

  version "3.13.5"
  sha256 arm:   "0e67ae3323194e33782a35c71db2012f2e40280f39ed8345855b419bd5689c52",
         intel: "8aa34b4a4fb323f46538a0f3cc74cc1711814ca03ce4d5a6f377b65e365e7222"

  url "https://docs.qq.com/api/package/get?channel_id=30001&version_id=latest&package_name=TencentDocs-#{arch}.dmg",
      using: :post
  name "Tencent Docs"
  name "腾讯文档"
  desc "腾讯文档,支持多人在线编辑 Word、Excel 和 PPT 文档"
  homepage "https://docs.qq.com/"

  livecheck do
    url "https://docs.qq.com/api/package/get", post_form: {
      channel_id:   "30001",
      version_id:   "latest",
      package_name: "TencentDocs-arm64.dmg",
    }
    regex(%r{Installer/30001/(\d+(?:\.\d+)+)/}i)
    strategy :header_match
  end

  auto_updates true
  depends_on :macos

  app "TencentDocs.app"

  zap trash: [
    "/Library/Logs/DiagnosticReports/TencentDocs_*",
    "~/Library/Application Support/CrashReporter/TencentDocs_*",
    "~/Library/Preferences/com.tencent.mac.tdappdesktop.plist",
    "~/Library/Saved Application State/com.tencent.mac.tdappdesktop.savedState",
  ]
end
