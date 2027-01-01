cask "morse@beta" do
  version "0.4.1-beta.703"
  sha256 "9b0987d019a8e6cb10be1557be3284f72eef24acd21db2f9852f8bdbc7b8e2c0"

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
