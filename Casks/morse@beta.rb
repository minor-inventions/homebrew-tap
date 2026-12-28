cask "morse@beta" do
  version "0.4.1-beta.614"
  sha256 "e9b0dc5245d1c6f803c68fab5b5743f8fc580031b216ae8e2bc963320c574b4e"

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
