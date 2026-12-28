class LlamaV < Formula
  desc "GGUF LLM inference engine with llama.cpp-compatible CLI, server, and bench"
  homepage "https://vlang-science.github.io/llama.v/"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vlang-science/llama.v/releases/download/v0.2.0/llama-v-macos-arm64-metal.tar.gz"
      sha256 "d7fa6bedcb0a3dd61d245e8dcbc652c48b13943a8d8b3b296f928c26478b0346"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vlang-science/llama.v/releases/download/v0.2.0/llama-v-linux-x86_64-cpu.tar.gz"
      sha256 "dc21ec8e779cda5eb599ba62aa2ab7a2f78e9a30d482a106a7facce8dcf46397"
    end
  end

  def install
    bin.install "llama-v"
    (pkgshare/"models").install Dir["models/*"] if Dir.exist?("models")
    (pkgshare/"licenses").install Dir["licenses/*"] if Dir.exist?("licenses")
  end

  test do
    assert_match "Usage: llama-v", shell_output("#{bin}/llama-v --help")
    sample_model = pkgshare/"models/stories260K.gguf"
    if sample_model.exist?
      output = shell_output("#{bin}/llama-v -m #{sample_model} -p 'Once upon a time' -n 4 --seed 42")
      assert_match "Once upon a time", output
    end
  end
end
