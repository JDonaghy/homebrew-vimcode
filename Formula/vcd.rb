class Vcd < Formula
  desc "Vim-like TUI code editor with tree-sitter and LSP support"
  homepage "https://github.com/JDonaghy/vimcode"
  url "https://github.com/JDonaghy/vimcode/releases/download/v0.16.0/vcd-macos-arm64.tar.gz"
  version "0.16.0"
  sha256 "6d9b313d4c62f2a9f316f99fa41f13ed382321a03a063a1e7f16a03b2d604081"
  license "MIT"

  def install
    bin.install "vcd"
  end

  test do
    assert_match "VimCode #{version}", shell_output("#{bin}/vcd --version")
  end
end
