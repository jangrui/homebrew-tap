cask "tencent-docs" do
  arch arm: "arm64", intel: "x64"

  version "3.15.0"
  sha256 arm:   "0796123cf7e5c30ffd5887ec294a73e54b47a76676cba980f5a9daae674f264c",
         intel: "1536fb622f9e40979c0186c25b79caa01a9514184d7725fb23322ba469f5af62"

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
