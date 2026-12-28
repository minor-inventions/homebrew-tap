cask "morse@beta" do
  version "0.4.1-beta.621"
  sha256 "b2ac8be1c9f5dfbd3a1c54ab978395f4b4d5db00eac4650c6ddfb2ec3957a64d"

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
