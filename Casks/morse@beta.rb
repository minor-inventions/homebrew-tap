cask "morse@beta" do
  version "0.4.1-beta.608"
  sha256 "0b1aee37f0ecc5cd043cb9752088b6fb22c4d9a4485bc4f7cb694878312930bc"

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
