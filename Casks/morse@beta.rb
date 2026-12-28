cask "morse@beta" do
  version "0.4.1-beta.593"
  sha256 "e83535237fecf06cbe28805007ff777e8786ff5c0057a8f30cc8b7501eae267c"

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
