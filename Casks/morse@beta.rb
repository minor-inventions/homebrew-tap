cask "morse@beta" do
  version "0.4.1-beta.451"
  sha256 "07a780b0ac39ea52cfab3e1c235445e82af5ca66bad59b89e838d0b19d148732"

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
