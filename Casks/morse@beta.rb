cask "morse@beta" do
  version "0.4.0-beta.433"
  sha256 "173c28c4c6c9d1469c443965dcaf48d0666a322c25728afad65c63868b063a7e"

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
