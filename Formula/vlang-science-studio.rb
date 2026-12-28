class VlangScienceStudio < Formula
  desc "Reactive scientific computing workbench and visual pipeline desktop app"
  homepage "https://vlang-science.github.io/studio/"
  url "https://github.com/vlang-science/studio/releases/download/v0.3.0/studio-v0.3.0-linux-x86_64.tar.gz"
  version "0.3.0"
  sha256 "add99ba801b17c90db27b6d19bbe61d520a1ea9e9fdda0f6b73b3442d3b03700"
  license "MIT"

  depends_on :linux

  preserve_rpath

  def install
    bin.install "bin/studio"
    bin.install_symlink "studio" => "vlang-science-studio"
    share.install Dir["share/*"] if Dir.exist?("share")
  end

  def caveats
    <<~EOS
      Vlang Science Studio requires system GTK 3, WebKitGTK 4.1, and SQLite 3 libraries
      on Linux (for example, libgtk-3-0, libwebkit2gtk-4.1-0, and libsqlite3-0 on
      Debian/Ubuntu, or gtk3, webkit2gtk-4.1, and sqlite on Arch Linux).
    EOS
  end

  test do
    assert_predicate bin/"studio", :executable?
    assert_predicate bin/"vlang-science-studio", :executable?
    output = shell_output("env -u DISPLAY -u WAYLAND_DISPLAY #{bin}/studio 2>&1", 1)
    assert_match(/no display available/i, output)
  end
end
