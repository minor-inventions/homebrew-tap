cask "morse@beta" do
  version "0.4.1-beta.667"
  sha256 "6c14852affb2d682bf42da994a445e33392fad392eab1d37417c2558446cff1b"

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
