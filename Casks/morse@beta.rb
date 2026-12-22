cask "morse@beta" do
  version "0.4.0-beta.412"
  sha256 "0eebc7d03f05cfaeb0701780cde88f8d689e36f82af2a0fd7350bfc9eea06cb7"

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
