cask "gecko" do
  version "1.0.4"
  sha256 "687d3d4bf4b6bb9db6efba4b4c2d4f387b4a1473427ac4bf262fbdcfd1ae33f3"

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
