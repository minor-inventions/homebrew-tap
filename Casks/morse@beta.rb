cask "morse@beta" do
  version "0.4.1-beta.455"
  sha256 "8afe4557a0282eb3fcb1b74f5e9947fd2b690e1d641960d740f9ce436b827bb3"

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
