cask "morse@beta" do
  version "0.4.0-beta.417"
  sha256 "c0336645b797f980bb4bbc09ae5ac11257c3598035b7b85c1fed5c08ff1dbba0"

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
