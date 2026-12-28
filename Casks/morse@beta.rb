cask "morse@beta" do
  version "0.4.1-beta.626"
  sha256 "e840ded347e7ade31fcb991ced9c1a007ae9fd30fe70c489cd75b358268b2b7e"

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
