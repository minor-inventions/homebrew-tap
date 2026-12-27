cask "morse@beta" do
  version "0.4.1-beta.551"
  sha256 "1cc4f8625785599da46b23dd1832d2b12402dede31b6ebb0f30c71c7719213c7"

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
