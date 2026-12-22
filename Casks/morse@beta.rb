cask "morse@beta" do
  version "0.4.0-beta.421"
  sha256 "b64571e9d8b0f846c4825401d65d518786b93d5cbb93f98f457bfb52860f786b"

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
