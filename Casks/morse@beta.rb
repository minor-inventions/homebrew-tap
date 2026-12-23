cask "morse@beta" do
  version "0.4.1-beta.446"
  sha256 "22d75464da54b8854850be3206e0c74d40c018919dedb7dd9b1ec780415f155a"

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
