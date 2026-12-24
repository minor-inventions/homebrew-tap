cask "morse@beta" do
  version "0.4.1-beta.464"
  sha256 "348c085248cd8cd2ae8a704a0a717baeba91ca28b3eb739d89d0bac9a14ee762"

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
