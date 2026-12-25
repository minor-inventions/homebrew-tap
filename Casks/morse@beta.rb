cask "morse@beta" do
  version "0.4.1-beta.480"
  sha256 "845af584650620be98a2feeddd571b207faa8898576c389fcbd4434fcf6102c6"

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
