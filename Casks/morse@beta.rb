cask "morse@beta" do
  version "0.4.1-beta.702"
  sha256 "3ec7fbc17fdf7cdc8cecb06d9e9fae04514c2f6a9360225db8f11737b08dca2e"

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
