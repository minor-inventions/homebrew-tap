cask "morse@beta" do
  version "0.4.1-beta.468"
  sha256 "688aabca198b5a955e64d521aaceab818341c2731d3f0b12e71f9170e83853f7"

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
