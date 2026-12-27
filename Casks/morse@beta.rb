cask "morse@beta" do
  version "0.4.1-beta.547"
  sha256 "07a89010fb36c124245abafa2581bf1ea4801442863ee5d2388452dd4aff5ba4"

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
