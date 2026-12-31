cask "keybindr" do
  arch arm: "aarch64"

  version "0.1.5"
  sha256 "667729d404043a8fe8b1af5d072042240fbdddd17ccba903f6cbc7b0603a99f9"

  url "https://github.com/scx13/homebrew-tap/releases/download/keybindr-v#{version}/Keybindr-v#{version}-macos-#{arch}.zip"
  name "Keybindr"
  desc "Menu-bar Hyper Key, app toggle shortcuts, and window snapping"
  homepage "https://github.com/scx13/homebrew-tap"

  depends_on arch: :arm64

  app "Keybindr.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Keybindr.app"]
  end

  uninstall quit: "com.keybindr.desktop"

  zap trash: [
    "~/Library/Application Support/com.keybindr.desktop",
    "~/Library/Caches/com.keybindr.desktop",
    "~/Library/Preferences/com.keybindr.desktop.plist",
  ]

  caveats <<~EOS
    Keybindr is currently unsigned. After upgrading, macOS may require you to
    toggle Keybindr off and on again in:
      System Settings -> Privacy & Security -> Accessibility
  EOS
end
