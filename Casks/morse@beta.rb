cask "morse@beta" do
  version "0.4.1-beta.466"
  sha256 "eb6e5ae3749d01a067f4f95ab85b9ece5bee68f95957bc8175c5e176d6d9cd87"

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
