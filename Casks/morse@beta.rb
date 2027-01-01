cask "morse@beta" do
  version "0.4.1-beta.699"
  sha256 "a679bb7c19e457b7ffffdde4d1f74c9c115ab6a3ba6d68b32891dcb231620909"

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
