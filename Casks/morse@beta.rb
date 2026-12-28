cask "morse@beta" do
  version "0.4.1-beta.635"
  sha256 "dcaa193f9b7650c29d561b39a8b872556db5e414d644a364f0c027243244e679"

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
