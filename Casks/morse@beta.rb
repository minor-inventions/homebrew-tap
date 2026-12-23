cask "morse@beta" do
  version "0.4.1-beta.456"
  sha256 "8dd60f279749bf305b6da1c1b97c0c1049cbe9bf3c47bbfcd70c7487276c9146"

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
