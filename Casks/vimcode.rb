cask "vimcode" do
  version "0.17.1"
  sha256 "5881e390715777c6eb42527437a3128912894944b388e7d15d0e4ec466018531"

  url "https://github.com/JDonaghy/vimcode/releases/download/v#{version}/vimcode-macos-native-arm64.tar.gz"
  name "VimCode"
  desc "Vim-like code editor with native macOS GUI, tree-sitter, and LSP support"
  homepage "https://github.com/JDonaghy/vimcode"

  app "VimCode.app"
  binary "/Applications/VimCode.app/Contents/MacOS/VimCode", target: "vimcode"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "/Applications/VimCode.app"]
  end

  zap trash: [
    "~/Library/Application Support/VimCode",
    "~/Library/Caches/VimCode",
    "~/Library/Preferences/io.github.jdonaghy.VimCode.plist",
  ]
end
