cask "morse@beta" do
  version "0.4.1-beta.686"
  sha256 "fbae869a6a63cd16daf103433113b566324995c59be33eb3a5840b03c9181792"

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
