cask "morse@beta" do
  version "0.4.1-beta.462"
  sha256 "e54023fe2c856a88d164232cc5fff8b446573a35b8cd48764e3609143ba4e65d"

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
