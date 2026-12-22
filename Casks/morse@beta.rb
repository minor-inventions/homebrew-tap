cask "morse@beta" do
  version "0.4.0-beta.429"
  sha256 "31b693f96a905e4e85eb5de3118836037a99421d29b57c1ff5ea3e2cde09d27d"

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
