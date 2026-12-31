cask "mira" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "861aabbfb1aa400a84326f707f39567af0bd696ac6c6519f4c245c0f2c18c757",
         intel: "a81bfd2af7ca7813c87824a7fc9f372e7fc1aefc958b796facaf6f2a0e9f4869"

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
