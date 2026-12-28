cask "morse@beta" do
  version "0.4.1-beta.639"
  sha256 "6e8e1de0c92f069f70d6778648fd63c64282481344f72bada82a36a9c48a54cb"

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
