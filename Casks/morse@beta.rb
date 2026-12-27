cask "morse@beta" do
  version "0.4.1-beta.517"
  sha256 "0c3f31e7a48c8c36f7ea99e5d1c3a82a2d6062773ba9d5188a2e4671b64987c3"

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
