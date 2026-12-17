cask "mira" do
  arch arm: "arm64", intel: "x64"

  version "0.0.902"
  sha256 arm:   "bb6940ab31dd14788c5cdc25cd09f328ab5fd07ad5d8031b293d76234ebfd9f5",
         intel: "9da55fa7049b51c4df4fffa3e89917cb352a3e4f44674f82c6d2db501b7aa1cf"

  url "https://cdn-assets.mirasim.ai/mirasim/releases/v#{version}/Mira-#{version}-#{arch}.dmg"
  name "Mira"
  desc "多人协作的编程智能体工作台,在同一空间调度 Claude Code、Codex 等 Agent"
  homepage "https://mira.pro/zh"

  livecheck do
    url "https://cdn-assets.mirasim.ai/mirasim/releases/latest.json"
    strategy :json do |json|
      json.dig("stable", "version")
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Mira.app"

  uninstall quit: "ai.mirasim.app"

  zap trash: [
    "~/Library/Application Support/@mirasim/desktop",
    "~/Library/Caches/ai.mirasim.app",
    "~/Library/HTTPStorages/ai.mirasim.app",
    "~/Library/Preferences/ai.mirasim.app.plist",
    "~/Library/Saved Application State/ai.mirasim.app.savedState",
  ]
end
