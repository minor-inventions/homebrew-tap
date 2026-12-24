cask "morse@beta" do
  version "0.4.1-beta.463"
  sha256 "ecbe4ef23fd3d1071b1313695b4b1539398f1adffba8ebe9a6086e9f9f696378"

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
