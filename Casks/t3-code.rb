cask "t3-code" do
  arch arm: "arm64", intel: "x64"

  version "0.1.16"
  sha256 arm:   "d4225bddd776ae8bb5fa1bde427b5289a15313f2bda5cba86378a24942c3a9e6",
         intel: "b57c5daeef1161302fd9de5c6b1c44ad06640fa2154c51073429292456728480"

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
