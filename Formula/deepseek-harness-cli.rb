class DeepseekHarnessCli < Formula
  desc "Mira-distributed CLI release candidate for DeepSeek Harness"
  homepage "https://github.com/deepseek-ai/deepseek-harness"
  version "0.4.0-rc.2"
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
      sha256 "3f4008a553de0c6bf605ffaa091b037ff75e88b53780da4e5e4ca6567dc0f750"
    end
    on_intel do
      url "https://cdn-assets.mirasim.ai/mirasim/releases/agents/dsh/#{version}/darwin-x64/dsh-#{version}-darwin-x64.tar.gz"
      sha256 "5f50c329a534aae781b7b9367911fcc9addf55b30140c31ba50acaaa3a757b31"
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
