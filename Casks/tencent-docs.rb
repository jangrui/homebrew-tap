cask "tencent-docs" do
  arch arm: "arm64", intel: "x64"

  version "3.13.6"
  sha256 arm:   "57a8bc35938efe4326cb2ca2db0bc96d8d1b9adb7ccf8be5f29cbeaaa4a1039e",
         intel: "24952cd992ea465d8737ee73c5a5eae86f3852e030536636714b0b12a3db39ad"

  url "https://docs.qq.com/api/package/get?channel_id=30001&version_id=latest&package_name=TencentDocs-#{arch}.dmg",
      using: :post
  name "Tencent Docs"
  name "腾讯文档"
  desc "腾讯文档,支持多人在线编辑 Word、Excel 和 PPT 文档"
  homepage "https://docs.qq.com/"

  # 版本检查由 Auto Bump 工作流特判处理:接口 HEAD 返回空路径 Location
  # (Installer///?sign=…)、POST 表单 403,header_match 无法取版;
  # 只有 GET 带 query 的 302 Location 含 Installer/30001/<version>/。
  livecheck do
    skip "Auto Bump 特判用 GET 请求取版本,header_match 无法处理该接口"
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
