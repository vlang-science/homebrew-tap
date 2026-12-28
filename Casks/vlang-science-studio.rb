cask "vlang-science-studio" do
  version "0.3.0"
  sha256 "1957e98c4279925aa31fd6617f45de1be31695b0339cc1751be1df0d00fe4bfd"

  url "https://github.com/vlang-science/studio/releases/download/v#{version}/Studio-v#{version}-macos-arm64.dmg"
  name "Vlang Science Studio"
  desc "Reactive scientific computing workbench and visual pipeline desktop app"
  homepage "https://vlang-science.github.io/studio/"

  depends_on arch: :arm64
  depends_on :macos

  app "Studio.app"
  binary "#{appdir}/Studio.app/Contents/MacOS/studio", target: "vlang-science-studio"

  zap trash: [
    "~/Library/Application Support/io.vlangscience.studio",
    "~/Library/Caches/io.vlangscience.studio",
    "~/Library/Preferences/io.vlangscience.studio.plist",
  ]
end
