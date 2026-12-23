cask "morse@beta" do
  version "0.4.1-beta.440"
  sha256 "0aa417e5de3e86b4d29ef31712df9b8e9124287d2601724eeefab11c11bc593a"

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
