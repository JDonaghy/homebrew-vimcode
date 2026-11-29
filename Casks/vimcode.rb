cask "vimcode" do
  version "0.16.0"
  sha256 "16951c8bc4dc6f17c163b3dbf85795fd746f2239d3864cdbc577580ff11568f7"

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
