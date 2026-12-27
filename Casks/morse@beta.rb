cask "morse@beta" do
  version "0.4.1-beta.559"
  sha256 "e66591c72149529a0ada02b725081f4e273e53e53c12e8506414f4b08c92aee4"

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
