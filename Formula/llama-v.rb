class LlamaV < Formula
  desc "Command-line GGUF LLM inference engine written in V"
  homepage "https://vlang-science.github.io/llama.v/"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vlang-science/llama.v/releases/download/v0.1.0/llama-v-macos-arm64-metal.tar.gz"
      sha256 "560e773e0dfc0c0aee6fb5180ed1dbccd9e8354ffb385b4b0173391ecb82ccdd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vlang-science/llama.v/releases/download/v0.1.0/llama-v-linux-x86_64-cpu.tar.gz"
      sha256 "5eb7094ad7bbab320b5e27ef496f12b86ab336f847c9dfaa90a9ff0627450471"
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
