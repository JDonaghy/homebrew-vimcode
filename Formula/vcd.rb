class Vcd < Formula
  desc "Vim-like TUI code editor with tree-sitter and LSP support"
  homepage "https://github.com/JDonaghy/vimcode"
  url "https://github.com/JDonaghy/vimcode/releases/download/v0.17.1/vcd-macos-arm64.tar.gz"
  version "0.17.1"
  sha256 "93dee06d77dd509d16d33cb1862e0b2031be15c0be601a80181486c8fad9781d"
  license "MIT"

  def install
    bin.install "vcd"
  end

  test do
    assert_match "VimCode #{version}", shell_output("#{bin}/vcd --version")
  end
end
