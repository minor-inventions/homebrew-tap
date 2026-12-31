cask "morse@beta" do
  version "0.4.1-beta.684"
  sha256 "597e6fe3d423d21cc2b4553a5cd791d7d1c2456666fa006bbe116e425470acfc"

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
