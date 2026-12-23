cask "morse@beta" do
  version "0.4.1-beta.441"
  sha256 "9208ac9deeaa114380307d34148f0a5dc19e03e379523c618fdead269dc9b922"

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
