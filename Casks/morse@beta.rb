cask "morse@beta" do
  version "0.4.1-beta.603"
  sha256 "da31bc25b2fef57e766cfbf70a2c4f7b756a02f4b69425830913ce4c479f2ac5"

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
