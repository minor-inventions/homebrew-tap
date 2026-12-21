cask "morse@beta" do
  version "0.4.0-beta.406"
  sha256 "0fb7cae8f6507a2f7a64ca390235200f82b78e247aec04495f0b5588e9b1c0cd"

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
