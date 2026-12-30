cask "mira" do
  arch arm: "arm64", intel: "x64"

  version "0.0.940"
  sha256 arm:   "5c33f7c04f32dbdfbeba0c528d6214d479924341b50b40943838d9c171b55e18",
         intel: "c60cf41bf7226fd6e03a77264930912b0e44e2070a0a0dfdaaa2e28255a80d06"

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
