class ZcodeCli < Formula
  desc "Mira-distributed community CLI for the ZCode agent runtime"
  homepage "https://github.com/kingsword09/zcode-cli"
  version "4.2.1-56"
  license "MIT"

  livecheck do
    # The stable URL serves an archive. Version discovery uses the separate JSON manifest.
    url "https://cdn-assets.mirasim.ai/mirasim/releases/agents/manifest.json"
    strategy :json do |json|
      release = json.dig("agents", "zcode")
      next if json["schema"] != 1 || release&.fetch("enabled", false) != true

      candidate = release["version"]
      next unless candidate&.match?(/\A\d+\.\d+\.\d+-\d+\z/)

      complete = %w[darwin-arm64 darwin-x64].all? do |platform|
        asset = release.dig("platforms", platform)
        asset && asset["url"] == "zcode/#{candidate}/#{platform}/zcode-#{candidate}-#{platform}.tar.gz" &&
          asset["sha256"]&.match?(/\A[0-9a-f]{64}\z/) && asset["size"].is_a?(Integer) && asset["size"].positive? &&
          asset["format"] == "tar.gz" && asset["bin"] == "bin/zcode"
      end
      candidate if complete
    end
  end

  depends_on macos: :ventura

  on_macos do
    on_arm do
      url "https://cdn-assets.mirasim.ai/mirasim/releases/agents/zcode/#{version}/darwin-arm64/zcode-#{version}-darwin-arm64.tar.gz"
      sha256 "3ff69c59e5aa824e22b31310ce8168c91fe57d70fe79a3a1d4b45f5ecabd49f5"
    end
    on_intel do
      url "https://cdn-assets.mirasim.ai/mirasim/releases/agents/zcode/#{version}/darwin-x64/zcode-#{version}-darwin-x64.tar.gz"
      sha256 "730d55653129e9bc709ecb825f792c2550d5550b8a96ac2e643d6c494b66242f"
    end
  end

  def install
    libexec.install "app", "bin", "runtime"
    bin.install_symlink libexec/"bin/zcode"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zcode --version")
  end
end
