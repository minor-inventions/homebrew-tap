cask "morse@beta" do
  version "0.4.1-beta.520"
  sha256 "7fbfd1ee421820d8680ba81b7917fd14600715a9a169409b0994caf271e4db95"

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
