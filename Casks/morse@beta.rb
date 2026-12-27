cask "morse@beta" do
  version "0.4.1-beta.534"
  sha256 "4badf7a5e3829b598099863e4cff8f634f3a082da69e37852b6a7ef8621bac9b"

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
