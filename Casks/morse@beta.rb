cask "morse@beta" do
  version "0.4.1-beta.577"
  sha256 "f99daff982ce3efb3102c356d7de6923cd11fe04a1385381d06f2d93b36d688c"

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
