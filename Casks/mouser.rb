cask "mouser" do
  version "3.7.5"

  on_arm do
    sha256 "d2e0aee10f99258e858b7c94a1a74c45d8b3667d31a41a055ee4094f9bbb2ada"

    url "https://github.com/TomBadash/Mouser/releases/download/v#{version}/Mouser-macOS.zip"
  end
  on_intel do
    sha256 "b51e7a263d123d2eaacebca5e08e1fe1afcd90eef0d58532377f82cd1ef82c5c"

    url "https://github.com/TomBadash/Mouser/releases/download/v#{version}/Mouser-macOS-intel.zip"
  end

  name "Mouser"
  desc "Logitech Options+ 开源替代品,HID++ 鼠标按键重映射 + 按应用配置"
  homepage "https://github.com/TomBadash/Mouser/"

  livecheck do
    url :url
    strategy :github_releases
  end

  depends_on macos: :monterey

  app "Mouser.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-rsd", "com.apple.quarantine", "{{appdir}}/Mouser.app"]
  end

  zap trash: "~/Library/Application Support/Mouser"
end
