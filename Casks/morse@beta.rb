cask "morse@beta" do
  version "0.4.1-beta.465"
  sha256 "b336ffb54516f279f10d7ce33dbb53aafdc058f4da36c42ca8dac5435c562b81"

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
