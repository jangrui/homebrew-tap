cask "t3-code" do
  arch arm: "arm64", intel: "x64"

  version "0.1.18"
  sha256 arm:   "aef1837580457409aa11b1d5ff4fdc140286e70f0287114512e75e7d8d242adf",
         intel: "4a06f0a46830f91c418a84604835e0c030ae1dbf0eb5253deaacae0bfe0969c3"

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
