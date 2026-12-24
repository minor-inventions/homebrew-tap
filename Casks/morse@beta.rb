cask "morse@beta" do
  version "0.4.1-beta.469"
  sha256 "9ae7567671750eec26fc2553f0edc8de8cca4c64eeea97f22a6afc22270719cb"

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
