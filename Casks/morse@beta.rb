cask "morse@beta" do
  version "0.4.0-beta.423"
  sha256 "950e043ddf22dde7f0206b950a4bb64bbe57fda02300e35a3b540bc8ec8cd923"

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
