cask "morse@beta" do
  version "0.4.0-beta.432"
  sha256 "a8d3649f5b4e0cd47a4d31d2cec96519529d20d1c8ed4f7fe475f252bc71a793"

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
