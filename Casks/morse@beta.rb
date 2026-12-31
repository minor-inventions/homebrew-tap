cask "morse@beta" do
  version "0.4.1-beta.687"
  sha256 "c764f3c05913563cd7213d8f604c0cc399f0f6a65fc3536d5fbb55a1247897c4"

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
