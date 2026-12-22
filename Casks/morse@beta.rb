cask "morse@beta" do
  version "0.4.0-beta.410"
  sha256 "1f133f30f317db7b12fcc06bf8b72a5b2928cff50f0bad7423b9ea6c7f59158a"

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
