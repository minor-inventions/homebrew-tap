cask "morse@beta" do
  version "0.4.1-beta.694"
  sha256 "9ab09d4f0ab4f0c52d085b1ccb6fe0f88dc35fc5c78fc639891a7d7ec0976e2f"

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
