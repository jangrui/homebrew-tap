cask "mouser" do
  version "3.7.4"

  on_arm do
    sha256 "a6a1817b4f1daf32a3b588294f62bd89a296a3f4e1b96487f87e0a332961da73"

    url "https://github.com/TomBadash/Mouser/releases/download/v#{version}/Mouser-macOS.zip"
  end
  on_intel do
    sha256 "951914f132cb04fd4251cb9978f65c6bdeba75c8185dfd8dfca4637f7c4db2ae"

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
