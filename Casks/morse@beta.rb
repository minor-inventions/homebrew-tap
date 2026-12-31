cask "morse@beta" do
  version "0.4.1-beta.693"
  sha256 "c22bfde45c86e502bccbf320226fee35753f4bb2cd902c0ae6c87349e8159ebe"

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
