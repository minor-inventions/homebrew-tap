cask "morse@beta" do
  version "0.4.0-beta.434"
  sha256 "eef06574eea7eb0fc65b37a46a9281bdac10475aa918eec45be20ebab342feb4"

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
