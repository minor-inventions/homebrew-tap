cask "morse@beta" do
  version "0.4.1-beta.506"
  sha256 "bfc75d10c9710756e9c69226c3641cb260977efe1e2327e9dfa26263bc8b7c15"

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
