cask "morse@beta" do
  version "0.4.0-beta.407"
  sha256 "5f032bd283ead4d68c19c6e2a1b7e532a53bd200bac93bbdade0598defcf431a"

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
