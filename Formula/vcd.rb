class Vcd < Formula
  desc "Vim-like TUI code editor with tree-sitter and LSP support"
  homepage "https://github.com/JDonaghy/vimcode"
  url "https://github.com/JDonaghy/vimcode/releases/download/v0.16.1/vcd-macos-arm64.tar.gz"
  version "0.16.1"
  sha256 "3c1ffb4a072a1c2395e9b18eb2b5e067b77ee2fcac8838acbe06522a64ce13b5"
  license "MIT"

  def install
    bin.install "vcd"
  end

  test do
    assert_match "VimCode #{version}", shell_output("#{bin}/vcd --version")
  end
end
