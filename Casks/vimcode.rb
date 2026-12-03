cask "vimcode" do
  version "0.16.1"
  sha256 "1a40baccd1e24b60db75a323ec6181f38679f4b0924dfb94a6e0c7f733f824d4"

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
