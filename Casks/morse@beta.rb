cask "morse@beta" do
  version "0.4.1-beta.512"
  sha256 "fd84c4ceb3fdcd733cb2716f617eb44f63a1d5869d45c688c76a160bb0ff44ea"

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
