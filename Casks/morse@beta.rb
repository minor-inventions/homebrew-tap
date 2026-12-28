cask "morse@beta" do
  version "0.4.1-beta.598"
  sha256 "04609e320188f559e51633042a10e9dfca63a0ede74ad64d694f373153cc825a"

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
