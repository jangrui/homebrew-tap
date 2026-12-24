cask "mira" do
  arch arm: "arm64", intel: "x64"

  version "0.0.924"
  sha256 arm:   "7f7c5e392b651e02412901dbfad0368aaea3b6963673af887e7c0d55319dcc19",
         intel: "ca2f62de8a2eab1c61310a885e158d1d00fcec69744e5ce32c94762191fd94ea"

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
