cask "morse@beta" do
  version "0.4.1-beta.688"
  sha256 "43e67b31b68bc84fa936b7b93fa38b3e8ef04cc505dfaff83b8faaf43487fdd0"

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
