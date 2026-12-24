cask "morse@beta" do
  version "0.4.1-beta.471"
  sha256 "7e3b7586ff8b85d9f88d64178b4c62da7abbd4d86e6b7357beda757a93626fed"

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
