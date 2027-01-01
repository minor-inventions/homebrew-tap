cask "morse@beta" do
  version "0.4.1-beta.701"
  sha256 "6c6dfd033d2ffa5f70e053d382d1c27d5c2b89744beacc4775f9bca54d22221e"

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
