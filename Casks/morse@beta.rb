cask "morse@beta" do
  version "0.4.1-beta.709"
  sha256 "f4a18118265c504769dc8c0871340d65c73680d9fde7441c615c58103116a63c"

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
