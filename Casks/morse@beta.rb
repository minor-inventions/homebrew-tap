cask "morse@beta" do
  version "0.4.1-beta.683"
  sha256 "a037cbdb32f775077e6d3bb41e23d38b06f43b7841285e780bdf9fe747d8116d"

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
