cask "morse@beta" do
  version "0.4.0-beta.414"
  sha256 "edd5d73b9ebd72bce586e291cf1a555adf3a3bc06c07cdc2beba99e586beed8f"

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
