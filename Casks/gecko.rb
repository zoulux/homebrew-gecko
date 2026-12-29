cask "gecko" do
  version "1.0.5"
  sha256 "47949999575087c394b57d79e426ad945750d7752f19ec77a4ef3ba231a38421"

  url "https://github.com/zoulux/Gecko/releases/download/v#{version}/Gecko-v#{version}-macos-arm64.zip"
  name "Gecko"
  desc "Native Snipaste-style screenshot, pin, scrolling capture, recorder, OCR & translation tool"
  homepage "https://github.com/zoulux/Gecko"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Gecko.app"

  app_target = "#{appdir}/Gecko.app"
  if respond_to?(:postflight_steps)
    postflight_steps do
      run "/usr/bin/xattr", args: ["-cr", app_target]
    end
  else
    postflight do
      system_command "/usr/bin/xattr", args: ["-cr", app_target], sudo: false
    end
  end

  uninstall quit: "com.gecko.snipaste"

  zap trash: [
    "~/.gecko",
    "~/Library/Preferences/com.gecko.snipaste.plist",
  ]
end
