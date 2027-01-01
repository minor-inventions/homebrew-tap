cask "morse@beta" do
  version "0.4.1-beta.710"
  sha256 "2c05f09339667bd86850cf602f74ad589aa66717bf778743fb6aca8f5f25e391"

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
