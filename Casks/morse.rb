cask "morse" do
  version "0.3.6"
  sha256 "d11b5bfeafbc3ef47ce2d39720a3612507288d852312510a1cbde8b08726366e"

  url "https://github.com/minor-inventions/morse-releases/releases/download/v#{version}/Morse.dmg"
  name "Morse"
  desc "Local dictation for macOS"
  homepage "https://github.com/minor-inventions/morse-releases"

  auto_updates true
  conflicts_with cask: "morse@beta"
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Morse.app"
end
