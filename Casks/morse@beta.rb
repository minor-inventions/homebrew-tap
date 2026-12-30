cask "morse@beta" do
  version "0.4.1-beta.681"
  sha256 "0bdd1b13f6b651d1c81690625ee022cc81c6f5fcaf837ee1fb7bd5bf93242977"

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
