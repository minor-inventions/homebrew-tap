cask "morse@beta" do
  version "0.4.1-beta.472"
  sha256 "cc8f4edd21a250fd89005ba821110d1b32011e47e8f544b9e26da84472a6f78e"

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
