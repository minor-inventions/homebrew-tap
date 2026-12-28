cask "morse@beta" do
  version "0.4.1-beta.595"
  sha256 "6d277fc66064ddf9e68c4ef5a5c841ff3ba285fb64e9fb045c6e249434127e25"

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
