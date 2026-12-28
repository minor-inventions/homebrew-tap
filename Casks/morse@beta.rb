cask "morse@beta" do
  version "0.4.1-beta.637"
  sha256 "a4214ed8af920672f701133996b2296d84e578126877c7ae458f864cf096dbc9"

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
