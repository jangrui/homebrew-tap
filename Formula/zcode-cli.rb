class ZcodeCli < Formula
  desc "Mira-distributed community CLI for the ZCode agent runtime"
  homepage "https://github.com/kingsword09/zcode-cli"
  version "4.2.1-57"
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
      sha256 "21b741926ee9b4cc5e18e2f1038e0c943c05861bd292fb5b31ef6d5b3a9b8bbd"
    end
    on_intel do
      url "https://cdn-assets.mirasim.ai/mirasim/releases/agents/zcode/#{version}/darwin-x64/zcode-#{version}-darwin-x64.tar.gz"
      sha256 "5fa70f4183b1103c57bd2b6b62b425ae0522f052a730ae177887342d37d92782"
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
