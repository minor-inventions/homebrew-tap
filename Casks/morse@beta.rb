cask "morse@beta" do
  version "0.4.1-beta.509"
  sha256 "f46378bbe751f3817edea9d903e3bc30359a60195b4d5ebe5c80e412910024f9"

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
