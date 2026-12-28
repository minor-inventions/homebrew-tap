cask "morse@beta" do
  version "0.4.1-beta.568"
  sha256 "d9ecf8faf09b2b7d2abb1ab4e38e988b879524704313543a74e092a70158eaa1"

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
