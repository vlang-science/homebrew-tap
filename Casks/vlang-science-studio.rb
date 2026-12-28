cask "vlang-science-studio" do
  version "0.2.0"
  sha256 "6aa9b555f078a94c07c50dcbad54c5e7285cfe108273b498383187f93b048e89"

  url "https://github.com/vlang-science/studio/releases/download/v#{version}/Studio-v#{version}-macos-arm64.dmg",
      verified: "github.com/vlang-science/studio/"
  name "Vlang Science Studio"
  desc "Reactive scientific computing workbench and visual pipeline desktop app"
  homepage "https://vlang-science.github.io/studio/"

  depends_on :macos
  depends_on arch: :arm64

  app "Studio.app"
  binary "#{appdir}/Studio.app/Contents/MacOS/studio", target: "vlang-science-studio"

  zap trash: [
    "~/Library/Application Support/io.vlangscience.studio",
    "~/Library/Caches/io.vlangscience.studio",
    "~/Library/Preferences/io.vlangscience.studio.plist",
  ]
end
