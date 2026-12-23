cask "morse@beta" do
  version "0.4.1-beta.458"
  sha256 "95fa3c68bd2272310b045f9600c68cd00b13b95f537f2d97e24d4cdd445f1451"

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
