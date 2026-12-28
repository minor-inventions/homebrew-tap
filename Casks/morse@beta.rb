cask "morse@beta" do
  version "0.4.1-beta.643"
  sha256 "f4179d1846cbec1c4d597149374f03f65f56a50ea963a73b86b4e8fc88cab357"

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
