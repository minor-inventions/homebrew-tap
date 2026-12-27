cask "morse@beta" do
  version "0.4.1-beta.501"
  sha256 "910e9cd8994d39c5659b7ba9d7624dcc392c10fc8358d9cbd282373e3fe1d4d0"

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
