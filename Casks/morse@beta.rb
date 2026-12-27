cask "morse@beta" do
  version "0.4.1-beta.518"
  sha256 "cd07bdbd9375aaf2e2b243c862a5c1110c438a01e69f8bdb471d0d992856a9c7"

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
