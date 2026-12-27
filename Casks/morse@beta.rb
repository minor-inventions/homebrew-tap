cask "morse@beta" do
  version "0.4.1-beta.555"
  sha256 "fa5694393314171faaa78bd64e2c05bc486adbf66f0d54aa569c02846c82402f"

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
