# Rendered by scripts/render_formula.py from the release's SHA256SUMS (SPEC-008 DIST-R9).
class Sciart < Formula
  desc "Real-time generative science art for the terminal"
  homepage "https://github.com/nilesh-patil/sciart"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nilesh-patil/sciart/releases/download/v1.0.1/sciart-1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "ef140dabfd7994ce02175a2a500a3dc6f0cab8a2046f721d84e45c661f44a1e3"
    end
    on_intel do
      url "https://github.com/nilesh-patil/sciart/releases/download/v1.0.1/sciart-1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "c0dfb54108677852c2b100c797e21f5b22049a2be2f196e80643eca33fe52c27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nilesh-patil/sciart/releases/download/v1.0.1/sciart-1.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49bb89e418f81af8278858d121a4b61f4d3c66ec88db88a6c559b961ea9e4b9d"
    end
    on_intel do
      url "https://github.com/nilesh-patil/sciart/releases/download/v1.0.1/sciart-1.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "da6163d36cf938ef03e2dfa0a2b6a771853a227d6c33a9c183e921a3ddade56e"
    end
  end

  def install
    bin.install "sciart"
    man1.install Dir["man/*.1"]
    bash_completion.install "completions/sciart.bash" => "sciart"
    zsh_completion.install "completions/_sciart"
    fish_completion.install "completions/sciart.fish"
  end

  test do
    assert_match "sciart #{version}", shell_output("#{bin}/sciart --version")
  end
end
