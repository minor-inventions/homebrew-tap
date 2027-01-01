cask "morse@beta" do
  version "0.4.1-beta.714"
  sha256 "98fe75e4ddb22ca91d16db42df127e1e9d122c0a5bbdd04bcf54f3f846a3aae3"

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
