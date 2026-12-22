cask "morse@beta" do
  version "0.4.0-beta.425"
  sha256 "ccda6a671fee505cd69fa44e8cfb3b07454681c899caebe124aa0d8cc32c8788"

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
