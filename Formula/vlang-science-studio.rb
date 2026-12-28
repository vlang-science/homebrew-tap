class VlangScienceStudio < Formula
  desc "Reactive scientific computing workbench and visual pipeline desktop app"
  homepage "https://vlang-science.github.io/studio/"
  version "0.2.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/vlang-science/studio/releases/download/v0.2.0/studio-v0.2.0-linux-x86_64.tar.gz"
      sha256 "7552e741e594f2f9e8a10599946bf2acb3e9067599f1e036de56d625a704f424"
    end
  end

  depends_on :linux

  preserve_rpath

  def install
    bin.install "bin/studio"
    bin.install_symlink "studio" => "vlang-science-studio"
    share.install Dir["share/*"] if Dir.exist?("share")
  end

  def caveats
    <<~EOS
      Vlang Science Studio requires system GTK 3 and WebKitGTK 4.1 libraries on Linux
      (for example, libgtk-3-0 and libwebkit2gtk-4.1-0 on Debian/Ubuntu, or gtk3 and
      webkit2gtk-4.1 on Arch Linux).
    EOS
  end

  test do
    assert_predicate bin/"studio", :executable?
    assert_predicate bin/"vlang-science-studio", :executable?
    output = shell_output("env -u DISPLAY -u WAYLAND_DISPLAY #{bin}/studio 2>&1", 1)
    assert_match(/no display available/i, output)
  end
end
