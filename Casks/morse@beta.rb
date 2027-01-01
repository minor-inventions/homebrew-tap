cask "morse@beta" do
  version "0.4.1-beta.712"
  sha256 "ee79d811d6b57d4a123d1350fdcb05de618dcb0e8caf6a19ce5a45e2dae5057b"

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
