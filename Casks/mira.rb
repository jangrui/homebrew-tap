cask "mira" do
  arch arm: "arm64", intel: "x64"

  version "0.0.915"
  sha256 arm:   "86afbb9b5c6a07b24c7b797d9e3a0c91cd18db9aec1f9aa398a687bba5e4402f",
         intel: "c98e9c7e7e6f045b41dcd7cffac2359a26439f35c75b0a6b5046dcab096c1ac5"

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
