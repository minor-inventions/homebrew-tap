cask "morse@beta" do
  version "0.4.1-beta.634"
  sha256 "c4bc4948ae4a2039180453064de5c7b6ee8baee5ebc76fe94aff77e6884aa4bd"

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
