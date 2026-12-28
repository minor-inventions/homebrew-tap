cask "morse@beta" do
  version "0.4.1-beta.576"
  sha256 "bc9b41e51ee9f63648848648506be25166b502995e5fa972d7fd64149696c33f"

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
