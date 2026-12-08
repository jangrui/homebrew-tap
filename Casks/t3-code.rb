cask "t3-code" do
  arch arm: "arm64", intel: "x64"

  version "0.1.15"
  sha256 arm:   "0118dfb9db9d5fded222062569e766ffd37374907fba001500fde722c8217d4a",
         intel: "b7f8b62ef7ac6d9718a51fcbe763bb362605e69c86289d988f36c3fda23eacb9"

  url "https://github.com/pingdotgg/t3code/releases/download/v#{version}/T3-Code-#{version}-#{arch}.dmg"
  name "T3 Code"
  desc "AI coding agent 的极简 GUI 客户端"
  homepage "https://t3.codes/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "T3 Code (Beta).app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.t3tools.t3code.sfl*",
    "~/Library/Application Support/T3 Code (Alpha)",
    "~/Library/Application Support/t3code",
    "~/Library/Application Support/t3code-v2",
    "~/Library/Caches/com.t3tools.t3code",
    "~/Library/Caches/t3code-updater",
    "~/Library/HTTPStorages/com.t3tools.t3code",
    "~/Library/Preferences/com.t3tools.t3code.plist",
    "~/Library/Saved Application State/com.t3tools.t3code.savedState",
  ]
end
