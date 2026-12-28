cask "morse@beta" do
  version "0.4.1-beta.587"
  sha256 "395315f55b962373a1d8f681f1848ea9ad0ad77bceb080a218acd037a53d41c8"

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
