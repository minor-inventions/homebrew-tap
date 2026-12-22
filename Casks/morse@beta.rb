cask "morse@beta" do
  version "0.4.0-beta.422"
  sha256 "00771a8db3a44e722417b5d104378ee3aea69ccb868b21b0651c1c634bd8ee2d"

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
