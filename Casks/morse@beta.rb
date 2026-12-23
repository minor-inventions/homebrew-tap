cask "morse@beta" do
  version "0.4.1-beta.454"
  sha256 "432e994fc1e001db05f02270ac4bdc7e97a0918627340d9b48170a5abf2181b0"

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
