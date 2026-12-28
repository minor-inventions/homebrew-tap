cask "morse@beta" do
  version "0.4.1-beta.633"
  sha256 "8d5c2c35f5c61d7b593adc09527599d5b4a412f1863e036f18cfec0bf780ca89"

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
