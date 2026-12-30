cask "morse@beta" do
  version "0.4.1-beta.677"
  sha256 "c720fbfc9a31c3cb09123bea158c91d66765cacb11901377dbbb651753297bd8"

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
