cask "morse@beta" do
  version "0.4.1-beta.478"
  sha256 "58db1a9d2bdcf247054ebeae60390f093fbc4334cb5dae206daa17e76b274c77"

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
