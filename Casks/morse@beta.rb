cask "morse@beta" do
  version "0.4.0-beta.419"
  sha256 "ead41488d7c2b443534ebfd395b4e356c479db1ea1e996eb65fdf08e68f857d9"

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
