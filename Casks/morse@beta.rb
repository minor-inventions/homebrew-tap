cask "morse@beta" do
  version "0.4.1-beta.442"
  sha256 "7a86c0bf0f7a264b52c90c61d7ed784857019afaf6fc4b3ea9f343da77670e08"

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
