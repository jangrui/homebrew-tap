class DeepseekHarnessCli < Formula
  desc "Mira-distributed CLI release candidate for DeepSeek Harness"
  homepage "https://github.com/deepseek-ai/deepseek-harness"
  version "0.3.0-rc.3"
  license "MIT"

  livecheck do
    # The stable URL serves an archive. Version discovery uses the separate JSON manifest.
    url "https://cdn-assets.mirasim.ai/mirasim/releases/agents/manifest.json"
    strategy :json do |json|
      release = json.dig("agents", "dsh")
      next if json["schema"] != 1 || release&.fetch("enabled", false) != true

      candidate = release["version"]
      next unless candidate&.match?(/\A\d+\.\d+\.\d+(?:-rc\.\d+)?\z/)

      complete = %w[darwin-arm64 darwin-x64].all? do |platform|
        asset = release.dig("platforms", platform)
        asset && asset["url"] == "dsh/#{candidate}/#{platform}/dsh-#{candidate}-#{platform}.tar.gz" &&
          asset["sha256"]&.match?(/\A[0-9a-f]{64}\z/) && asset["size"].is_a?(Integer) && asset["size"].positive? &&
          asset["format"] == "tar.gz" && asset["bin"] == "bin/dsh"
      end
      candidate if complete
    end
  end

  depends_on macos: :ventura

  on_macos do
    on_arm do
      url "https://cdn-assets.mirasim.ai/mirasim/releases/agents/dsh/#{version}/darwin-arm64/dsh-#{version}-darwin-arm64.tar.gz"
      sha256 "aa87e5ff5c5f521e2b5595e408af9ee22c0e570d9496e49555d76db0adc0b44a"
    end
    on_intel do
      url "https://cdn-assets.mirasim.ai/mirasim/releases/agents/dsh/#{version}/darwin-x64/dsh-#{version}-darwin-x64.tar.gz"
      sha256 "7b2aa172fe89e810ddaaa6ef342c57c3804ca751c5c40b2f9650e1b04df76b67"
    end
  end

  conflicts_with "dsh", because: "both install a `dsh` executable"

  # The bundled frame-forwarding module has no room for an absolute dylib ID.
  preserve_rpath

  def install
    libexec.install "app", "bin", "runtime"
    bin.install_symlink libexec/"bin/dsh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dsh --version")
  end
end
