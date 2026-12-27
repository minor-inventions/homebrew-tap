cask "morse@beta" do
  version "0.4.1-beta.492"
  sha256 "681672ce4af623d031362f1fba60ac4aef7bba12fd836db0e2dff8c1f77a6c86"

  url "https://github.com/minor-inventions/morse-releases/releases/download/v#{version}/Morse.dmg"
  name "Morse Beta"
  desc "Local dictation for macOS"
  homepage "https://github.com/minor-inventions/morse-releases"

  auto_updates true
  conflicts_with cask: "morse"
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Morse.app"
end
