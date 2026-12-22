cask "morse@beta" do
  version "0.4.0-beta.430"
  sha256 "805692e6500893771c7988dee65b066af81d60963f243f5153287a20ebbf47d3"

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
