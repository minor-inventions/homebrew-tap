cask "morse@beta" do
  version "0.4.1-beta.580"
  sha256 "52ac0b8db0aa8313e60fbf8b3b8754833730fa4a483c34d1f38921eca7d64c1a"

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
