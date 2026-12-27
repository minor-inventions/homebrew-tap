cask "morse@beta" do
  version "0.4.1-beta.516"
  sha256 "6690bebb71255c3cc9dbed0ee500a1f008269359f812d3176e91c73cbc759dbe"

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
