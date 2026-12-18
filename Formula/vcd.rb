class Vcd < Formula
  desc "Vim-like TUI code editor with tree-sitter and LSP support"
  homepage "https://github.com/JDonaghy/vimcode"
  url "https://github.com/JDonaghy/vimcode/releases/download/v0.17.0/vcd-macos-arm64.tar.gz"
  version "0.17.0"
  sha256 "aab9a0011f4f0af2eb6b9448405f4d20e803784354d0b943ad9a90e8a0559214"
  license "MIT"

  def install
    bin.install "vcd"
  end

  test do
    assert_match "VimCode #{version}", shell_output("#{bin}/vcd --version")
  end
end
