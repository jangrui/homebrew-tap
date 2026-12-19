cask "t3-code" do
  arch arm: "arm64", intel: "x64"

  version "0.1.17"
  sha256 arm:   "ab7615f1f3d0dc91b83438c9a81797f4f4d1cacd76dbdf8db94045530cdcb5db",
         intel: "95f8a134e7f7f5971459999e335d200242c80c4f90490a1318f5c0ef1874c2f5"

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
