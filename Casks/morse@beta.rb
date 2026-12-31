cask "morse@beta" do
  version "0.4.1-beta.695"
  sha256 "8c5ff6fbae23fa9f0328e6075ac2093e0fae7ad0076011afd2cd654084ac512a"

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
