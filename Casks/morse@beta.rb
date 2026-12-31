cask "morse@beta" do
  version "0.4.1-beta.689"
  sha256 "7a3cd823a6e244cbfc6ad1beacc59fab485cf702fabbe23517828b182efd2cf2"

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
