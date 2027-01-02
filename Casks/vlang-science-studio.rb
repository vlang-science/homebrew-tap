cask "vlang-science-studio" do
  version "0.3.1"
  sha256 "96b412612b6491d57e923c4c42410412b9fd33b4182f865defb09b6578dba20d"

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
