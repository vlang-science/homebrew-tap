class LlamaV < Formula
  desc "GGUF LLM inference engine with llama.cpp-compatible CLI, server, and bench"
  homepage "https://vlang-science.github.io/llama.v/"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vlang-science/llama.v/releases/download/v0.2.2/llama-v-macos-arm64-metal.tar.gz"
      sha256 "c9f07066d5a4edf60ec7bf6802df796078ae7e7024481b53512da0f2d0182eaf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vlang-science/llama.v/releases/download/v0.2.2/llama-v-linux-x86_64-cpu.tar.gz"
      sha256 "7e94f25cd16bd0326e2f4fe5db054d8ae9f2878ebe54cfd38c17d15a04e976f0"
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
