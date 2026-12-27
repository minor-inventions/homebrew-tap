cask "morse@beta" do
  version "0.4.1-beta.558"
  sha256 "0ee23605cf30572c131ca954dcbf7ff13c1549eccc42b86cfd7a8054ca0bceae"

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
