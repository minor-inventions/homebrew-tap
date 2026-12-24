cask "morse@beta" do
  version "0.4.1-beta.473"
  sha256 "b0749987d1a52ef78645725efba0d6b952bcc308307a63b7df84fff64b12142d"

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
