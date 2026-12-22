cask "morse@beta" do
  version "0.4.0-beta.427"
  sha256 "f13924597d6685cb3ff0c377200f92c6725340fb15d487373657f27605547ffb"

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
