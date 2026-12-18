cask "vimcode" do
  version "0.17.0"
  sha256 "d904e5e391fa32150c2b854a7847e0d5b5fdd64544cdc981f0636c919afbd095"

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
