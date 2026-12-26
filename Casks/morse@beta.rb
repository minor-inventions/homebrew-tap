cask "morse@beta" do
  version "0.4.1-beta.488"
  sha256 "34e5c4b40042eae35ddf2e851c294c8d36b2a2b74dc2e668a6019a9b687fd78a"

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
