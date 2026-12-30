cask "morse@beta" do
  version "0.4.1-beta.663"
  sha256 "fcd2370c44d53a87f7e0a2b62a18eb9394666c9b9de7e6ae4cd414cdc1b0c728"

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
