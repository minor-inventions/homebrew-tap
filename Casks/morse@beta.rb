cask "morse@beta" do
  version "0.4.1-beta.487"
  sha256 "bcd7a3496356c332c5381ac3127fc1fff8f35da8bf846d8401c9ba12e1759bb1"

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
