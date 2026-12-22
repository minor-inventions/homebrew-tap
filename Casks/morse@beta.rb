cask "morse@beta" do
  version "0.4.0-beta.415"
  sha256 "a0bb32055e58e0885f687cced906621a33275d6346d9d806b4b7c53a22f15f9a"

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
